/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PsiPseudocompact
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.TodorcevicStrongS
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
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.BiconnectedStrong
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
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWSubmetrizable
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWWhiteheadContractible
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhComponents
public import TopologyByExample.Theorems.CdhLocalConnectedness
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CdhStabilizers
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenLocalization
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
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
public import TopologyByExample.Theorems.CompactGroupCcc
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
public import TopologyByExample.Theorems.CountableDimensionExtensions
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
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
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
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
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HSpaceProducts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HemicompactKOmega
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
public import TopologyByExample.Theorems.PolishSpacesExamples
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
public import TopologyByExample.Theorems.RealEmbeddings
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
public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.StoneCechZeroSetPresentation
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumCollectionwiseNormal
public import TopologyByExample.Theorems.SumKSpaceReflections
public import TopologyByExample.Theorems.TailHomeoFixed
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
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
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

/-! ## Theorems and induced clauses with status `lean` -/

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
-- adp2-equals-ap: The asymmetric almost disjointness principle cardinal $\mathfrak{adp}_2$ equals $\mathfrak{ap}$
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.adp2_eq_ap
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.adp2_eq_ap
-- aleph-zero-space-implies-countable-k-network: $\aleph_0$-spaces have a countable $k$-network
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1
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
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.locallyInjectivelyPathConnectedSpace_of_duplicate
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
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_injectivelyPathConnected
-- anticompact-compact-implies-finite: Anticompact compact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite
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
-- arc-connected-locally-countable-implies-subsingleton: Arc-connected locally countable spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.LocallyCountableSpace X] :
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
-- biconnected-implies-well-filtered: Biconnected spaces are well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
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
-- cgwh-implies-k2-space: CGWH spaces are compactly generated
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_cgwh h1
-- cgwh-implies-weak-hausdorff: CGWH spaces are weak Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_cgwh h1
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
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h
-- closed-extension-nonconstant-path-not-locally-arc-connected: A nonconstant path in a space obstructs local arc connectedness of its closed extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h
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
-- compact-countable-implies-sequentially-compact: Countable compact spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable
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
-- complete-linearly-orderable-implies-h-space: Completely linearly orderable spaces admit H-space structures
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.completeLinearlyOrderable_admitsHSpace h1
-- complete-linearly-orderable-implies-linearly-orderable: Completely linearly orderable spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1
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
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_preconnected_locally
-- connected-nonempty-linearly-orderable-separable-implies-contractible: Every nonempty connected separable linearly orderable space is contractible
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible h2
-- connected-rothberger-implies-strongly-connected: Connected Rothberger spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.CoverGames.strongly_connected h2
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
-- corson-compact-scattered-implies-eberlein-compact: Scattered Corson compacta are Eberlein compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_scattered_eberleinCompact
-- corson-compact-separable-implies-metrizable: Separable Corson compact spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable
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
-- countable-linear-cover-continuumwise-dense: Countable linear covers give continuumwise-dense sets
noncomputable example := @TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
assert_standard_axioms TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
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
-- countably-compact-gdelta-diagonal-implies-compact: Countably compact spaces with a $G_\delta$-diagonal are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : IsGδ (Set.diagonal X)) :
    CompactSpace X :=
    TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal h2
-- countably-compact-sigma-locally-finite-network-implies-countable-network: A σ-locally finite network in a countably compact space is countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact
-- countably-compact-submetacompact-implies-compact: Countably compact submetacompact spaces are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_submeta
-- countably-infinite-implies-countable: Countably infinite spaces are countable
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1
-- countably-metacompact-decreasing-closed-sets: Open supersets of decreasing closed sets in countably metacompact spaces
noncomputable example := @TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
assert_standard_axioms TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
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
-- cw-complex-countable-extent-implies-separable: CW-complexes of countable extent are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_countableExtent_separable h2
-- cw-complex-separable-implies-sigma-compact: Separable CW-complexes are σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologicalSpace.SeparableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.CWComplexes.cw_separable_sigmaCompact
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
-- diamond-delayed-strip-enumeration: A delayed enumeration of countable ordinal-strip subsets
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
-- diamond-guessing-ladders: Diamond gives a whole-ladder guessing system
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
-- diamond-stat-eberlein-completely-normal-hereditarily-paracompact: Under $\diamondsuit_{\mathrm{stat}}$, completely normal Eberlein compacta are hereditarily paracompact
noncomputable example := @TopologyByExample.CompactHausdorff.diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
assert_standard_axioms TopologyByExample.CompactHausdorff.diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    inferInstance
-- discrete-implies-scattered: Discrete spaces are scattered
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
-- discrete-naturals-power-ccc: Every power of the discrete naturals satisfies the countable chain condition
noncomputable example := @TopologyByExample.DiscreteNaturalsPower.countableChainCondition
assert_standard_axioms TopologyByExample.DiscreteNaturalsPower.countableChainCondition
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
-- empty-implies-unique-path-class: Empty spaces have a unique path class for each pair of points
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_isEmpty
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
-- f-space-compact-t2-infinite-implies-contains-beta-nat: Infinite compact Hausdorff F-spaces contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4
-- finite-arc-hull-approximation: Finite arc hulls approximate a dendrite uniformly
noncomputable example := @TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
assert_standard_axioms TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
-- finite-complement-open-sets-obstruct-biconnectedness: Finite complements of open sets obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_finite_complements
assert_standard_axioms TopologyByExample.not_biconnected_of_finite_complements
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
-- first-countable-t2-countably-compact-implies-regular: First countable, countably compact Hausdorff spaces are regular
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace
-- first-countable-well-filtered-t0-implies-sober: First-countable well-filtered $T_0$ spaces are sober
example (X : Type u) [TopologicalSpace X] [T0Space X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered
-- fixed-point-property-implies-connected: Spaces with the fixed-point property are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected
-- frechet-urysohn-implies-radial: Fréchet–Urysohn spaces are radial
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
-- hausdorff-path-contains-arc: A Hausdorff path contains an arc between its endpoints
noncomputable example := @TopologyByExample.PathLoopErasure.path_contains_injective
assert_standard_axioms TopologyByExample.PathLoopErasure.path_contains_injective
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
-- hereditarily-separable-implies-countable-tightness: Hereditarily separable spaces have countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
-- hereditary-unicoherence-inverse-limits: Hereditary unicoherence of inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.hereditarilyUnicoherentSpace
assert_standard_axioms TopologyByExample.SequentialInverseLimit.hereditarilyUnicoherentSpace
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
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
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
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_injectivelyPathConnectedSpace h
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
-- k-omega-1-space-locally-pseudometrizable-implies-baire: Locally pseudometrizable $k_{\omega,1}$-spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_kOmega h1
-- k-omega-3-space-implies-normal: Every $k_{\omega,3}$-space is normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X :=
    TopologyByExample.SatA.omega_normal h1
-- k-omega-3-space-implies-t2: Every $k_{\omega,3}$-space is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    T2Space X :=
    TopologyByExample.SatA.omega_t2 h1
-- k-rothberger-implies-k-menger: k-Rothberger spaces are k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- k1-hausdorff-implies-kc-space: $k_1$-Hausdorff spaces are KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc
-- k1-space-submetrizable-implies-sequential: Submetrizable $k_1$-spaces are sequential
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.SubmetrizableSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactTests.one_submetric_seq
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
-- lc-implies-semilocally-contractible: $LC$ spaces are semilocally contractible
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1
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
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- locally-arc-connected-less-than-continuum-implies-discrete: Locally arc-connected spaces smaller than continuum are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2
-- locally-arc-connected-t2-implies-locally-embedded-arc-connected: Locally arc connected Hausdorff spaces are locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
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
-- locally-half-line-implies-locally-n-euclidean-half-space: A space locally modelled on the half-line has half-space charts of fixed dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1
-- locally-hausdorff-implies-t1: Locally Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1
-- locally-metrizable-implies-locally-hausdorff: Locally metrizable spaces are locally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff
-- locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary: A Hausdorff second-countable space that is locally an n-dimensional Euclidean half-space is a topological manifold with boundary
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.manifold h1
-- locally-one-euclidean-implies-not-has-isolated-point: Locally 1-Euclidean spaces have no isolated points
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.SatV3.not_hasIsolatedPoint_of_charts h1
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
-- markov-rothberger-implies-markov-menger: Markov Rothberger spaces are Markov Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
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
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally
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
-- paracompact-dense-compact-subset: Paracompact spaces with dense compact subsets are compact
noncomputable example := @TopologyByExample.compactSpace_of_dense_compact
assert_standard_axioms TopologyByExample.compactSpace_of_dense_compact
-- paracompact-t2-implies-dieudonne-complete: Paracompact Hausdorff spaces are Dieudonné complete
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2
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
    ((TopologyByExample.InjectivelyPathConnectedSpace Y) → (IndiscreteTopology X) → (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod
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
    ((TopologyByExample.PathPreconnectedSpace Y) → (IndiscreteTopology X) → (Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk X < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)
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
    ((LocallyPathConnectedSpace X) → (IndiscreteTopology Y) → (Cardinal.mk Y < Cardinal.continuum) ∨ (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk Y < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small h)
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
-- pseudometrizable-implies-paracompact: Pseudometrizable spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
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
-- scattered-implies-t-d: Scattered spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.ScatteredGaps.td
-- scattered-implies-t0: Scattered spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
-- scattered-metric-subspaces-g-delta: Scattered subspaces of metric spaces are G-delta sets
noncomputable example := @TopologyByExample.isGδ_of_scatteredSpace
assert_standard_axioms TopologyByExample.isGδ_of_scatteredSpace
-- scattered-metrizable-implies-completely-metrizable: Scattered metrizable spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_scatteredSpace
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
-- sigma-compact-baire-punctiform-countable-homeo-implies-finite: Second-countable Hausdorff σ-compact punctiform Baire spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_countableHomeo_finite
-- sigma-compact-hurewicz: Sigma compact spaces are Hurewicz
noncomputable example := @TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
assert_standard_axioms TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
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
-- totally-separated-implies-urysohn: Totally separated spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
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
-- urysohn-implies-t2: Urysohn spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
-- weak-hausdorff-implies-t1: Weak Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_weakHausdorff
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
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.InjectivelyPathConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).2⟩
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
-- subsingleton-characterisation ⇒ 2-markov-menger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .fin .two Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .fin .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Empty)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .fin .current Empty) → TopologyByExample.CoverGames.Wins .point .fin .two Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two Empty)
    have v_2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two Empty := (i_5 v_markov_menger)
    exact v_2_markov_menger
  have s2 : TopologyByExample.CoverGames.Wins .point .fin .two Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .fin .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Unit)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .fin .current Unit) → TopologyByExample.CoverGames.Wins .point .fin .two Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two Unit)
    have v_2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two Unit := (i_5 v_markov_menger)
    exact v_2_markov_menger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ abelian-fundamental-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianFundamentalGroupSpace X := by
  have s1 : TopologyByExample.AbelianFundamentalGroupSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.AbelianFundamentalGroupSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace Empty)
    have v_abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace Empty := (i_1 v_subsingleton)
    exact v_abelian_fundamental_group
  have s2 : TopologyByExample.AbelianFundamentalGroupSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → TopologyByExample.AbelianFundamentalGroupSpace Unit := by
      intro h1
      exact (TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup : TopologyByExample.AbelianFundamentalGroupSpace Unit)
    have v_abelian_fundamental_group : TopologyByExample.AbelianFundamentalGroupSpace Unit := (i_1 v_admits_topological_group_structure)
    exact v_abelian_fundamental_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ abelian-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X := by
  have s1 : TopologyByExample.AbelianHomeomorphismGroup Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → TopologyByExample.AbelianHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup : TopologyByExample.AbelianHomeomorphismGroup Empty)
    have v_abelian_homeomorphism_group : TopologyByExample.AbelianHomeomorphismGroup Empty := (i_1 v_rigid)
    exact v_abelian_homeomorphism_group
  have s2 : TopologyByExample.AbelianHomeomorphismGroup Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.RigidSpace Unit) → TopologyByExample.AbelianHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup : TopologyByExample.AbelianHomeomorphismGroup Unit)
    have v_abelian_homeomorphism_group : TopologyByExample.AbelianHomeomorphismGroup Unit := (i_1 v_rigid)
    exact v_abelian_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff h.some).2 s2
-- subsingleton-characterisation ⇒ aleph-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have i_5 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Empty) → TopologyByExample.SigmaLocallyFiniteBase Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Empty)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Empty := (i_6 v_second_countable)
    have i_7 : (TopologyByExample.SigmaLocallyFiniteBase Empty) → TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Empty)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Empty := (i_7 v_sigma_locally_finite_base)
    have i_8 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.SigmaLocallyFiniteKNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Empty)
    have v_aleph_space : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Empty := (i_8 v_regular_hausdorff v_sigma_locally_finite_k_network)
    exact v_aleph_space
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_5 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Unit) → TopologyByExample.SigmaLocallyFiniteBase Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Unit)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Unit := (i_6 v_second_countable)
    have i_7 : (TopologyByExample.SigmaLocallyFiniteBase Unit) → TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Unit)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Unit := (i_7 v_sigma_locally_finite_base)
    have i_8 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.SigmaLocallyFiniteKNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Unit)
    have v_aleph_space : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Unit := (i_8 v_regular_hausdorff v_sigma_locally_finite_k_network)
    exact v_aleph_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.Aleph.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ aleph-zero-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have i_5 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Empty) → TopologyByExample.CountableKNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Empty)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Empty := (i_6 v_second_countable)
    have i_7 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.CountableKNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty)
    have v_aleph_zero_space : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableKNetwork Empty := (i_7 v_regular_hausdorff v_countable_k_network)
    exact v_aleph_zero_space
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_5 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_5 v_embeddable_in_real_line)
    have i_6 : (SecondCountableTopology Unit) → TopologyByExample.CountableKNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Unit)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Unit := (i_6 v_second_countable)
    have i_7 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.CountableKNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit)
    have v_aleph_zero_space : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableKNetwork Unit := (i_7 v_regular_hausdorff v_countable_k_network)
    exact v_aleph_zero_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.AlephZero.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ alexandrov
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    AlexandrovDiscrete X := by
  have s1 : AlexandrovDiscrete Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (LocallyConnectedSpace Empty) → (ZeroDimensionalSpace Empty) → AlexandrovDiscrete Empty := by
      intro h1 h2
      exact (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_3 v_locally_connected v_zero_dimensional)
    exact v_alexandrov
  have s2 : AlexandrovDiscrete Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    exact v_alexandrov
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~almost-discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.AlmostDiscreteSpace X) := by
  have s1 : ¬(TopologyByExample.AlmostDiscreteSpace Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.AlmostDiscreteSpace Empty) → ¬(DiscreteTopology Empty) := by
      intro h1
      exact (TopologyByExample.AlmostDiscreteSpace.not_discreteTopology : ¬(DiscreteTopology Empty))
    have v_almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace Empty) := fun hj ↦ (i_2 hj) v_discrete
    exact v_almost_discrete
  have s2 : ¬(TopologyByExample.AlmostDiscreteSpace Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.AlmostDiscreteSpace Unit) → ¬(DiscreteTopology Unit) := by
      intro h1
      exact (TopologyByExample.AlmostDiscreteSpace.not_discreteTopology : ¬(DiscreteTopology Unit))
    have v_almost_discrete : ¬(TopologyByExample.AlmostDiscreteSpace Unit) := fun hj ↦ (i_2 hj) v_discrete
    exact v_almost_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.almostDiscreteSpace_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ alpha-1-5
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .half X := by
  have s1 : TopologyByExample.Alpha.Space .half Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    exact v_alpha_1_5
  have s2 : TopologyByExample.Alpha.Space .half Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    exact v_alpha_1_5
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ alpha-1
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .one X := by
  have s1 : TopologyByExample.Alpha.Space .one Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    exact v_alpha_1
  have s2 : TopologyByExample.Alpha.Space .one Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    exact v_alpha_1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ alpha-2
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .two X := by
  have s1 : TopologyByExample.Alpha.Space .two Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    exact v_alpha_2
  have s2 : TopologyByExample.Alpha.Space .two Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    exact v_alpha_2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ alpha-3
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .three X := by
  have s1 : TopologyByExample.Alpha.Space .three Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Empty) → TopologyByExample.Alpha.Space .three Empty := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Empty)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Empty := (i_6 v_alpha_2)
    exact v_alpha_3
  have s2 : TopologyByExample.Alpha.Space .three Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Unit) → TopologyByExample.Alpha.Space .three Unit := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Unit)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Unit := (i_6 v_alpha_2)
    exact v_alpha_3
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ alpha-4
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .four X := by
  have s1 : TopologyByExample.Alpha.Space .four Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Empty) → TopologyByExample.Alpha.Space .three Empty := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Empty)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Empty := (i_6 v_alpha_2)
    have i_7 : (TopologyByExample.Alpha.Space .three Empty) → TopologyByExample.Alpha.Space .four Empty := by
      intro h1
      exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four Empty)
    have v_alpha_4 : TopologyByExample.Alpha.Space .four Empty := (i_7 v_alpha_3)
    exact v_alpha_4
  have s2 : TopologyByExample.Alpha.Space .four Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Unit) → TopologyByExample.Alpha.Space .three Unit := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Unit)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Unit := (i_6 v_alpha_2)
    have i_7 : (TopologyByExample.Alpha.Space .three Unit) → TopologyByExample.Alpha.Space .four Unit := by
      intro h1
      exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four Unit)
    have v_alpha_4 : TopologyByExample.Alpha.Space .four Unit := (i_7 v_alpha_3)
    exact v_alpha_4
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ anticompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AnticompactSpace X := by
  have s1 : TopologyByExample.AnticompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.AnticompactSpace Empty := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Empty)
    have v_anticompact : TopologyByExample.AnticompactSpace Empty := (i_2 v_finite)
    exact v_anticompact
  have s2 : TopologyByExample.AnticompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.AnticompactSpace Unit := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Unit)
    have v_anticompact : TopologyByExample.AnticompactSpace Unit := (i_2 v_finite)
    exact v_anticompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.anticompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.anticompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X := by
  have s1 : TopologyByExample.InjectivelyPathConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    exact v_arc_connected
  have s2 : TopologyByExample.InjectivelyPathConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.InjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Unit := (i_1 v_subsingleton)
    exact v_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ artinian
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArtinianSpace X := by
  have s1 : TopologyByExample.ArtinianSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Finite (TopologicalSpace.Opens Empty) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Empty))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Empty) := (i_2 v_finite)
    have i_3 : (Finite (TopologicalSpace.Opens Empty)) → TopologyByExample.ArtinianSpace Empty := by
      intro h1
      exact (TopologyByExample.FiniteOpens.artinian h1 : TopologyByExample.ArtinianSpace Empty)
    have v_artinian : TopologyByExample.ArtinianSpace Empty := (i_3 v_finitely_many_open_sets)
    exact v_artinian
  have s2 : TopologyByExample.ArtinianSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Finite (TopologicalSpace.Opens Unit) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Unit))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Unit) := (i_2 v_finite)
    have i_3 : (Finite (TopologicalSpace.Opens Unit)) → TopologyByExample.ArtinianSpace Unit := by
      intro h1
      exact (TopologyByExample.FiniteOpens.artinian h1 : TopologyByExample.ArtinianSpace Unit)
    have v_artinian : TopologyByExample.ArtinianSpace Unit := (i_3 v_finitely_many_open_sets)
    exact v_artinian
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.ArtinianSpace.invariant h.some).2 s1
  · exact (TopologyByExample.ArtinianSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ aspherical
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AsphericalSpace X := by
  have s1 : TopologyByExample.AsphericalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.AsphericalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_aspherical : TopologyByExample.AsphericalSpace Empty)
    have v_aspherical : TopologyByExample.AsphericalSpace Empty := (i_1 v_subsingleton)
    exact v_aspherical
  have s2 : TopologyByExample.AsphericalSpace Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.AsphericalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.contractible_aspherical : TopologyByExample.AsphericalSpace Unit)
    have v_aspherical : TopologyByExample.AsphericalSpace Unit := (i_1 v_contractible)
    exact v_aspherical
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.asphericalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~at-least-four-points
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(4 ≤ Cardinal.mk X) := by
  have s1 : ¬(4 ≤ Cardinal.mk Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Empty) → ¬(Subsingleton Empty) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Empty))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Empty) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Empty) → 3 ≤ Cardinal.mk Empty := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Empty)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Empty) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  have s2 : ¬(4 ≤ Cardinal.mk Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Unit)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ ~at-least-three-points
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(3 ≤ Cardinal.mk X) := by
  have s1 : ¬(3 ≤ Cardinal.mk Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Empty) → ¬(Subsingleton Empty) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Empty))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Empty) := fun hj ↦ (i_1 hj) v_subsingleton
    exact v_at_least_three_points
  have s2 : ¬(3 ≤ Cardinal.mk Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    exact v_at_least_three_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.SmallCardinalities.three_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.SmallCardinalities.three_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ b-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BSpace X := by
  have s1 : TopologyByExample.BSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (LocallyConnectedSpace Empty) → (ZeroDimensionalSpace Empty) → AlexandrovDiscrete Empty := by
      intro h1 h2
      exact (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_3 v_locally_connected v_zero_dimensional)
    have i_4 : (AlexandrovDiscrete Empty) → TopologyByExample.BSpace Empty := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Empty)
    have v_b_space : TopologyByExample.BSpace Empty := (i_4 v_alexandrov)
    exact v_b_space
  have s2 : TopologyByExample.BSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    have i_3 : (AlexandrovDiscrete Unit) → TopologyByExample.BSpace Unit := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Unit)
    have v_b_space : TopologyByExample.BSpace Unit := (i_3 v_alexandrov)
    exact v_b_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.bSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.bSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ baire
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    BaireSpace X := by
  have s1 : BaireSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → BaireSpace Empty := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite : BaireSpace Empty)
    have v_baire : BaireSpace Empty := (i_2 v_finite)
    exact v_baire
  have s2 : BaireSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → BaireSpace Unit := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite : BaireSpace Unit)
    have v_baire : BaireSpace Unit := (i_2 v_finite)
    exact v_baire
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ basically-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BasicallyDisconnectedSpace X := by
  have s1 : TopologyByExample.BasicallyDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.BasicallyDisconnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace Empty)
    have v_basically_disconnected : TopologyByExample.BasicallyDisconnectedSpace Empty := (i_4 v_strongly_connected)
    exact v_basically_disconnected
  have s2 : TopologyByExample.BasicallyDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_2 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_2 v_contractible)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_3 v_biconnected v_path_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Unit) → TopologyByExample.BasicallyDisconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace Unit)
    have v_basically_disconnected : TopologyByExample.BasicallyDisconnectedSpace Unit := (i_4 v_strongly_connected)
    exact v_basically_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ below-measurable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BelowMeasurable X := by
  have s1 : TopologyByExample.BelowMeasurable Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable Empty := by
      intro h1
      exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable Empty)
    have v_below_measurable : TopologyByExample.BelowMeasurable Empty := (i_4 v_cardinality_at_most_2_to_c)
    exact v_below_measurable
  have s2 : TopologyByExample.BelowMeasurable Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum) → TopologyByExample.BelowMeasurable Unit := by
      intro h1
      exact (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable Unit)
    have v_below_measurable : TopologyByExample.BelowMeasurable Unit := (i_4 v_cardinality_at_most_2_to_c)
    exact v_below_measurable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 s1
  · exact (TopologyByExample.BelowMeasurable.congr h.some).2 s2
-- subsingleton-characterisation ⇒ biconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X := by
  have s1 : TopologyByExample.BiconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    exact v_biconnected
  have s2 : TopologyByExample.BiconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    exact v_biconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ bihomogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BihomogeneousSpace X := by
  have s1 : TopologyByExample.BihomogeneousSpace Empty := by
    have v_bihomogeneous : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
    exact v_bihomogeneous
  have s2 : TopologyByExample.BihomogeneousSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → TopologyByExample.BihomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit)
    have v_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit := (i_1 v_admits_topological_group_structure)
    exact v_bihomogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.bihomogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ c-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CSpace X := by
  have s1 : TopologyByExample.CSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (LocallyConnectedSpace Empty) → (ZeroDimensionalSpace Empty) → AlexandrovDiscrete Empty := by
      intro h1 h2
      exact (TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_3 v_locally_connected v_zero_dimensional)
    have i_4 : (AlexandrovDiscrete Empty) → TopologyByExample.BSpace Empty := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Empty)
    have v_b_space : TopologyByExample.BSpace Empty := (i_4 v_alexandrov)
    have i_5 : (TopologyByExample.BSpace Empty) → TopologyByExample.CSpace Empty := by
      intro h1
      exact (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace Empty)
    have v_c_space : TopologyByExample.CSpace Empty := (i_5 v_b_space)
    exact v_c_space
  have s2 : TopologyByExample.CSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    have i_3 : (AlexandrovDiscrete Unit) → TopologyByExample.BSpace Unit := by
      intro h1
      exact (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace Unit)
    have v_b_space : TopologyByExample.BSpace Unit := (i_3 v_alexandrov)
    have i_4 : (TopologyByExample.BSpace Unit) → TopologyByExample.CSpace Unit := by
      intro h1
      exact (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace Unit)
    have v_c_space : TopologyByExample.CSpace Unit := (i_4 v_b_space)
    exact v_c_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~cardinality-aleph-one
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.aleph 1) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.aleph 1) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Cardinal.mk Empty = Cardinal.aleph 1) → ¬(Countable Empty) := by
      intro h1
      exact (TopologyByExample.CardinalityAlephOne.not_countable h1 : ¬(Countable Empty))
    have v_cardinality_aleph_one : ¬(Cardinal.mk Empty = Cardinal.aleph 1) := fun hj ↦ (i_3 hj) v_countable
    exact v_cardinality_aleph_one
  have s2 : ¬(Cardinal.mk Unit = Cardinal.aleph 1) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Cardinal.mk Unit = Cardinal.aleph 1) → ¬(Countable Unit) := by
      intro h1
      exact (TopologyByExample.CardinalityAlephOne.not_countable h1 : ¬(Countable Unit))
    have v_cardinality_aleph_one : ¬(Cardinal.mk Unit = Cardinal.aleph 1) := fun hj ↦ (i_3 hj) v_countable
    exact v_cardinality_aleph_one
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.CardinalityAlephOne.invariant h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.CardinalityAlephOne.invariant h.some).1 hx)
-- subsingleton-characterisation ⇒ cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  have s2 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cardinality-at-most-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X ≤ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Empty ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Empty ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_c
  have s2 : Cardinal.mk Unit ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Unit ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Unit ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~cardinality-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.continuum) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → Cardinal.mk Empty < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Empty < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Empty < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Empty = Cardinal.continuum) → ¬(Cardinal.mk Empty < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Empty < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Empty = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  have s2 : ¬(Cardinal.mk Unit = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → Cardinal.mk Unit < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Unit < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Unit < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Unit = Cardinal.continuum) → ¬(Cardinal.mk Unit < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Unit < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Unit = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ cardinality-less-than-2-to-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X < 2 ^ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty < 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Empty ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Empty ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Empty ≤ Cardinal.continuum) → Cardinal.mk Empty < 2 ^ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk Empty < 2 ^ Cardinal.continuum)
    have v_cardinality_less_than_2_to_c : Cardinal.mk Empty < 2 ^ Cardinal.continuum := (i_4 v_cardinality_at_most_c)
    exact v_cardinality_less_than_2_to_c
  have s2 : Cardinal.mk Unit < 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Unit ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Unit ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Unit ≤ Cardinal.continuum) → Cardinal.mk Unit < 2 ^ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk Unit < 2 ^ Cardinal.continuum)
    have v_cardinality_less_than_2_to_c : Cardinal.mk Unit < 2 ^ Cardinal.continuum := (i_4 v_cardinality_at_most_c)
    exact v_cardinality_less_than_2_to_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X < Cardinal.continuum := by
  have s1 : Cardinal.mk Empty < Cardinal.continuum := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → Cardinal.mk Empty < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Empty < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Empty < Cardinal.continuum := (i_3 v_countable)
    exact v_cardinality_less_than_c
  have s2 : Cardinal.mk Unit < Cardinal.continuum := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → Cardinal.mk Unit < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Unit < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Unit < Cardinal.continuum := (i_3 v_countable)
    exact v_cardinality_less_than_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityLessThanContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityLessThanContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cech-complete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CechCompleteSpace X := by
  have s1 : TopologyByExample.CechCompleteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Empty) → TopologyByExample.CechCompleteSpace Empty := by
      intro h1
      exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace Empty)
    have v_cech_complete : TopologyByExample.CechCompleteSpace Empty := (i_3 v_completely_metrizable)
    exact v_cech_complete
  have s2 : TopologyByExample.CechCompleteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Unit) → TopologyByExample.CechCompleteSpace Unit := by
      intro h1
      exact (TopologyByExample.CechCompleteSpace.of_completelyMetrizable : TopologyByExample.CechCompleteSpace Unit)
    have v_cech_complete : TopologyByExample.CechCompleteSpace Unit := (i_3 v_completely_metrizable)
    exact v_cech_complete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cechComplete_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cgwh
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X := by
  have s1 : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.KCSpace Empty) → TopologyByExample.WeakHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Empty)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Empty := (i_5 v_kc_space)
    have i_6 : (CompactlyGeneratedSpace Empty) → (TopologyByExample.WeakHausdorffSpace Empty) → CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty)
    have v_cgwh : CompactlyGeneratedSpace Empty ∧ TopologyByExample.WeakHausdorffSpace Empty := (i_6 v_k2_space v_weak_hausdorff)
    exact v_cgwh
  have s2 : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → CompactlyGeneratedSpace Unit := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Unit)
    have v_k2_space : CompactlyGeneratedSpace Unit := (i_2 v_sequential)
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.KCSpace Unit) → TopologyByExample.WeakHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Unit)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Unit := (i_5 v_kc_space)
    have i_6 : (CompactlyGeneratedSpace Unit) → (TopologyByExample.WeakHausdorffSpace Unit) → CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit)
    have v_cgwh : CompactlyGeneratedSpace Unit ∧ TopologyByExample.WeakHausdorffSpace Unit := (i_6 v_k2_space v_weak_hausdorff)
    exact v_cgwh
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cgwh_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have s1 : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_cw_complex)
    have i_5 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_5 v_paracompact v_t2)
    have i_6 : (TopologicalSpace.SeparableSpace Empty) → (∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Empty) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Empty))
    have v_closed_discrete_continuum : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_6 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  have s2 : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_3 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_cw_complex)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_5 v_compact v_t2)
    have i_6 : (TopologicalSpace.SeparableSpace Unit) → (∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Unit))
    have v_closed_discrete_continuum : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_6 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ closed-retracts
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ClosedRetracts X := by
  have s1 : TopologyByExample.ClosedRetracts Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.ClosedRetracts Empty := by
      intro h1
      exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts Empty)
    have v_closed_retracts : TopologyByExample.ClosedRetracts Empty := (i_2 v_t2)
    exact v_closed_retracts
  have s2 : TopologyByExample.ClosedRetracts Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.ClosedRetracts Unit := by
      intro h1
      exact (TopologyByExample.closedRetracts_of_t2 : TopologyByExample.ClosedRetracts Unit)
    have v_closed_retracts : TopologyByExample.ClosedRetracts Unit := (i_2 v_t2)
    exact v_closed_retracts
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.closedRetracts_iff h.some).2 s2
-- subsingleton-characterisation ⇒ coherent
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoherentSpace X := by
  have s1 : TopologyByExample.CoherentSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have i_3 : (RegularSpace Empty) → TopologyByExample.CoherentSpace Empty := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace Empty)
    have v_coherent : TopologyByExample.CoherentSpace Empty := (i_3 v_regular)
    exact v_coherent
  have s2 : TopologyByExample.CoherentSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have i_3 : (RegularSpace Unit) → TopologyByExample.CoherentSpace Unit := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace Unit)
    have v_coherent : TopologyByExample.CoherentSpace Unit := (i_3 v_regular)
    exact v_coherent
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ collectionwise-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CollectionwiseHausdorffSpace X := by
  have s1 : TopologyByExample.CollectionwiseHausdorffSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) → TopologyByExample.CollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Empty)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Empty := (i_4 v_hereditarily_collectionwise_normal)
    have i_5 : (TopologyByExample.CollectionwiseNormalSpace Empty) → TopologyByExample.CollectionwiseHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace Empty)
    have v_collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace Empty := (i_5 v_collectionwise_normal)
    exact v_collectionwise_hausdorff
  have s2 : TopologyByExample.CollectionwiseHausdorffSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit) → TopologyByExample.CollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Unit)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Unit := (i_4 v_hereditarily_collectionwise_normal)
    have i_5 : (TopologyByExample.CollectionwiseNormalSpace Unit) → TopologyByExample.CollectionwiseHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.collectionwiseHausdorff_of_collectionwise : TopologyByExample.CollectionwiseHausdorffSpace Unit)
    have v_collectionwise_hausdorff : TopologyByExample.CollectionwiseHausdorffSpace Unit := (i_5 v_collectionwise_normal)
    exact v_collectionwise_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.collectionwiseHausdorff_iff h.some).2 s2
-- subsingleton-characterisation ⇒ collectionwise-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.CollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) → TopologyByExample.CollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Empty)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Empty := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  have s2 : TopologyByExample.CollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit) → TopologyByExample.CollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Unit)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Unit := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s2
-- subsingleton-characterisation ⇒ compact-open-basis
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PrespectralSpace X := by
  have s1 : PrespectralSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (LocallyConnectedSpace Empty) → (TopologyByExample.EmbeddableInRealLine Empty) → LocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact : LocallyCompactSpace Empty)
    have v_locally_compact : LocallyCompactSpace Empty := (i_3 v_locally_connected v_embeddable_in_real_line)
    have i_4 : (ZeroDimensionalSpace Empty) → (LocallyCompactSpace Empty) → PrespectralSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact : PrespectralSpace Empty)
    have v_compact_open_basis : PrespectralSpace Empty := (i_4 v_zero_dimensional v_locally_compact)
    exact v_compact_open_basis
  have s2 : PrespectralSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_3 v_fixed_point_property v_embeddable_in_real_line)
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → (CompactSpace Unit) → LocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace Unit)
    have v_locally_compact : LocallyCompactSpace Unit := (i_4 v_cw_complex v_compact)
    have i_5 : (ZeroDimensionalSpace Unit) → (LocallyCompactSpace Unit) → PrespectralSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact : PrespectralSpace Unit)
    have v_compact_open_basis : PrespectralSpace Unit := (i_5 v_zero_dimensional v_locally_compact)
    exact v_compact_open_basis
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.prespectralSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.prespectralSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ compact-open-homeo-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X := by
  have s1 : TopologyByExample.CompactOpenHomeoGroup Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → TopologyByExample.CompactOpenHomeoGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup Empty)
    have v_compact_open_homeo_group : TopologyByExample.CompactOpenHomeoGroup Empty := (i_1 v_rigid)
    exact v_compact_open_homeo_group
  have s2 : TopologyByExample.CompactOpenHomeoGroup Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.RigidSpace Unit) → TopologyByExample.CompactOpenHomeoGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup : TopologyByExample.CompactOpenHomeoGroup Unit)
    have v_compact_open_homeo_group : TopologyByExample.CompactOpenHomeoGroup Unit := (i_1 v_rigid)
    exact v_compact_open_homeo_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff h.some).2 s2
-- subsingleton-characterisation ⇒ compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X := by
  have s1 : CompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    exact v_compact
  have s2 : CompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    exact v_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-metrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  have s1 : TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    exact v_completely_metrizable
  have s2 : TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    exact v_completely_metrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-normal-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyNormalSpace X ∧ T2Space X := by
  have s1 : CompletelyNormalSpace Empty ∧ T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompletelyNormalSpace Empty) → (T2Space Empty) → CompletelyNormalSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace Empty ∧ T2Space Empty)
    have v_completely_normal_hausdorff : CompletelyNormalSpace Empty ∧ T2Space Empty := (i_4 v_completely_normal v_t2)
    exact v_completely_normal_hausdorff
  have s2 : CompletelyNormalSpace Unit ∧ T2Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (CompletelyNormalSpace Unit) → (T2Space Unit) → CompletelyNormalSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace Unit ∧ T2Space Unit)
    have v_completely_normal_hausdorff : CompletelyNormalSpace Unit ∧ T2Space Unit := (i_4 v_completely_normal v_t2)
    exact v_completely_normal_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ completely-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyNormalSpace X := by
  have s1 : CompletelyNormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_2 v_perfectly_normal)
    exact v_completely_normal
  have s2 : CompletelyNormalSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_2 v_perfectly_normal)
    exact v_completely_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-regular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyRegularSpace X := by
  have s1 : CompletelyRegularSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_2 v_zero_dimensional)
    exact v_completely_regular
  have s2 : CompletelyRegularSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    exact v_completely_regular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ connected-quasicomponents
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ConnectedQuasicomponents X := by
  have s1 : TopologyByExample.ConnectedQuasicomponents Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (ZeroDimensionalSpace Empty) → TopologyByExample.ConnectedQuasicomponents Empty := by
      intro h1
      exact (TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional : TopologyByExample.ConnectedQuasicomponents Empty)
    have v_connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents Empty := (i_2 v_zero_dimensional)
    exact v_connected_quasicomponents
  have s2 : TopologyByExample.ConnectedQuasicomponents Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → TopologyByExample.ConnectedQuasicomponents Unit := by
      intro h1 h2
      exact (TopologyByExample.ConnectedQuasicomponents.of_compact : TopologyByExample.ConnectedQuasicomponents Unit)
    have v_connected_quasicomponents : TopologyByExample.ConnectedQuasicomponents Unit := (i_3 v_compact v_t2)
    exact v_connected_quasicomponents
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 s1
  · exact (TopologyByExample.ConnectedQuasicomponents.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PreconnectedSpace X := by
  have s1 : PreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → PreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : PreconnectedSpace Empty)
    have v_connected : PreconnectedSpace Empty := (i_2 v_biconnected)
    exact v_connected
  have s2 : PreconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_1 v_fixed_point_property)
    exact v_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~contains-beta-nat
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.ContainsBetaNat X) := by
  have s1 : ¬(TopologyByExample.ContainsBetaNat Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.ContainsBetaNat Empty) → ¬(TopologyByExample.SubmetrizableSpace Empty) := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat : ¬(TopologyByExample.SubmetrizableSpace Empty))
    have v_contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat Empty) := fun hj ↦ (i_2 hj) v_submetrizable
    exact v_contains_beta_nat
  have s2 : ¬(TopologyByExample.ContainsBetaNat Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.ContainsBetaNat Unit) → ¬(TopologyByExample.SubmetrizableSpace Unit) := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat : ¬(TopologyByExample.SubmetrizableSpace Unit))
    have v_contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat Unit) := fun hj ↦ (i_2 hj) v_submetrizable
    exact v_contains_beta_nat
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ continuum-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_4 v_subsingleton)
    have i_5 : (TopologyByExample.BiconnectedSpace Empty) → PreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : PreconnectedSpace Empty)
    have v_connected : PreconnectedSpace Empty := (i_5 v_biconnected)
    have i_6 : (CompactSpace Empty) → (T2Space Empty) → (PreconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty)
    have v_continuum_space : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := (i_6 v_compact v_t2 v_connected)
    exact v_continuum_space
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_3 v_fixed_point_property)
    have i_4 : (CompactSpace Unit) → (T2Space Unit) → (PreconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit)
    have v_continuum_space : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := (i_4 v_compact v_t2 v_connected)
    exact v_continuum_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ core-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoreCompactSpace X := by
  have s1 : TopologyByExample.CoreCompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_2 : (LocallyConnectedSpace Empty) → (TopologyByExample.EmbeddableInRealLine Empty) → LocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact : LocallyCompactSpace Empty)
    have v_locally_compact : LocallyCompactSpace Empty := (i_2 v_locally_connected v_embeddable_in_real_line)
    have i_3 : (LocallyCompactSpace Empty) → TopologyByExample.CoreCompactSpace Empty := by
      intro h1
      exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace Empty)
    have v_core_compact : TopologyByExample.CoreCompactSpace Empty := (i_3 v_locally_compact)
    exact v_core_compact
  have s2 : TopologyByExample.CoreCompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → (CompactSpace Unit) → LocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace Unit)
    have v_locally_compact : LocallyCompactSpace Unit := (i_2 v_cw_complex v_compact)
    have i_3 : (LocallyCompactSpace Unit) → TopologyByExample.CoreCompactSpace Unit := by
      intro h1
      exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace Unit)
    have v_core_compact : TopologyByExample.CoreCompactSpace Unit := (i_3 v_locally_compact)
    exact v_core_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ corson-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CorsonCompactSpace X := by
  have s1 : TopologyByExample.CorsonCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.EberleinCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact : TopologyByExample.EberleinCompactSpace Empty)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Empty := (i_3 v_finite v_t2)
    have i_4 : (TopologyByExample.EberleinCompactSpace Empty) → TopologyByExample.CorsonCompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace Empty)
    have v_corson_compact : TopologyByExample.CorsonCompactSpace Empty := (i_4 v_eberlein_compact)
    exact v_corson_compact
  have s2 : TopologyByExample.CorsonCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.EberleinCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace Unit)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Unit := (i_3 v_compact v_metrizable)
    have i_4 : (TopologyByExample.EberleinCompactSpace Unit) → TopologyByExample.CorsonCompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact : TopologyByExample.CorsonCompactSpace Unit)
    have v_corson_compact : TopologyByExample.CorsonCompactSpace Unit := (i_4 v_eberlein_compact)
    exact v_corson_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.corsonCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cosmic
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_5 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_5 v_subsingleton)
    have i_6 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_6 v_finite)
    have i_7 : (Countable Empty) → TopologyByExample.CountableNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Empty)
    have v_countable_network : TopologyByExample.CountableNetwork Empty := (i_7 v_countable)
    have i_8 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.CountableNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty)
    have v_cosmic : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.CountableNetwork Empty := (i_8 v_regular_hausdorff v_countable_network)
    exact v_cosmic
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_5 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_5 v_subsingleton)
    have i_6 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_6 v_finite)
    have i_7 : (Countable Unit) → TopologyByExample.CountableNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Unit)
    have v_countable_network : TopologyByExample.CountableNetwork Unit := (i_7 v_countable)
    have i_8 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.CountableNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit)
    have v_cosmic : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.CountableNetwork Unit := (i_8 v_regular_hausdorff v_countable_network)
    exact v_cosmic
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.Cosmic.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ countable-chain-condition
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have s1 : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have i_3 : (TopologicalSpace.SeparableSpace Empty) → ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1
      exact (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_3 v_separable)
    exact v_countable_chain_condition
  have s2 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_2 : (CompactSpace Unit) → (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1 h2
      exact (TopologyByExample.compact_admitsGroup_implies_ccc : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_2 v_compact v_admits_topological_group_structure)
    exact v_countable_chain_condition
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-dense-homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  have s1 : TopologyByExample.CountableDenseHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.CountableDenseHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace Empty)
    have v_countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Empty := (i_2 v_discrete)
    exact v_countable_dense_homogeneous
  have s2 : TopologyByExample.CountableDenseHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.CountableDenseHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace Unit)
    have v_countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Unit := (i_2 v_discrete)
    exact v_countable_dense_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableDimensionalSpace X := by
  have s1 : TopologyByExample.CountableDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.CountableDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace Empty)
    have v_countable_dimensional : TopologyByExample.CountableDimensionalSpace Empty := (i_1 v_embeddable_in_real_line)
    exact v_countable_dimensional
  have s2 : TopologyByExample.CountableDimensionalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.CountableDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace Unit)
    have v_countable_dimensional : TopologyByExample.CountableDimensionalSpace Unit := (i_1 v_embeddable_in_real_line)
    exact v_countable_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-endomorphisms
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableEndomorphisms X := by
  have s1 : TopologyByExample.CountableEndomorphisms Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.CountableEndomorphisms Empty := by
      intro h1
      exact (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms Empty)
    have v_countable_endomorphisms : TopologyByExample.CountableEndomorphisms Empty := (i_2 v_finite)
    exact v_countable_endomorphisms
  have s2 : TopologyByExample.CountableEndomorphisms Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.CountableEndomorphisms Unit := by
      intro h1
      exact (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms Unit)
    have v_countable_endomorphisms : TopologyByExample.CountableEndomorphisms Unit := (i_2 v_finite)
    exact v_countable_endomorphisms
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableEndomorphisms_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-extent
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Empty) → ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_3 v_lindelof)
    exact v_countable_extent
  have s2 : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Unit) → ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_3 v_lindelof)
    exact v_countable_extent
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X := by
  have s1 : TopologyByExample.CountableHomeomorphismGroup Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.CountableHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup Empty)
    have v_countable_homeomorphism_group : TopologyByExample.CountableHomeomorphismGroup Empty := (i_1 v_subsingleton)
    exact v_countable_homeomorphism_group
  have s2 : TopologyByExample.CountableHomeomorphismGroup Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.CountableHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup : TopologyByExample.CountableHomeomorphismGroup Unit)
    have v_countable_homeomorphism_group : TopologyByExample.CountableHomeomorphismGroup Unit := (i_1 v_subsingleton)
    exact v_countable_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-k-network
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableKNetwork X := by
  have s1 : TopologyByExample.CountableKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.CountableKNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Empty)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Empty := (i_2 v_second_countable)
    exact v_countable_k_network
  have s2 : TopologyByExample.CountableKNetwork Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.CountableKNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork Unit)
    have v_countable_k_network : TopologyByExample.CountableKNetwork Unit := (i_2 v_second_countable)
    exact v_countable_k_network
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 s1
  · exact (TopologyByExample.CountableKNetwork.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ countable-network
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableNetwork X := by
  have s1 : TopologyByExample.CountableNetwork Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CountableNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Empty)
    have v_countable_network : TopologyByExample.CountableNetwork Empty := (i_3 v_countable)
    exact v_countable_network
  have s2 : TopologyByExample.CountableNetwork Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CountableNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Unit)
    have v_countable_network : TopologyByExample.CountableNetwork Unit := (i_3 v_countable)
    exact v_countable_network
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 s1
  · exact (TopologyByExample.CountableNetwork.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ countable-pi-character
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablePiCharacter X := by
  have s1 : TopologyByExample.CountablePiCharacter Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.CountablePiCharacter Empty := by
      intro h1
      exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter Empty)
    have v_countable_pi_character : TopologyByExample.CountablePiCharacter Empty := (i_3 v_first_countable)
    exact v_countable_pi_character
  have s2 : TopologyByExample.CountablePiCharacter Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.CountablePiCharacter Unit := by
      intro h1
      exact (TopologyByExample.CountablePiCharacter.of_first : TopologyByExample.CountablePiCharacter Unit)
    have v_countable_pi_character : TopologyByExample.CountablePiCharacter Unit := (i_3 v_first_countable)
    exact v_countable_pi_character
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 s1
  · exact (TopologyByExample.CountablePiCharacter.congr h.some).2 s2
-- subsingleton-characterisation ⇒ countable-pi-weight
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablePiWeight X := by
  have s1 : TopologyByExample.CountablePiWeight Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.CountablePiWeight Empty := by
      intro h1
      exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight Empty)
    have v_countable_pi_weight : TopologyByExample.CountablePiWeight Empty := (i_2 v_second_countable)
    exact v_countable_pi_weight
  have s2 : TopologyByExample.CountablePiWeight Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.CountablePiWeight Unit := by
      intro h1
      exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight Unit)
    have v_countable_pi_weight : TopologyByExample.CountablePiWeight Unit := (i_2 v_second_countable)
    exact v_countable_pi_weight
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 s1
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 s2
-- subsingleton-characterisation ⇒ countable-sets-closed
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableSetsClosed X := by
  have s1 : TopologyByExample.CountableSetsClosed Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_3 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Empty) → TopologyByExample.PSpace Empty := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Empty)
    have v_p_space : TopologyByExample.PSpace Empty := (i_4 v_discrete)
    have i_5 : (T1Space Empty) → (TopologyByExample.PSpace Empty) → TopologyByExample.CountableSetsClosed Empty := by
      intro h1 h2
      exact (TopologyByExample.countableSetsClosed_of_t1_pSpace : TopologyByExample.CountableSetsClosed Empty)
    have v_countable_sets_closed : TopologyByExample.CountableSetsClosed Empty := (i_5 v_t1 v_p_space)
    exact v_countable_sets_closed
  have s2 : TopologyByExample.CountableSetsClosed Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → TopologyByExample.PSpace Unit := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Unit)
    have v_p_space : TopologyByExample.PSpace Unit := (i_4 v_discrete)
    have i_5 : (T1Space Unit) → (TopologyByExample.PSpace Unit) → TopologyByExample.CountableSetsClosed Unit := by
      intro h1 h2
      exact (TopologyByExample.countableSetsClosed_of_t1_pSpace : TopologyByExample.CountableSetsClosed Unit)
    have v_countable_sets_closed : TopologyByExample.CountableSetsClosed Unit := (i_5 v_t1 v_p_space)
    exact v_countable_sets_closed
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableSetsClosed_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-spread
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableSpread X := by
  have s1 : TopologyByExample.CountableSpread Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (HereditarilyLindelofSpace Empty) → TopologyByExample.CountableSpread Empty := by
      intro h1
      exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread Empty)
    have v_countable_spread : TopologyByExample.CountableSpread Empty := (i_3 v_hereditarily_lindelof)
    exact v_countable_spread
  have s2 : TopologyByExample.CountableSpread Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (HereditarilyLindelofSpace Unit) → TopologyByExample.CountableSpread Unit := by
      intro h1
      exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread Unit)
    have v_countable_spread : TopologyByExample.CountableSpread Unit := (i_3 v_hereditarily_lindelof)
    exact v_countable_spread
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-tightness
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyTightSpace X := by
  have s1 : TopologyByExample.CountablyTightSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → TopologyByExample.CountablyTightSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace Empty)
    have v_countable_tightness : TopologyByExample.CountablyTightSpace Empty := (i_2 v_sequential)
    exact v_countable_tightness
  have s2 : TopologyByExample.CountablyTightSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → TopologyByExample.CountablyTightSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace Unit)
    have v_countable_tightness : TopologyByExample.CountablyTightSpace Unit := (i_2 v_sequential)
    exact v_countable_tightness
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Countable X := by
  have s1 : Countable Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    exact v_countable
  have s2 : Countable Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    exact v_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countably-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CountablyCompactSpace X := by
  have s1 : CountablyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → CountablyCompactSpace Empty := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Empty)
    have v_countably_compact : CountablyCompactSpace Empty := (i_3 v_compact)
    exact v_countably_compact
  have s2 : CountablyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    exact v_countably_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~countably-infinite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.aleph0) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.aleph0) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Cardinal.mk Empty = Cardinal.aleph0) → ¬(Finite Empty) := by
      intro h1
      exact (TopologyByExample.not_finite_of_cardinalityAleph0 h1 : ¬(Finite Empty))
    have v_countably_infinite : ¬(Cardinal.mk Empty = Cardinal.aleph0) := fun hj ↦ (i_2 hj) v_finite
    exact v_countably_infinite
  have s2 : ¬(Cardinal.mk Unit = Cardinal.aleph0) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Cardinal.mk Unit = Cardinal.aleph0) → ¬(Finite Unit) := by
      intro h1
      exact (TopologyByExample.not_finite_of_cardinalityAleph0 h1 : ¬(Finite Unit))
    have v_countably_infinite : ¬(Cardinal.mk Unit = Cardinal.aleph0) := fun hj ↦ (i_2 hj) v_finite
    exact v_countably_infinite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ countably-metacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyMetacompactSpace X := by
  have s1 : TopologyByExample.CountablyMetacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CountablyParacompactSpace Empty) → TopologyByExample.CountablyMetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Empty)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Empty := (i_3 v_countably_paracompact)
    exact v_countably_metacompact
  have s2 : TopologyByExample.CountablyMetacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CountablyParacompactSpace Unit) → TopologyByExample.CountablyMetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Unit)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Unit := (i_3 v_countably_paracompact)
    exact v_countably_metacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countably-paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyParacompactSpace X := by
  have s1 : TopologyByExample.CountablyParacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_2 v_perfectly_normal)
    exact v_countably_paracompact
  have s2 : TopologyByExample.CountablyParacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_2 v_perfectly_normal)
    exact v_countably_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cozero-complemented
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CozeroComplementedSpace X := by
  have s1 : TopologyByExample.CozeroComplementedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.CozeroComplementedSpace Empty := by
      intro h1
      exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace Empty)
    have v_cozero_complemented : TopologyByExample.CozeroComplementedSpace Empty := (i_2 v_perfectly_normal)
    exact v_cozero_complemented
  have s2 : TopologyByExample.CozeroComplementedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.CozeroComplementedSpace Unit := by
      intro h1
      exact (TopologyByExample.perfectlyNormal_cozeroComplemented : TopologyByExample.CozeroComplementedSpace Unit)
    have v_cozero_complemented : TopologyByExample.CozeroComplementedSpace Unit := (i_2 v_perfectly_normal)
    exact v_cozero_complemented
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cozeroComplementedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~cut-point-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.CutPointSpace X) := by
  have s1 : ¬(TopologyByExample.CutPointSpace Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → (TopologyByExample.HasCutPoint Empty) → TopologyByExample.HasDispersionPoint Empty := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint : TopologyByExample.HasDispersionPoint Empty)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Empty) := fun hj ↦ v_has_dispersion_point (i_2 v_biconnected hj)
    have i_3 : (TopologyByExample.CutPointSpace Empty) → TopologyByExample.HasCutPoint Empty := by
      intro h1
      exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint Empty)
    have v_cut_point_space : ¬(TopologyByExample.CutPointSpace Empty) := fun hj ↦ v_has_cut_point (i_3 hj)
    exact v_cut_point_space
  have s2 : ¬(TopologyByExample.CutPointSpace Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (TopologyByExample.HasCutPoint Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_hasCutPoint : 3 ≤ Cardinal.mk Unit)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    have i_3 : (TopologyByExample.CutPointSpace Unit) → TopologyByExample.HasCutPoint Unit := by
      intro h1
      exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint Unit)
    have v_cut_point_space : ¬(TopologyByExample.CutPointSpace Unit) := fun hj ↦ v_has_cut_point (i_3 hj)
    exact v_cut_point_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ cw-complex
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CWComplexSpace X := by
  have s1 : TopologyByExample.CWComplexSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    exact v_cw_complex
  have s2 : TopologyByExample.CWComplexSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    exact v_cw_complex
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ d-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DSpace X := by
  have s1 : TopologyByExample.DSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    have i_3 : (T1Space Empty) → TopologyByExample.DSpace Empty := by
      intro h1
      exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace Empty)
    have v_d_space : TopologyByExample.DSpace Empty := (i_3 v_t1)
    exact v_d_space
  have s2 : TopologyByExample.DSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    have i_3 : (T1Space Unit) → TopologyByExample.DSpace Unit := by
      intro h1
      exact (TopologyByExample.dSpace_of_t1Space : TopologyByExample.DSpace Unit)
    have v_d_space : TopologyByExample.DSpace Unit := (i_3 v_t1)
    exact v_d_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ density-at-most-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum := by
  have s1 : TopologyByExample.Cardinals.density Empty ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have i_3 : (TopologicalSpace.SeparableSpace Empty) → TopologyByExample.Cardinals.density Empty ≤ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density Empty ≤ Cardinal.continuum)
    have v_density_at_most_c : TopologyByExample.Cardinals.density Empty ≤ Cardinal.continuum := (i_3 v_separable)
    exact v_density_at_most_c
  have s2 : TopologyByExample.Cardinals.density Unit ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    have i_3 : (TopologicalSpace.SeparableSpace Unit) → TopologyByExample.Cardinals.density Unit ≤ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.SmallDensity.of_separable : TopologyByExample.Cardinals.density Unit ≤ Cardinal.continuum)
    have v_density_at_most_c : TopologyByExample.Cardinals.density Unit ≤ Cardinal.continuum := (i_3 v_separable)
    exact v_density_at_most_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.SmallDensity.congr h.some).2 s1
  · exact (TopologyByExample.SmallDensity.congr h.some).2 s2
-- subsingleton-characterisation ⇒ developable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Develop.Developable X := by
  have s1 : TopologyByExample.Develop.Developable Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_2 v_metrizable)
    exact v_developable
  have s2 : TopologyByExample.Develop.Developable Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_2 v_metrizable)
    exact v_developable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Develop.dev_iff h.some).2 s1
  · exact (TopologyByExample.Develop.dev_iff h.some).2 s2
-- subsingleton-characterisation ⇒ dieudonne-complete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DieudonneCompleteSpace X := by
  have s1 : TopologyByExample.DieudonneCompleteSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → TopologyByExample.DieudonneCompleteSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2 : TopologyByExample.DieudonneCompleteSpace Empty)
    have v_dieudonne_complete : TopologyByExample.DieudonneCompleteSpace Empty := (i_3 v_paracompact v_t2)
    exact v_dieudonne_complete
  have s2 : TopologyByExample.DieudonneCompleteSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Unit) → (T2Space Unit) → TopologyByExample.DieudonneCompleteSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2 : TopologyByExample.DieudonneCompleteSpace Unit)
    have v_dieudonne_complete : TopologyByExample.DieudonneCompleteSpace Unit := (i_3 v_paracompact v_t2)
    exact v_dieudonne_complete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dieudonneComplete_iff h.some).2 s2
-- subsingleton-characterisation ⇒ dim-at-most-one
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DimAtMostOneSpace X := by
  have s1 : TopologyByExample.DimAtMostOneSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_1 v_embeddable_in_real_line)
    exact v_dim_at_most_one
  have s2 : TopologyByExample.DimAtMostOneSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_1 v_embeddable_in_real_line)
    exact v_dim_at_most_one
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X := by
  have s1 : DiscreteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    exact v_discrete
  have s2 : DiscreteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    exact v_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.discreteTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.discreteTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ door
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DoorSpace X := by
  have s1 : TopologyByExample.DoorSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.DoorSpace Empty := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Empty)
    have v_door : TopologyByExample.DoorSpace Empty := (i_2 v_discrete)
    exact v_door
  have s2 : TopologyByExample.DoorSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.DoorSpace Unit := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Unit)
    have v_door : TopologyByExample.DoorSpace Unit := (i_2 v_discrete)
    exact v_door
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s1
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ ~dowker
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.DowkerSpace (X)) := by
  have s1 : ¬(TopologyByExample.DowkerSpace (Empty)) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.DowkerSpace (Empty)) → ¬(TopologyByExample.CountablyParacompactSpace Empty) := by
      intro h1
      exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace Empty))
    have v_dowker : ¬(TopologyByExample.DowkerSpace (Empty)) := fun hj ↦ (i_3 hj) v_countably_paracompact
    exact v_dowker
  have s2 : ¬(TopologyByExample.DowkerSpace (Unit)) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.DowkerSpace (Unit)) → ¬(TopologyByExample.CountablyParacompactSpace Unit) := by
      intro h1
      exact (TopologyByExample.DowkerSpace.not_countablyParacompact h1 : ¬(TopologyByExample.CountablyParacompactSpace Unit))
    have v_dowker : ¬(TopologyByExample.DowkerSpace (Unit)) := fun hj ↦ (i_3 hj) v_countably_paracompact
    exact v_dowker
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.DowkerSpace.invariant h.some).1 hx)
-- subsingleton-characterisation ⇒ dyadic
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DyadicSpace X := by
  have s1 : TopologyByExample.DyadicSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.DyadicSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_dyadic : TopologyByExample.DyadicSpace Empty)
    have v_dyadic : TopologyByExample.DyadicSpace Empty := (i_3 v_finite v_t2)
    exact v_dyadic
  have s2 : TopologyByExample.DyadicSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.DyadicSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_dyadic : TopologyByExample.DyadicSpace Unit)
    have v_dyadic : TopologyByExample.DyadicSpace Unit := (i_3 v_compact v_metrizable)
    exact v_dyadic
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dyadicSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ eberlein-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EberleinCompactSpace X := by
  have s1 : TopologyByExample.EberleinCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (Finite Empty) → (T2Space Empty) → TopologyByExample.EberleinCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact : TopologyByExample.EberleinCompactSpace Empty)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Empty := (i_3 v_finite v_t2)
    exact v_eberlein_compact
  have s2 : TopologyByExample.EberleinCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (CompactSpace Unit) → (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.EberleinCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact : TopologyByExample.EberleinCompactSpace Unit)
    have v_eberlein_compact : TopologyByExample.EberleinCompactSpace Unit := (i_3 v_compact v_metrizable)
    exact v_eberlein_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.eberleinCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ embeddable-in-euclidean-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EuclideanEmbeddable X := by
  have s1 : TopologyByExample.EuclideanEmbeddable Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.EuclideanEmbeddable Empty := by
      intro h1
      exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable Empty)
    have v_embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable Empty := (i_1 v_embeddable_in_real_line)
    exact v_embeddable_in_euclidean_space
  have s2 : TopologyByExample.EuclideanEmbeddable Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.EuclideanEmbeddable Unit := by
      intro h1
      exact (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable Unit)
    have v_embeddable_in_euclidean_space : TopologyByExample.EuclideanEmbeddable Unit := (i_1 v_embeddable_in_real_line)
    exact v_embeddable_in_euclidean_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.euclideanEmbeddable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ embeddable-in-real-line
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EmbeddableInRealLine X := by
  have s1 : TopologyByExample.EmbeddableInRealLine Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    exact v_embeddable_in_real_line
  have s2 : TopologyByExample.EmbeddableInRealLine Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    exact v_embeddable_in_real_line
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff h.some).2 s2
-- subsingleton-characterisation ⇒ embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X := by
  have s1 : TopologyByExample.ArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.ArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Empty)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Empty := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  have s2 : TopologyByExample.ArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.InjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.ArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Unit)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Unit := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s2
-- subsingleton-characterisation ⇒ embeds-in-w-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.EmbedsInWGroup X := by
  have s1 : TopologyByExample.EmbedsInWGroup Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologicalSpace.PseudoMetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Empty)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Empty) → TopologyByExample.EmbedsInWGroup Empty := by
      intro h1
      exact (TopologyByExample.PointGames.pseudometrizable_group : TopologyByExample.EmbedsInWGroup Empty)
    have v_embeds_in_w_group : TopologyByExample.EmbedsInWGroup Empty := (i_3 v_pseudometrizable)
    exact v_embeds_in_w_group
  have s2 : TopologyByExample.EmbedsInWGroup Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologicalSpace.PseudoMetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Unit)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Unit) → TopologyByExample.EmbedsInWGroup Unit := by
      intro h1
      exact (TopologyByExample.PointGames.pseudometrizable_group : TopologyByExample.EmbedsInWGroup Unit)
    have v_embeds_in_w_group : TopologyByExample.EmbedsInWGroup Unit := (i_3 v_pseudometrizable)
    exact v_embeds_in_w_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 s1
  · exact (TopologyByExample.EmbedsInWGroup.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ extremally-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ExtremallyDisconnected X := by
  have s1 : ExtremallyDisconnected Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ExtremallyDisconnected Empty := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Empty)
    have v_extremally_disconnected : ExtremallyDisconnected Empty := (i_2 v_discrete)
    exact v_extremally_disconnected
  have s2 : ExtremallyDisconnected Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ExtremallyDisconnected Unit := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Unit)
    have v_extremally_disconnected : ExtremallyDisconnected Unit := (i_2 v_discrete)
    exact v_extremally_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).2 s2
-- subsingleton-characterisation ⇒ f-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FSpace X := by
  have s1 : TopologyByExample.FSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.FSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Empty)
    have v_f_space : TopologyByExample.FSpace Empty := (i_2 v_finite)
    exact v_f_space
  have s2 : TopologyByExample.FSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.FSpace Unit := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Unit)
    have v_f_space : TopologyByExample.FSpace Unit := (i_2 v_finite)
    exact v_f_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite-cantor-bendixson-rank
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X := by
  have s1 : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FiniteCantorBendixsonRankSpace Empty := by
      intro h1
      exact (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace Empty)
    have v_finite_cantor_bendixson_rank : TopologyByExample.FiniteCantorBendixsonRankSpace Empty := (i_2 v_discrete)
    exact v_finite_cantor_bendixson_rank
  have s2 : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FiniteCantorBendixsonRankSpace Unit := by
      intro h1
      exact (TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology : TopologyByExample.FiniteCantorBendixsonRankSpace Unit)
    have v_finite_cantor_bendixson_rank : TopologyByExample.FiniteCantorBendixsonRankSpace Unit := (i_2 v_discrete)
    exact v_finite_cantor_bendixson_rank
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteDimensionalSpace X := by
  have s1 : TopologyByExample.FiniteDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.DimAtMostOneSpace Empty) → TopologyByExample.FiniteDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Empty)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Empty := (i_2 v_dim_at_most_one)
    exact v_finite_dimensional
  have s2 : TopologyByExample.FiniteDimensionalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.DimAtMostOneSpace Unit) → TopologyByExample.FiniteDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Unit)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Unit := (i_2 v_dim_at_most_one)
    exact v_finite_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite-fundamental-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteFundamentalGroupSpace X := by
  have s1 : TopologyByExample.FiniteFundamentalGroupSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.FiniteFundamentalGroupSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace Empty)
    have v_finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace Empty := (i_1 v_subsingleton)
    exact v_finite_fundamental_group
  have s2 : TopologyByExample.FiniteFundamentalGroupSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FiniteFundamentalGroupSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace Unit)
    have v_finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace Unit := (i_1 v_subsingleton)
    exact v_finite_fundamental_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X := by
  have s1 : TopologyByExample.FiniteHomeomorphismGroup Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → TopologyByExample.FiniteHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup Empty)
    have v_finite_homeomorphism_group : TopologyByExample.FiniteHomeomorphismGroup Empty := (i_1 v_rigid)
    exact v_finite_homeomorphism_group
  have s2 : TopologyByExample.FiniteHomeomorphismGroup Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.RigidSpace Unit) → TopologyByExample.FiniteHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup : TopologyByExample.FiniteHomeomorphismGroup Unit)
    have v_finite_homeomorphism_group : TopologyByExample.FiniteHomeomorphismGroup Unit := (i_1 v_rigid)
    exact v_finite_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X := by
  have s1 : Finite Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    exact v_finite
  have s2 : Finite Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    exact v_finite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finite_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finite_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finitely-generated-fundamental-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X := by
  have s1 : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.FiniteFundamentalGroupSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace Empty)
    have v_finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.FiniteFundamentalGroupSpace Empty) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Empty)
    have v_finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Empty := (i_2 v_finite_fundamental_group)
    exact v_finitely_generated_fundamental_group
  have s2 : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FiniteFundamentalGroupSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup : TopologyByExample.FiniteFundamentalGroupSpace Unit)
    have v_finite_fundamental_group : TopologyByExample.FiniteFundamentalGroupSpace Unit := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.FiniteFundamentalGroupSpace Unit) → TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Unit)
    have v_finitely_generated_fundamental_group : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Unit := (i_2 v_finite_fundamental_group)
    exact v_finitely_generated_fundamental_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finitely-generated-homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X := by
  have s1 : TopologyByExample.FinitelyGeneratedHomologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.FinitelyGeneratedHomologySpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace Empty)
    have v_finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Empty := (i_1 v_subsingleton)
    exact v_finitely_generated_homology
  have s2 : TopologyByExample.FinitelyGeneratedHomologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FinitelyGeneratedHomologySpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology : TopologyByExample.FinitelyGeneratedHomologySpace Unit)
    have v_finitely_generated_homology : TopologyByExample.FinitelyGeneratedHomologySpace Unit := (i_1 v_subsingleton)
    exact v_finitely_generated_homology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finitely-many-open-sets
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite (TopologicalSpace.Opens X) := by
  have s1 : Finite (TopologicalSpace.Opens Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Finite (TopologicalSpace.Opens Empty) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Empty))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Empty) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  have s2 : Finite (TopologicalSpace.Opens Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Finite (TopologicalSpace.Opens Unit) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Unit))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Unit) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s1
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ finitely-many-orbits
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X := by
  have s1 : TopologyByExample.FinitelyManyOrbitsSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have i_1 : (TopologyByExample.HomogeneousSpace Empty) → TopologyByExample.FinitelyManyOrbitsSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits : TopologyByExample.FinitelyManyOrbitsSpace Empty)
    have v_finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Empty := (i_1 v_homogeneous)
    exact v_finitely_many_orbits
  have s2 : TopologyByExample.FinitelyManyOrbitsSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.FinitelyManyOrbitsSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace : TopologyByExample.FinitelyManyOrbitsSpace Unit)
    have v_finitely_many_orbits : TopologyByExample.FinitelyManyOrbitsSpace Unit := (i_1 v_subsingleton)
    exact v_finitely_many_orbits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ first-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    FirstCountableTopology X := by
  have s1 : FirstCountableTopology Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    exact v_first_countable
  have s2 : FirstCountableTopology Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    exact v_first_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ frechet-urysohn
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    FrechetUrysohnSpace X := by
  have s1 : FrechetUrysohnSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → FrechetUrysohnSpace Empty := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Empty)
    have v_frechet_urysohn : FrechetUrysohnSpace Empty := (i_3 v_first_countable)
    exact v_frechet_urysohn
  have s2 : FrechetUrysohnSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → FrechetUrysohnSpace Unit := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Unit)
    have v_frechet_urysohn : FrechetUrysohnSpace Unit := (i_3 v_first_countable)
    exact v_frechet_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ fully-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X := by
  have s1 : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FullyT4Space Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Empty)
    have v_fully_t4 : TopologyByExample.FullyT4Space Empty := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.FullyT4Space Empty) → (T1Space Empty) → TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty)
    have v_fully_normal : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := (i_5 v_fully_t4 v_t1)
    exact v_fully_normal
  have s2 : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FullyT4Space Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Unit)
    have v_fully_t4 : TopologyByExample.FullyT4Space Unit := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.FullyT4Space Unit) → (T1Space Unit) → TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit)
    have v_fully_normal : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := (i_5 v_fully_t4 v_t1)
    exact v_fully_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ fully-t4
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FullyT4Space X := by
  have s1 : TopologyByExample.FullyT4Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FullyT4Space Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Empty)
    have v_fully_t4 : TopologyByExample.FullyT4Space Empty := (i_2 v_discrete)
    exact v_fully_t4
  have s2 : TopologyByExample.FullyT4Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FullyT4Space Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Unit)
    have v_fully_t4 : TopologyByExample.FullyT4Space Unit := (i_2 v_discrete)
    exact v_fully_t4
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ functionally-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  have s1 : TopologyByExample.FunctionallyHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.SubmetrizableSpace Empty) → TopologyByExample.FunctionallyHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace Empty)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Empty := (i_2 v_submetrizable)
    exact v_functionally_hausdorff
  have s2 : TopologyByExample.FunctionallyHausdorffSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (CompletelyRegularSpace Unit) → (T0Space Unit) → TopologyByExample.FunctionallyHausdorffSpace Unit := by
      intro h1 h2
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Unit)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Unit := (i_3 v_completely_regular v_t0)
    exact v_functionally_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ gdelta-diagonal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IsGδ (Set.diagonal X) := by
  have s1 : IsGδ (Set.diagonal Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.SubmetrizableSpace Empty) → IsGδ (Set.diagonal Empty) := by
      intro h1
      exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal Empty))
    have v_gdelta_diagonal : IsGδ (Set.diagonal Empty) := (i_2 v_submetrizable)
    exact v_gdelta_diagonal
  have s2 : IsGδ (Set.diagonal Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.SubmetrizableSpace Unit) → IsGδ (Set.diagonal Unit) := by
      intro h1
      exact (TopologyByExample.gdeltaDiagonal_of_submetrizable : IsGδ (Set.diagonal Unit))
    have v_gdelta_diagonal : IsGδ (Set.diagonal Unit) := (i_2 v_submetrizable)
    exact v_gdelta_diagonal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.gdeltaDiagonal_iff h.some).2 s2
-- subsingleton-characterisation ⇒ gdelta-points
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ x : X, IsGδ ({x} : Set X) := by
  have s1 : ∀ x : Empty, IsGδ ({x} : Set Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Empty) → (T1Space Empty) → ∀ x : Empty, IsGδ ({x} : Set Empty) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Empty, IsGδ ({x} : Set Empty))
    have v_gdelta_points : ∀ x : Empty, IsGδ ({x} : Set Empty) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  have s2 : ∀ x : Unit, IsGδ ({x} : Set Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Unit) → (T1Space Unit) → ∀ x : Unit, IsGδ ({x} : Set Unit) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Unit, IsGδ ({x} : Set Unit))
    have v_gdelta_points : ∀ x : Unit, IsGδ ({x} : Set Unit) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s2
-- subsingleton-characterisation ⇒ gdelta-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.GDeltaSpace X := by
  have s1 : TopologyByExample.GDeltaSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.GDeltaSpace Empty := by
      intro h1
      exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace Empty)
    have v_gdelta_space : TopologyByExample.GDeltaSpace Empty := (i_2 v_perfectly_normal)
    exact v_gdelta_space
  have s2 : TopologyByExample.GDeltaSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.GDeltaSpace Unit := by
      intro h1
      exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace Unit)
    have v_gdelta_space : TopologyByExample.GDeltaSpace Unit := (i_2 v_perfectly_normal)
    exact v_gdelta_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 s1
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ go-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.GeneralizedOrderedSpace X := by
  have s1 : TopologyByExample.GeneralizedOrderedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace Empty := by
      intro h1
      exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace Empty)
    have v_go_space : TopologyByExample.GeneralizedOrderedSpace Empty := (i_3 v_linearly_orderable)
    exact v_go_space
  have s2 : TopologyByExample.GeneralizedOrderedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace Unit := by
      intro h1
      exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace Unit)
    have v_go_space : TopologyByExample.GeneralizedOrderedSpace Unit := (i_3 v_linearly_orderable)
    exact v_go_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 s2
-- subsingleton-characterisation ⇒ has-cofinite-topology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HasCofiniteTopology X := by
  have s1 : TopologyByExample.HasCofiniteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Empty) → (Finite Empty) → TopologyByExample.HasCofiniteTopology Empty := by
      intro h1 h2
      exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology Empty)
    have v_has_cofinite_topology : TopologyByExample.HasCofiniteTopology Empty := (i_3 v_discrete v_finite)
    exact v_has_cofinite_topology
  have s2 : TopologyByExample.HasCofiniteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Unit) → (Finite Unit) → TopologyByExample.HasCofiniteTopology Unit := by
      intro h1 h2
      exact (TopologyByExample.HasCofiniteTopology.of_finite_discrete : TopologyByExample.HasCofiniteTopology Unit)
    have v_has_cofinite_topology : TopologyByExample.HasCofiniteTopology Unit := (i_3 v_discrete v_finite)
    exact v_has_cofinite_topology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.HasCofiniteTopology.invariant h.some).2 s1
  · exact (TopologyByExample.HasCofiniteTopology.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ has-countable-dispersion-set
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HasCountableDispersionSet X := by
  have s1 : TopologyByExample.HasCountableDispersionSet Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.HasCountableDispersionSet Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Empty)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Empty := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  have s2 : TopologyByExample.HasCountableDispersionSet Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.HasCountableDispersionSet Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Unit)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Unit := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~has-cut-point
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.HasCutPoint X) := by
  have s1 : ¬(TopologyByExample.HasCutPoint Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → (TopologyByExample.HasCutPoint Empty) → TopologyByExample.HasDispersionPoint Empty := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint : TopologyByExample.HasDispersionPoint Empty)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Empty) := fun hj ↦ v_has_dispersion_point (i_2 v_biconnected hj)
    exact v_has_cut_point
  have s2 : ¬(TopologyByExample.HasCutPoint Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (TopologyByExample.HasCutPoint Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_hasCutPoint : 3 ≤ Cardinal.mk Unit)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_has_cut_point
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ ~has-nontrivial-convergent-sequence
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) := by
  have s1 : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty))
    have v_has_nontrivial_convergent_sequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Empty) := (i_2 v_finite)
    exact v_has_nontrivial_convergent_sequence
  have s2 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit))
    have v_has_nontrivial_convergent_sequence : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) := (i_2 v_finite)
    exact v_has_nontrivial_convergent_sequence
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ hemicompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.Hemicompact X := by
  have s1 : TopologyByExample.CompactTests.Hemicompact Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    have i_3 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_3 v_subsingleton)
    have i_4 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_4 v_finite)
    have i_5 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_5 v_compact)
    have i_6 : (WeaklyLocallyCompactSpace Empty) → (SigmaCompactSpace Empty) → TopologyByExample.CompactTests.Hemicompact Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Empty)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Empty := (i_6 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  have s2 : TopologyByExample.CompactTests.Hemicompact Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_3 v_compact)
    have i_4 : (WeaklyLocallyCompactSpace Unit) → (SigmaCompactSpace Unit) → TopologyByExample.CompactTests.Hemicompact Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Unit)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Unit := (i_4 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  have s2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyConnectedSpace X := by
  have s1 : TopologyByExample.HereditarilyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_3 v_cw_complex)
    have i_4 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Empty) → (CompletelyNormalSpace Empty) → TopologyByExample.HereditarilyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Empty)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Empty := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  have s2 : TopologyByExample.HereditarilyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_3 v_cw_complex)
    have i_4 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Unit) → (CompletelyNormalSpace Unit) → TopologyByExample.HereditarilyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Unit)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Unit := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    HereditarilyLindelofSpace X := by
  have s1 : HereditarilyLindelofSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_2 v_second_countable)
    exact v_hereditarily_lindelof
  have s2 : HereditarilyLindelofSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_2 v_second_countable)
    exact v_hereditarily_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyParacompactSpace X := by
  have s1 : TopologyByExample.HereditarilyParacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.HereditarilyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace Empty)
    have v_hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace Empty := (i_2 v_metrizable)
    exact v_hereditarily_paracompact
  have s2 : TopologyByExample.HereditarilyParacompactSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.HereditarilyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact : TopologyByExample.HereditarilyParacompactSpace Unit)
    have v_hereditarily_paracompact : TopologyByExample.HereditarilyParacompactSpace Unit := (i_2 v_metrizable)
    exact v_hereditarily_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-realcompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  have s1 : TopologyByExample.HereditarilyRealcompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_3 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_3 v_zero_dimensional)
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_4 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_5 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_5 v_rigid)
    have i_6 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := (i_6 v_second_countable v_t0)
    have i_7 : (TopologyByExample.SubmetrizableSpace Empty) → (CompletelyRegularSpace Empty) → (Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace Empty)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Empty := (i_7 v_submetrizable v_completely_regular v_cardinality_at_most_2_to_c)
    exact v_hereditarily_realcompact
  have s2 : TopologyByExample.HereditarilyRealcompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_1 v_cw_complex)
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_2 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_2 v_admits_topological_group_structure)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_4 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_4 v_fixed_point_property)
    have i_5 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := (i_5 v_second_countable v_t0)
    have i_6 : (TopologyByExample.SubmetrizableSpace Unit) → (CompletelyRegularSpace Unit) → (Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum) → TopologyByExample.HereditarilyRealcompactSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3 : TopologyByExample.HereditarilyRealcompactSpace Unit)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Unit := (i_6 v_submetrizable v_completely_regular v_cardinality_at_most_2_to_c)
    exact v_hereditarily_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-separable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilySeparableSpace X := by
  have s1 : TopologyByExample.HereditarilySeparableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.HereditarilySeparableSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Empty)
    have v_hereditarily_separable : TopologyByExample.HereditarilySeparableSpace Empty := (i_2 v_second_countable)
    exact v_hereditarily_separable
  have s2 : TopologyByExample.HereditarilySeparableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.HereditarilySeparableSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Unit)
    have v_hereditarily_separable : TopologyByExample.HereditarilySeparableSpace Unit := (i_2 v_second_countable)
    exact v_hereditarily_separable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HomogeneousSpace X := by
  have s1 : TopologyByExample.HomogeneousSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    exact v_homogeneous
  have s2 : TopologyByExample.HomogeneousSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → TopologyByExample.BihomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit)
    have v_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (TopologyByExample.BihomogeneousSpace Unit) → TopologyByExample.HomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace Unit)
    have v_homogeneous : TopologyByExample.HomogeneousSpace Unit := (i_2 v_bihomogeneous)
    exact v_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hyperconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PreirreducibleSpace X := by
  have s1 : PreirreducibleSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    exact v_hyperconnected
  have s2 : PreirreducibleSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    exact v_hyperconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ indiscrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X := by
  have s1 : IndiscreteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    exact v_indiscrete
  have s2 : IndiscreteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    exact v_indiscrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k-omega-1-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOmega false X := by
  have s1 : TopologyByExample.CompactTests.KOmega false Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.CompactTests.KOmega false Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Empty)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Empty := (i_3 v_compact)
    exact v_k_omega_1_space
  have s2 : TopologyByExample.CompactTests.KOmega false Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    exact v_k_omega_1_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k-omega-3-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOmega true X := by
  have s1 : TopologyByExample.CompactTests.KOmega true Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.CompactTests.KOmega false Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Empty)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Empty := (i_3 v_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_cw_complex)
    have i_5 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_5 v_t2)
    have i_6 : (TopologyByExample.CompactTests.KOmega false Empty) → (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KOmega true Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true Empty)
    have v_k_omega_3_space : TopologyByExample.CompactTests.KOmega true Empty := (i_6 v_k_omega_1_space v_k1_hausdorff)
    exact v_k_omega_3_space
  have s2 : TopologyByExample.CompactTests.KOmega true Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.CompactTests.KOmega false Unit) → (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KOmega true Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true Unit)
    have v_k_omega_3_space : TopologyByExample.CompactTests.KOmega true Unit := (i_5 v_k_omega_1_space v_k1_hausdorff)
    exact v_k_omega_3_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k1-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOneHausdorff X := by
  have s1 : TopologyByExample.CompactTests.KOneHausdorff Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_2 v_t2)
    exact v_k1_hausdorff
  have s2 : TopologyByExample.CompactTests.KOneHausdorff Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_2 v_t2)
    exact v_k1_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.k1h_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k1-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactlyCoherentSpace X := by
  have s1 : CompactlyCoherentSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    have i_3 : (CompactlyGeneratedSpace Empty) → CompactlyCoherentSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace Empty)
    have v_k1_space : CompactlyCoherentSpace Empty := (i_3 v_k2_space)
    exact v_k1_space
  have s2 : CompactlyCoherentSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    have i_3 : (TopologyByExample.CompactTests.KOmega false Unit) → CompactlyCoherentSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace Unit)
    have v_k1_space : CompactlyCoherentSpace Unit := (i_3 v_k_omega_1_space)
    exact v_k1_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k2-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  have s1 : TopologyByExample.CompactTests.KTwoHausdorff Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KTwoHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Empty)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Empty := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  have s2 : TopologyByExample.CompactTests.KTwoHausdorff Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KTwoHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Unit)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Unit := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k2-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactlyGeneratedSpace X := by
  have s1 : CompactlyGeneratedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    exact v_k2_space
  have s2 : CompactlyGeneratedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → CompactlyGeneratedSpace Unit := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Unit)
    have v_k2_space : CompactlyGeneratedSpace Unit := (i_2 v_sequential)
    exact v_k2_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 s2
-- subsingleton-characterisation ⇒ k3-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KThree X := by
  have s1 : TopologyByExample.CompactTests.KThree Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    have i_3 : (CompactlyGeneratedSpace Empty) → CompactlyCoherentSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace Empty)
    have v_k1_space : CompactlyCoherentSpace Empty := (i_3 v_k2_space)
    have i_4 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_cw_complex)
    have i_5 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_5 v_t2)
    have i_6 : (CompactlyCoherentSpace Empty) → (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KThree Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.one_three : TopologyByExample.CompactTests.KThree Empty)
    have v_k3_space : TopologyByExample.CompactTests.KThree Empty := (i_6 v_k1_space v_k1_hausdorff)
    exact v_k3_space
  have s2 : TopologyByExample.CompactTests.KThree Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.CompactTests.KOmega false Unit) → (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KOmega true Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true Unit)
    have v_k_omega_3_space : TopologyByExample.CompactTests.KOmega true Unit := (i_5 v_k_omega_1_space v_k1_hausdorff)
    have i_6 : (TopologyByExample.CompactTests.KOmega true Unit) → TopologyByExample.CompactTests.KThree Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.omega_three h1 : TopologyByExample.CompactTests.KThree Unit)
    have v_k3_space : TopologyByExample.CompactTests.KThree Unit := (i_6 v_k_omega_3_space)
    exact v_k3_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.three_iff h.some).2 s2
-- subsingleton-characterisation ⇒ kc-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.KCSpace X := by
  have s1 : TopologyByExample.KCSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_2 v_t2)
    exact v_kc_space
  have s2 : TopologyByExample.KCSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_2 v_t2)
    exact v_kc_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.kcSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ kc-square
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.KCSquare X := by
  have s1 : TopologyByExample.KCSquare Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.KCSquare Empty := by
      intro h1
      exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare Empty)
    have v_kc_square : TopologyByExample.KCSquare Empty := (i_2 v_t2)
    exact v_kc_square
  have s2 : TopologyByExample.KCSquare Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.KCSquare Unit := by
      intro h1
      exact (TopologyByExample.kcSquare_of_t2Space : TopologyByExample.KCSquare Unit)
    have v_kc_square : TopologyByExample.KCSquare Unit := (i_2 v_t2)
    exact v_kc_square
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.kcSquare_iff h.some).2 s2
-- subsingleton-characterisation ⇒ limit-point-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Empty) → ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_ultraconnectedSpace : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_ultraconnected)
    exact v_limit_point_compact
  have s2 : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CountablyCompactSpace Unit) → ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_countably_compact)
    exact v_limit_point_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s2
-- subsingleton-characterisation ⇒ lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LindelofSpace X := by
  have s1 : LindelofSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    exact v_lindelof
  have s2 : LindelofSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    exact v_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ linearly-orderable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have s1 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    exact v_linearly_orderable
  have s2 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    exact v_linearly_orderable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.linearlyOrderable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X := by
  have s1 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := (i_2 v_discrete)
    exact v_locally_arc_connected
  have s2 : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := (i_2 v_discrete)
    exact v_locally_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyCompactSpace X := by
  have s1 : LocallyCompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_2 : (LocallyConnectedSpace Empty) → (TopologyByExample.EmbeddableInRealLine Empty) → LocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact : LocallyCompactSpace Empty)
    have v_locally_compact : LocallyCompactSpace Empty := (i_2 v_locally_connected v_embeddable_in_real_line)
    exact v_locally_compact
  have s2 : LocallyCompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → (CompactSpace Unit) → LocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace Unit)
    have v_locally_compact : LocallyCompactSpace Unit := (i_2 v_cw_complex v_compact)
    exact v_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyConnectedSpace X := by
  have s1 : LocallyConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_connected
  have s2 : LocallyConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Unit)
    have v_locally_connected : LocallyConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyCountableSpace X := by
  have s1 : TopologyByExample.LocallyCountableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.LocallyCountableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace Empty)
    have v_locally_countable : TopologyByExample.LocallyCountableSpace Empty := (i_3 v_countable)
    exact v_locally_countable
  have s2 : TopologyByExample.LocallyCountableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.LocallyCountableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace Unit)
    have v_locally_countable : TopologyByExample.LocallyCountableSpace Unit := (i_3 v_countable)
    exact v_locally_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyCountableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-embedded-arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyArcConnectedSpace X := by
  have s1 : TopologyByExample.LocallyArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.LocallyArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Empty)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Empty := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  have s2 : TopologyByExample.LocallyArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.LocallyArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Unit)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Unit := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-finite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyFiniteSpace X := by
  have s1 : TopologyByExample.LocallyFiniteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    exact v_locally_finite
  have s2 : TopologyByExample.LocallyFiniteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    exact v_locally_finite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyFiniteSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyHausdorffSpace X := by
  have s1 : TopologyByExample.LocallyHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.LocallyHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace Empty)
    have v_locally_hausdorff : TopologyByExample.LocallyHausdorffSpace Empty := (i_2 v_t2)
    exact v_locally_hausdorff
  have s2 : TopologyByExample.LocallyHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.LocallyHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace Unit)
    have v_locally_hausdorff : TopologyByExample.LocallyHausdorffSpace Unit := (i_2 v_t2)
    exact v_locally_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyHausdorffSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-metrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyMetrizableSpace X := by
  have s1 : TopologyByExample.LocallyMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.LocallyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Empty)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Empty := (i_2 v_metrizable)
    exact v_locally_metrizable
  have s2 : TopologyByExample.LocallyMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.LocallyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Unit)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Unit := (i_2 v_metrizable)
    exact v_locally_metrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyMetrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-orderable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyOrderableSpace X := by
  have s1 : TopologyByExample.LocallyOrderableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace Empty)
    have v_locally_orderable : TopologyByExample.LocallyOrderableSpace Empty := (i_3 v_linearly_orderable)
    exact v_locally_orderable
  have s2 : TopologyByExample.LocallyOrderableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace Unit)
    have v_locally_orderable : TopologyByExample.LocallyOrderableSpace Unit := (i_3 v_linearly_orderable)
    exact v_locally_orderable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-path-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyPathConnectedSpace X := by
  have s1 : LocallyPathConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_path_connected
  have s2 : LocallyPathConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyPathConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Unit)
    have v_locally_path_connected : LocallyPathConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-pseudometrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  have s1 : TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.LocallyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Empty)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Empty) → TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  have s2 : TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.LocallyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Unit)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Unit) → TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-relatively-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyRelativelyCompactSpace X := by
  have s1 : TopologyByExample.LocallyRelativelyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.LocallyRelativelyCompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace Empty)
    have v_locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace Empty := (i_3 v_compact)
    exact v_locally_relatively_compact
  have s2 : TopologyByExample.LocallyRelativelyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.LocallyRelativelyCompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace Unit)
    have v_locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace Unit := (i_2 v_compact)
    exact v_locally_relatively_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ markov-menger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .fin .current Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .fin .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Empty)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Empty := (i_4 v_markov_rothberger)
    exact v_markov_menger
  have s2 : TopologyByExample.CoverGames.Wins .point .fin .current Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .fin .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Unit)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Unit := (i_4 v_markov_rothberger)
    exact v_markov_menger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ markov-rothberger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .current X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .current Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    exact v_markov_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .current Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    exact v_markov_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ menger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .fin .sequence Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Empty) → TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := (i_5 v_strategically_rothberger)
    have i_6 : (TopologyByExample.CoverGames.Wins .point .one .sequence Empty) → TopologyByExample.CoverGames.Wins .point .fin .sequence Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence Empty)
    have v_menger : TopologyByExample.CoverGames.Wins .point .fin .sequence Empty := (i_6 v_rothberger)
    exact v_menger
  have s2 : TopologyByExample.CoverGames.Wins .point .fin .sequence Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Unit) → TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := (i_5 v_strategically_rothberger)
    have i_6 : (TopologyByExample.CoverGames.Wins .point .one .sequence Unit) → TopologyByExample.CoverGames.Wins .point .fin .sequence Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence Unit)
    have v_menger : TopologyByExample.CoverGames.Wins .point .fin .sequence Unit := (i_6 v_rothberger)
    exact v_menger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ meta-lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.MetaLindelofSpace X := by
  have s1 : TopologyByExample.MetaLindelofSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Empty) → TopologyByExample.MetaLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace Empty)
    have v_meta_lindelof : TopologyByExample.MetaLindelofSpace Empty := (i_3 v_metacompact)
    exact v_meta_lindelof
  have s2 : TopologyByExample.MetaLindelofSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Unit) → TopologyByExample.MetaLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace Unit)
    have v_meta_lindelof : TopologyByExample.MetaLindelofSpace Unit := (i_3 v_metacompact)
    exact v_meta_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 s2
-- subsingleton-characterisation ⇒ metacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.MetacompactSpace X := by
  have s1 : TopologyByExample.MetacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_2 v_paracompact)
    exact v_metacompact
  have s2 : TopologyByExample.MetacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_2 v_paracompact)
    exact v_metacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ metrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.MetrizableSpace X := by
  have s1 : TopologicalSpace.MetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    exact v_metrizable
  have s2 : TopologicalSpace.MetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    exact v_metrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ monotonically-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.MonotonicallyNormalSpace X := by
  have s1 : TopologyByExample.MonotonicallyNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    exact v_monotonically_normal
  have s2 : TopologyByExample.MonotonicallyNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    exact v_monotonically_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.monotoneNormal_iff h.some).2 s2
-- subsingleton-characterisation ⇒ moore-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Develop.Moore X := by
  have s1 : TopologyByExample.Develop.Moore Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have i_5 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_5 v_metrizable)
    have i_6 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.Develop.Developable Empty) → TopologyByExample.Develop.Moore Empty := by
      intro h1 h2
      exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore Empty)
    have v_moore_space : TopologyByExample.Develop.Moore Empty := (i_6 v_regular_hausdorff v_developable)
    exact v_moore_space
  have s2 : TopologyByExample.Develop.Moore Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_5 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_5 v_embeddable_in_real_line)
    have i_6 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_6 v_metrizable)
    have i_7 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.Develop.Developable Unit) → TopologyByExample.Develop.Moore Unit := by
      intro h1 h2
      exact (TopologyByExample.Develop.moore h1 : TopologyByExample.Develop.Moore Unit)
    have v_moore_space : TopologyByExample.Develop.Moore Unit := (i_7 v_regular_hausdorff v_developable)
    exact v_moore_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Develop.moore_iff h.some).2 s1
  · exact (TopologyByExample.Develop.moore_iff h.some).2 s2
-- subsingleton-characterisation ⇒ noetherian
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.NoetherianSpace X := by
  have s1 : TopologicalSpace.NoetherianSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologicalSpace.NoetherianSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.NoetherianSpace Empty)
    have v_noetherian : TopologicalSpace.NoetherianSpace Empty := (i_2 v_finite)
    exact v_noetherian
  have s2 : TopologicalSpace.NoetherianSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologicalSpace.NoetherianSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.NoetherianSpace Unit)
    have v_noetherian : TopologicalSpace.NoetherianSpace Unit := (i_2 v_finite)
    exact v_noetherian
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.noetherianSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.noetherianSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~nondegenerate
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Nontrivial X) := by
  have s1 : ¬(Nontrivial Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Nontrivial Empty) → ¬(Subsingleton Empty) := by
      intro h1
      exact (not_subsingleton_iff_nontrivial.2 inferInstance : ¬(Subsingleton Empty))
    have v_nondegenerate : ¬(Nontrivial Empty) := fun hj ↦ (i_1 hj) v_subsingleton
    exact v_nondegenerate
  have s2 : ¬(Nontrivial Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Nontrivial Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (not_subsingleton_iff_nontrivial.2 inferInstance : ¬(Subsingleton Unit))
    have v_nondegenerate : ¬(Nontrivial Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    exact v_nondegenerate
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.nontrivial_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.nontrivial_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ normal-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    NormalSpace X ∧ T2Space X := by
  have s1 : NormalSpace Empty ∧ T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have i_4 : (NormalSpace Empty) → (T2Space Empty) → NormalSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace Empty ∧ T2Space Empty)
    have v_normal_hausdorff : NormalSpace Empty ∧ T2Space Empty := (i_4 v_normal v_t2)
    exact v_normal_hausdorff
  have s2 : NormalSpace Unit ∧ T2Space Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (NormalSpace Unit) → (T2Space Unit) → NormalSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.NormalHausdorff.intro : NormalSpace Unit ∧ T2Space Unit)
    have v_normal_hausdorff : NormalSpace Unit ∧ T2Space Unit := (i_4 v_normal v_t2)
    exact v_normal_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.NormalHausdorff.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    NormalSpace X := by
  have s1 : NormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    exact v_normal
  have s2 : NormalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    exact v_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ omega-bounded
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) := by
  have s1 : ∀ s : Set Empty, s.Countable → IsCompact (closure s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → ∀ s : Set Empty, s.Countable → IsCompact (closure s) := by
      intro h1
      exact (fun _ _ ↦ isClosed_closure.isCompact : ∀ s : Set Empty, s.Countable → IsCompact (closure s))
    have v_omega_bounded : ∀ s : Set Empty, s.Countable → IsCompact (closure s) := (i_3 v_compact)
    exact v_omega_bounded
  have s2 : ∀ s : Set Unit, s.Countable → IsCompact (closure s) := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → ∀ s : Set Unit, s.Countable → IsCompact (closure s) := by
      intro h1
      exact (fun _ _ ↦ isClosed_closure.isCompact : ∀ s : Set Unit, s.Countable → IsCompact (closure s))
    have v_omega_bounded : ∀ s : Set Unit, s.Countable → IsCompact (closure s) := (i_2 v_compact)
    exact v_omega_bounded
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.omegaBounded_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.omegaBounded_iff h.some).2 s2
-- subsingleton-characterisation ⇒ open-components
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) := by
  have s1 : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have i_2 : (LocallyConnectedSpace Empty) → TopologyByExample.LocalHomotopy.OpenComponents (Empty) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.components_of_local : TopologyByExample.LocalHomotopy.OpenComponents (Empty))
    have v_open_components : TopologyByExample.LocalHomotopy.OpenComponents (Empty) := (i_2 v_locally_connected)
    exact v_open_components
  have s2 : TopologyByExample.LocalHomotopy.OpenComponents (Unit) := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_1 v_fixed_point_property)
    have i_2 : (PreconnectedSpace Unit) → TopologyByExample.LocalHomotopy.OpenComponents (Unit) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.components_of_connected : TopologyByExample.LocalHomotopy.OpenComponents (Unit))
    have v_open_components : TopologyByExample.LocalHomotopy.OpenComponents (Unit) := (i_2 v_connected)
    exact v_open_components
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).2 s1
  · exact (TopologyByExample.LocalHomotopy.OpenComponents.congr h.some).2 s2
-- subsingleton-characterisation ⇒ open-orbits
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X := by
  have s1 : TopologyByExample.OpenOrbitsSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have i_1 : (TopologyByExample.HomogeneousSpace Empty) → TopologyByExample.OpenOrbitsSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.homogeneous_openOrbits : TopologyByExample.OpenOrbitsSpace Empty)
    have v_open_orbits : TopologyByExample.OpenOrbitsSpace Empty := (i_1 v_homogeneous)
    exact v_open_orbits
  have s2 : TopologyByExample.OpenOrbitsSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.OpenOrbitsSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace : TopologyByExample.OpenOrbitsSpace Unit)
    have v_open_orbits : TopologyByExample.OpenOrbitsSpace Unit := (i_1 v_subsingleton)
    exact v_open_orbits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.openOrbitsSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ open-path-components
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) := by
  have s1 : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_1 v_cw_complex)
    have i_2 : (LocallyPathConnectedSpace Empty) → TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.paths_of_local : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty))
    have v_open_path_components : TopologyByExample.LocalHomotopy.OpenPathComponents (Empty) := (i_2 v_locally_path_connected)
    exact v_open_path_components
  have s2 : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.paths_of_connected : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit))
    have v_open_path_components : TopologyByExample.LocalHomotopy.OpenPathComponents (Unit) := (i_2 v_path_connected)
    exact v_open_path_components
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).2 s1
  · exact (TopologyByExample.LocalHomotopy.OpenPathComponents.congr h.some).2 s2
-- subsingleton-characterisation ⇒ p-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PSpace X := by
  have s1 : TopologyByExample.PSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.PSpace Empty := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Empty)
    have v_p_space : TopologyByExample.PSpace Empty := (i_2 v_discrete)
    exact v_p_space
  have s2 : TopologyByExample.PSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.PSpace Unit := by
      intro h1
      exact (TopologyByExample.DiscreteTopology.pSpace : TopologyByExample.PSpace Unit)
    have v_p_space : TopologyByExample.PSpace Unit := (i_2 v_discrete)
    exact v_p_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ para-lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ParaLindelofSpace X := by
  have s1 : TopologyByExample.ParaLindelofSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.ParaLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.para_of_paracompact : TopologyByExample.ParaLindelofSpace Empty)
    have v_para_lindelof : TopologyByExample.ParaLindelofSpace Empty := (i_2 v_paracompact)
    exact v_para_lindelof
  have s2 : TopologyByExample.ParaLindelofSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.ParaLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.para_of_paracompact : TopologyByExample.ParaLindelofSpace Unit)
    have v_para_lindelof : TopologyByExample.ParaLindelofSpace Unit := (i_2 v_paracompact)
    exact v_para_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 s2
-- subsingleton-characterisation ⇒ paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ParacompactSpace X := by
  have s1 : ParacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    exact v_paracompact
  have s2 : ParacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    exact v_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ partition-topology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PartitionTopologySpace X := by
  have s1 : TopologyByExample.PartitionTopologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.PartitionTopologySpace Empty := by
      intro h1
      exact (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace Empty)
    have v_partition_topology : TopologyByExample.PartitionTopologySpace Empty := (i_2 v_discrete)
    exact v_partition_topology
  have s2 : TopologyByExample.PartitionTopologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.PartitionTopologySpace Unit := by
      intro h1
      exact (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace Unit)
    have v_partition_topology : TopologyByExample.PartitionTopologySpace Unit := (i_2 v_discrete)
    exact v_partition_topology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.partitionTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.partitionTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ path-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PathPreconnectedSpace X := by
  have s1 : TopologyByExample.PathPreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → TopologyByExample.PathPreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PathPreconnectedSpace Empty)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Empty := (i_2 v_arc_connected)
    exact v_path_connected
  have s2 : TopologyByExample.PathPreconnectedSpace Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_1 v_contractible)
    exact v_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ perfectly-normal-t1
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PerfectlyNormalSpace X ∧ T1Space X := by
  have s1 : PerfectlyNormalSpace Empty ∧ T1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Empty) → (T1Space Empty) → PerfectlyNormalSpace Empty ∧ T1Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace Empty ∧ T1Space Empty)
    have v_perfectly_normal_t1 : PerfectlyNormalSpace Empty ∧ T1Space Empty := (i_4 v_perfectly_normal v_t1)
    exact v_perfectly_normal_t1
  have s2 : PerfectlyNormalSpace Unit ∧ T1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Unit) → (T1Space Unit) → PerfectlyNormalSpace Unit ∧ T1Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace Unit ∧ T1Space Unit)
    have v_perfectly_normal_t1 : PerfectlyNormalSpace Unit ∧ T1Space Unit := (i_4 v_perfectly_normal v_t1)
    exact v_perfectly_normal_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ perfectly-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PerfectlyNormalSpace X := by
  have s1 : PerfectlyNormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    exact v_perfectly_normal
  have s2 : PerfectlyNormalSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    exact v_perfectly_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ polish
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X := by
  have s1 : TopologicalSpace.SeparableSpace Empty ∧ TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_3 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_4 v_discrete)
    have i_5 : (TopologicalSpace.SeparableSpace Empty) → (TopologicalSpace.IsCompletelyMetrizableSpace Empty) → TopologicalSpace.SeparableSpace Empty ∧ TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace Empty ∧ TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_polish : TopologicalSpace.SeparableSpace Empty ∧ TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_5 v_separable v_completely_metrizable)
    exact v_polish
  have s2 : TopologicalSpace.SeparableSpace Unit ∧ TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_4 v_discrete)
    have i_5 : (TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.IsCompletelyMetrizableSpace Unit) → TopologicalSpace.SeparableSpace Unit ∧ TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Polish.intro : TopologicalSpace.SeparableSpace Unit ∧ TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_polish : TopologicalSpace.SeparableSpace Unit ∧ TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_5 v_separable v_completely_metrizable)
    exact v_polish
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.Polish.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ proximal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ProximalSpace X := by
  have s1 : TopologyByExample.ProximalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologicalSpace.PseudoMetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Empty)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Empty) → TopologyByExample.ProximalSpace Empty := by
      intro h1
      exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace Empty)
    have v_proximal : TopologyByExample.ProximalSpace Empty := (i_3 v_pseudometrizable)
    exact v_proximal
  have s2 : TopologyByExample.ProximalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologicalSpace.PseudoMetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Unit)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologicalSpace.PseudoMetrizableSpace Unit) → TopologyByExample.ProximalSpace Unit := by
      intro h1
      exact (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace Unit)
    have v_proximal : TopologyByExample.ProximalSpace Unit := (i_3 v_pseudometrizable)
    exact v_proximal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 s1
  · exact (TopologyByExample.ProximalSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ pseudocompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PseudocompactSpace X := by
  have s1 : TopologyByExample.PseudocompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.PseudocompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Empty)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Empty := (i_4 v_strongly_connected)
    exact v_pseudocompact
  have s2 : TopologyByExample.PseudocompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CountablyCompactSpace Unit) → TopologyByExample.PseudocompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Unit)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Unit := (i_3 v_countably_compact)
    exact v_pseudocompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ pseudometrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.PseudoMetrizableSpace X := by
  have s1 : TopologicalSpace.PseudoMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologicalSpace.PseudoMetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Empty)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Empty := (i_2 v_metrizable)
    exact v_pseudometrizable
  have s2 : TopologicalSpace.PseudoMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologicalSpace.PseudoMetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.PseudoMetrizableSpace Unit)
    have v_pseudometrizable : TopologicalSpace.PseudoMetrizableSpace Unit := (i_2 v_metrizable)
    exact v_pseudometrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudoMetrizable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ pseudonormal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PseudonormalSpace X := by
  have s1 : TopologyByExample.PseudonormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have i_4 : (NormalSpace Empty) → TopologyByExample.PseudonormalSpace Empty := by
      intro h1
      exact (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace Empty)
    have v_pseudonormal : TopologyByExample.PseudonormalSpace Empty := (i_4 v_normal)
    exact v_pseudonormal
  have s2 : TopologyByExample.PseudonormalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (NormalSpace Unit) → TopologyByExample.PseudonormalSpace Unit := by
      intro h1
      exact (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace Unit)
    have v_pseudonormal : TopologyByExample.PseudonormalSpace Unit := (i_4 v_normal)
    exact v_pseudonormal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PseudonormalSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ pseudoradial
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.Pseudo X := by
  have s1 : TopologyByExample.RadialMore.Pseudo Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → TopologyByExample.RadialMore.Pseudo Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.pseudo_seq : TopologyByExample.RadialMore.Pseudo Empty)
    have v_pseudoradial : TopologyByExample.RadialMore.Pseudo Empty := (i_2 v_sequential)
    exact v_pseudoradial
  have s2 : TopologyByExample.RadialMore.Pseudo Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → TopologyByExample.RadialMore.Pseudo Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.pseudo_seq : TopologyByExample.RadialMore.Pseudo Unit)
    have v_pseudoradial : TopologyByExample.RadialMore.Pseudo Unit := (i_2 v_sequential)
    exact v_pseudoradial
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.pseudo_iff h.some).2 s2
-- subsingleton-characterisation ⇒ punctiform
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PunctiformSpace X := by
  have s1 : TopologyByExample.PunctiformSpace Empty := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    exact v_punctiform
  have s2 : TopologyByExample.PunctiformSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_1 v_embeddable_in_real_line hj) v_rigid
    exact v_punctiform
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ quasi-sober
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    QuasiSober X := by
  have s1 : QuasiSober Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Empty) → QuasiSober Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.quasiSober : QuasiSober Empty)
    have v_quasi_sober : QuasiSober Empty := (i_3 v_locally_finite)
    exact v_quasi_sober
  have s2 : QuasiSober Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Unit) → QuasiSober Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.quasiSober : QuasiSober Unit)
    have v_quasi_sober : QuasiSober Unit := (i_3 v_locally_finite)
    exact v_quasi_sober
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 s2
-- subsingleton-characterisation ⇒ r0
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    R0Space X := by
  have s1 : R0Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → R0Space Empty := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Empty)
    have v_r0 : R0Space Empty := (i_2 v_perfectly_normal)
    exact v_r0
  have s2 : R0Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → R0Space Unit := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Unit)
    have v_r0 : R0Space Unit := (i_2 v_perfectly_normal)
    exact v_r0
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ r1
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    R1Space X := by
  have s1 : R1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → R1Space Empty := by
      intro h1
      exact (inferInstance : R1Space Empty)
    have v_r1 : R1Space Empty := (i_2 v_t2)
    exact v_r1
  have s2 : R1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → R1Space Unit := by
      intro h1
      exact (inferInstance : R1Space Unit)
    have v_r1 : R1Space Unit := (i_2 v_t2)
    exact v_r1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.r1_iff h.some).2 s2
-- subsingleton-characterisation ⇒ radial
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialSpace X := by
  have s1 : TopologyByExample.RadialSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.RadialSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace Empty)
    have v_radial : TopologyByExample.RadialSpace Empty := (i_3 v_linearly_orderable)
    exact v_radial
  have s2 : TopologyByExample.RadialSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.RadialSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace Unit)
    have v_radial : TopologyByExample.RadialSpace Unit := (i_3 v_linearly_orderable)
    exact v_radial
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ realcompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RealcompactSpace X := by
  have s1 : TopologyByExample.RealcompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompactSpace Empty) → (T2Space Empty) → TopologyByExample.RealcompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Empty)
    have v_realcompact : TopologyByExample.RealcompactSpace Empty := (i_4 v_compact v_t2)
    exact v_realcompact
  have s2 : TopologyByExample.RealcompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → TopologyByExample.RealcompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Unit)
    have v_realcompact : TopologyByExample.RealcompactSpace Unit := (i_3 v_compact v_t2)
    exact v_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ regular-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    RegularSpace X ∧ T2Space X := by
  have s1 : RegularSpace Empty ∧ T2Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    exact v_regular_hausdorff
  have s2 : RegularSpace Unit ∧ T2Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    exact v_regular_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ regular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    RegularSpace X := by
  have s1 : RegularSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    exact v_regular
  have s2 : RegularSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    exact v_regular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ rigid
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X := by
  have s1 : TopologyByExample.RigidSpace Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    exact v_rigid
  have s2 : TopologyByExample.RigidSpace Unit := by
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    exact v_rigid
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.rigidSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.rigidSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ rothberger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .sequence X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Empty) → TopologyByExample.CoverGames.Wins .point .one .sequence Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Empty)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Empty := (i_5 v_strategically_rothberger)
    exact v_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Unit) → TopologyByExample.CoverGames.Wins .point .one .sequence Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence Unit)
    have v_rothberger : TopologyByExample.CoverGames.Wins .point .one .sequence Unit := (i_5 v_strategically_rothberger)
    exact v_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ scattered
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ScatteredSpace X := by
  have s1 : TopologyByExample.ScatteredSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_2 v_discrete)
    exact v_scattered
  have s2 : TopologyByExample.ScatteredSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_2 v_discrete)
    exact v_scattered
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ scott
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ScottTopologySpace X := by
  have s1 : TopologyByExample.ScottTopologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.ScottTopologySpace Empty := by
      intro h1
      exact (TopologyByExample.finite_scottTopologySpace : TopologyByExample.ScottTopologySpace Empty)
    have v_scott : TopologyByExample.ScottTopologySpace Empty := (i_2 v_finite)
    exact v_scott
  have s2 : TopologyByExample.ScottTopologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.ScottTopologySpace Unit := by
      intro h1
      exact (TopologyByExample.finite_scottTopologySpace : TopologyByExample.ScottTopologySpace Unit)
    have v_scott : TopologyByExample.ScottTopologySpace Unit := (i_2 v_finite)
    exact v_scott
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.scottTopologySpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ second-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SecondCountableTopology X := by
  have s1 : SecondCountableTopology Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  have s2 : SecondCountableTopology Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ semi-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SemiHausdorffSpace X := by
  have s1 : TopologyByExample.SemiHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.SemiHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace Empty)
    have v_semi_hausdorff : TopologyByExample.SemiHausdorffSpace Empty := (i_2 v_t2)
    exact v_semi_hausdorff
  have s2 : TopologyByExample.SemiHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.SemiHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.SemiHausdorffSpace.of_t2 : TopologyByExample.SemiHausdorffSpace Unit)
    have v_semi_hausdorff : TopologyByExample.SemiHausdorffSpace Unit := (i_2 v_t2)
    exact v_semi_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 s1
  · exact (TopologyByExample.SemiHausdorffSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ semilocally-simply-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) := by
  have s1 : TopologyByExample.LocalHomotopy.SemiSimple (Empty) := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    have i_1 : (TopologyByExample.PunctiformSpace Empty) → TopologyByExample.TotallyPathDisconnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty := (i_1 v_punctiform)
    have i_2 : (TopologyByExample.TotallyPathDisconnectedSpace Empty) → TopologyByExample.LocalHomotopy.SemiSimple (Empty) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (Empty))
    have v_semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple (Empty) := (i_2 v_totally_path_disconnected)
    exact v_semilocally_simply_connected
  have s2 : TopologyByExample.LocalHomotopy.SemiSimple (Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (T2Space Unit) → TopologyByExample.TotallyPathDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace Unit)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Unit := (i_3 v_biconnected v_t2)
    have i_4 : (TopologyByExample.TotallyPathDisconnectedSpace Unit) → TopologyByExample.LocalHomotopy.SemiSimple (Unit) := by
      intro h1
      exact (TopologyByExample.LocalHomotopy.semiSimple_of_disconnected : TopologyByExample.LocalHomotopy.SemiSimple (Unit))
    have v_semilocally_simply_connected : TopologyByExample.LocalHomotopy.SemiSimple (Unit) := (i_4 v_totally_path_disconnected)
    exact v_semilocally_simply_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 s1
  · exact (TopologyByExample.LocalHomotopy.SemiSimple.congr h.some).2 s2
-- subsingleton-characterisation ⇒ semimetrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Develop.Semi X := by
  have s1 : TopologyByExample.Develop.Semi Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Empty) → (T1Space Empty) → TopologyByExample.Develop.Semi Empty := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Empty)
    have v_semimetrizable : TopologyByExample.Develop.Semi Empty := (i_5 v_developable v_t1)
    exact v_semimetrizable
  have s2 : TopologyByExample.Develop.Semi Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Unit) → (T1Space Unit) → TopologyByExample.Develop.Semi Unit := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Unit)
    have v_semimetrizable : TopologyByExample.Develop.Semi Unit := (i_5 v_developable v_t1)
    exact v_semimetrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Develop.semi_iff h.some).2 s1
  · exact (TopologyByExample.Develop.semi_iff h.some).2 s2
-- subsingleton-characterisation ⇒ semiregular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SemiregularSpace X := by
  have s1 : TopologyByExample.SemiregularSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have i_3 : (RegularSpace Empty) → TopologyByExample.SemiregularSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Empty)
    have v_semiregular : TopologyByExample.SemiregularSpace Empty := (i_3 v_regular)
    exact v_semiregular
  have s2 : TopologyByExample.SemiregularSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have i_3 : (RegularSpace Unit) → TopologyByExample.SemiregularSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Unit)
    have v_semiregular : TopologyByExample.SemiregularSpace Unit := (i_3 v_regular)
    exact v_semiregular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ separable-compression
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SeparableCompression X := by
  have s1 : TopologyByExample.SeparableCompression Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_embeddable_in_real_line)
    have i_3 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_3 v_second_countable)
    have i_4 : (TopologyByExample.SubmetrizableSpace Empty) → (TopologicalSpace.SeparableSpace Empty) → TopologyByExample.SeparableCompression Empty := by
      intro h1 h2
      exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression Empty)
    have v_separable_compression : TopologyByExample.SeparableCompression Empty := (i_4 v_submetrizable v_separable)
    exact v_separable_compression
  have s2 : TopologyByExample.SeparableCompression Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_embeddable_in_real_line)
    have i_3 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_3 v_second_countable)
    have i_4 : (TopologyByExample.SubmetrizableSpace Unit) → (TopologicalSpace.SeparableSpace Unit) → TopologyByExample.SeparableCompression Unit := by
      intro h1 h2
      exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression Unit)
    have v_separable_compression : TopologyByExample.SeparableCompression Unit := (i_4 v_submetrizable v_separable)
    exact v_separable_compression
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 s2
-- subsingleton-characterisation ⇒ separable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.SeparableSpace X := by
  have s1 : TopologicalSpace.SeparableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    exact v_separable
  have s2 : TopologicalSpace.SeparableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    exact v_separable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequential
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SequentialSpace X := by
  have s1 : SequentialSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    exact v_sequential
  have s2 : SequentialSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    exact v_sequential
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequentially-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SeqCompactSpace X := by
  have s1 : SeqCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → SeqCompactSpace Empty := by
      intro h1
      exact (inferInstance : SeqCompactSpace Empty)
    have v_sequentially_compact : SeqCompactSpace Empty := (i_2 v_indiscrete)
    exact v_sequentially_compact
  have s2 : SeqCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → SeqCompactSpace Unit := by
      intro h1
      exact (inferInstance : SeqCompactSpace Unit)
    have v_sequentially_compact : SeqCompactSpace Unit := (i_2 v_indiscrete)
    exact v_sequentially_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequentially-discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SequentiallyDiscreteSpace X := by
  have s1 : TopologyByExample.SequentiallyDiscreteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.AnticompactSpace Empty := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Empty)
    have v_anticompact : TopologyByExample.AnticompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Empty) → (T1Space Empty) → TopologyByExample.SequentiallyDiscreteSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Empty)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Empty := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  have s2 : TopologyByExample.SequentiallyDiscreteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.AnticompactSpace Unit := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Unit)
    have v_anticompact : TopologyByExample.AnticompactSpace Unit := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Unit) → (T1Space Unit) → TopologyByExample.SequentiallyDiscreteSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Unit)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Unit := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ shrinking
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ShrinkingSpace X := by
  have s1 : TopologyByExample.ShrinkingSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have i_4 : (NormalSpace Empty) → (ParacompactSpace Empty) → TopologyByExample.ShrinkingSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace Empty)
    have v_shrinking : TopologyByExample.ShrinkingSpace Empty := (i_4 v_normal v_paracompact)
    exact v_shrinking
  have s2 : TopologyByExample.ShrinkingSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_4 v_cw_complex)
    have i_5 : (NormalSpace Unit) → (ParacompactSpace Unit) → TopologyByExample.ShrinkingSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.shrinking_of_normal_paracompact : TopologyByExample.ShrinkingSpace Unit)
    have v_shrinking : TopologyByExample.ShrinkingSpace Unit := (i_5 v_normal v_paracompact)
    exact v_shrinking
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.shrinking_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X := by
  have s1 : SigmaCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    exact v_sigma_compact
  have s2 : SigmaCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    exact v_sigma_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.SigmaConnected X := by
  have s1 : TopologyByExample.RadialMore.SigmaConnected Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → TopologyByExample.PathPreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PathPreconnectedSpace Empty)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Empty := (i_2 v_arc_connected)
    have i_3 : (TopologyByExample.PathPreconnectedSpace Empty) → TopologyByExample.RadialMore.SigmaConnected Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected Empty)
    have v_sigma_connected : TopologyByExample.RadialMore.SigmaConnected Empty := (i_3 v_path_connected)
    exact v_sigma_connected
  have s2 : TopologyByExample.RadialMore.SigmaConnected Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.RadialMore.SigmaConnected Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected Unit)
    have v_sigma_connected : TopologyByExample.RadialMore.SigmaConnected Unit := (i_2 v_path_connected)
    exact v_sigma_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.sigma_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.sigma_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  have s1 : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    have i_4 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_5 v_discrete)
    have i_6 : (SigmaCompactSpace Empty) → (WeaklyLocallyCompactSpace Empty) → SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty)
    have v_sigma_locally_compact : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := (i_6 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  have s2 : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_3 v_compact)
    have i_4 : (SigmaCompactSpace Unit) → (WeaklyLocallyCompactSpace Unit) → SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit)
    have v_sigma_locally_compact : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := (i_4 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SigmaLocallyFiniteBase X := by
  have s1 : TopologyByExample.SigmaLocallyFiniteBase Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.SigmaLocallyFiniteBase Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Empty)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Empty := (i_2 v_second_countable)
    exact v_sigma_locally_finite_base
  have s2 : TopologyByExample.SigmaLocallyFiniteBase Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.SigmaLocallyFiniteBase Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Unit)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Unit := (i_2 v_second_countable)
    exact v_sigma_locally_finite_base
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-finite-k-network
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  have s1 : TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.SigmaLocallyFiniteBase Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Empty)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Empty := (i_2 v_second_countable)
    have i_3 : (TopologyByExample.SigmaLocallyFiniteBase Empty) → TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Empty)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Empty := (i_3 v_sigma_locally_finite_base)
    exact v_sigma_locally_finite_k_network
  have s2 : TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.SigmaLocallyFiniteBase Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Unit)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Unit := (i_2 v_second_countable)
    have i_3 : (TopologyByExample.SigmaLocallyFiniteBase Unit) → TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Unit)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Unit := (i_3 v_sigma_locally_finite_base)
    exact v_sigma_locally_finite_k_network
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 s1
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-finite-network
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X := by
  have s1 : TopologyByExample.SigmaLocallyFiniteNetwork Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CountableNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Empty)
    have v_countable_network : TopologyByExample.CountableNetwork Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CountableNetwork Empty) → TopologyByExample.SigmaLocallyFiniteNetwork Empty := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork Empty)
    have v_sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork Empty := (i_4 v_countable_network)
    exact v_sigma_locally_finite_network
  have s2 : TopologyByExample.SigmaLocallyFiniteNetwork Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CountableNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Unit)
    have v_countable_network : TopologyByExample.CountableNetwork Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CountableNetwork Unit) → TopologyByExample.SigmaLocallyFiniteNetwork Unit := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork Unit)
    have v_sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork Unit := (i_4 v_countable_network)
    exact v_sigma_locally_finite_network
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 s1
  · exact (TopologyByExample.SigmaLocallyFiniteNetwork.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-relatively-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.SigmaRelative X := by
  have s1 : TopologyByExample.CoverGames.SigmaRelative Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    have i_4 : (SigmaCompactSpace Empty) → TopologyByExample.CoverGames.SigmaRelative Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative Empty)
    have v_sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative Empty := (i_4 v_sigma_compact)
    exact v_sigma_relatively_compact
  have s2 : TopologyByExample.CoverGames.SigmaRelative Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    have i_3 : (SigmaCompactSpace Unit) → TopologyByExample.CoverGames.SigmaRelative Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative Unit)
    have v_sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative Unit := (i_3 v_sigma_compact)
    exact v_sigma_relatively_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X := by
  have s1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_5 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_5 v_subsingleton)
    have i_6 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_6 v_finite)
    have i_7 : (Countable Empty) → TopologyByExample.CountableNetwork Empty := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Empty)
    have v_countable_network : TopologyByExample.CountableNetwork Empty := (i_7 v_countable)
    have i_8 : (TopologyByExample.CountableNetwork Empty) → TopologyByExample.SigmaLocallyFiniteNetwork Empty := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork Empty)
    have v_sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork Empty := (i_8 v_countable_network)
    have i_9 : (RegularSpace Empty ∧ T2Space Empty) → (TopologyByExample.SigmaLocallyFiniteNetwork Empty) → (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Empty := by
      intro h1 h2
      exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Empty)
    have v_sigma_space : (RegularSpace Empty ∧ T2Space Empty) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Empty := (i_9 v_regular_hausdorff v_sigma_locally_finite_network)
    exact v_sigma_space
  have s2 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_5 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_5 v_subsingleton)
    have i_6 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_6 v_finite)
    have i_7 : (Countable Unit) → TopologyByExample.CountableNetwork Unit := by
      intro h1
      exact (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork Unit)
    have v_countable_network : TopologyByExample.CountableNetwork Unit := (i_7 v_countable)
    have i_8 : (TopologyByExample.CountableNetwork Unit) → TopologyByExample.SigmaLocallyFiniteNetwork Unit := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork Unit)
    have v_sigma_locally_finite_network : TopologyByExample.SigmaLocallyFiniteNetwork Unit := (i_8 v_countable_network)
    have i_9 : (RegularSpace Unit ∧ T2Space Unit) → (TopologyByExample.SigmaLocallyFiniteNetwork Unit) → (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Unit := by
      intro h1 h2
      exact (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Unit)
    have v_sigma_space : (RegularSpace Unit ∧ T2Space Unit) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Unit := (i_9 v_regular_hausdorff v_sigma_locally_finite_network)
    exact v_sigma_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 s1
  · exact (TopologyByExample.Networks.Sigma.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ sober
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SoberSpace X := by
  have s1 : TopologyByExample.SoberSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.SoberSpace Empty := by
      intro h1
      exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace Empty)
    have v_sober : TopologyByExample.SoberSpace Empty := (i_2 v_t2)
    exact v_sober
  have s2 : TopologyByExample.SoberSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.SoberSpace Unit := by
      intro h1
      exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace Unit)
    have v_sober : TopologyByExample.SoberSpace Unit := (i_2 v_t2)
    exact v_sober
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ spectral
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SpectralSpace X := by
  have s1 : SpectralSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have v_admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.HomogeneousSpace Empty) → (¬(TotallyDisconnectedSpace Empty)) → TopologyByExample.AdmitsTopologicalGroupStructure Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3 : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := Classical.byContradiction fun hj ↦ v_admits_topological_group_structure (i_4 v_embeddable_in_real_line v_homogeneous hj)
    have i_5 : (CompactSpace Empty) → (T2Space Empty) → (TotallyDisconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty)
    have v_stone_space : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := (i_5 v_compact v_t2 v_totally_disconnected)
    have i_6 : (CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty) → SpectralSpace Empty := by
      intro h1
      exact (TopologyByExample.Spectral.of_stone h1 : SpectralSpace Empty)
    have v_spectral : SpectralSpace Empty := (i_6 v_stone_space)
    exact v_spectral
  have s2 : SpectralSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_3 v_embeddable_in_real_line hj) v_rigid
    have i_4 : (CompactSpace Unit) → (TopologyByExample.PunctiformSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.compact_punctiform_totallyDisconnected : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_4 v_compact v_punctiform)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → (TotallyDisconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit)
    have v_stone_space : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := (i_5 v_compact v_t2 v_totally_disconnected)
    have i_6 : (CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit) → SpectralSpace Unit := by
      intro h1
      exact (TopologyByExample.Spectral.of_stone h1 : SpectralSpace Unit)
    have v_spectral : SpectralSpace Unit := (i_6 v_stone_space)
    exact v_spectral
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Spectral.invariant h.some).2 s1
  · exact (TopologyByExample.Spectral.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ stone-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have v_admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.HomogeneousSpace Empty) → (¬(TotallyDisconnectedSpace Empty)) → TopologyByExample.AdmitsTopologicalGroupStructure Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3 : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := Classical.byContradiction fun hj ↦ v_admits_topological_group_structure (i_4 v_embeddable_in_real_line v_homogeneous hj)
    have i_5 : (CompactSpace Empty) → (T2Space Empty) → (TotallyDisconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty)
    have v_stone_space : CompactSpace Empty ∧ T2Space Empty ∧ TotallyDisconnectedSpace Empty := (i_5 v_compact v_t2 v_totally_disconnected)
    exact v_stone_space
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_3 v_embeddable_in_real_line hj) v_rigid
    have i_4 : (CompactSpace Unit) → (TopologyByExample.PunctiformSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.compact_punctiform_totallyDisconnected : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_4 v_compact v_punctiform)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → (TotallyDisconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.StoneSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit)
    have v_stone_space : CompactSpace Unit ∧ T2Space Unit ∧ TotallyDisconnectedSpace Unit := (i_5 v_compact v_t2 v_totally_disconnected)
    exact v_stone_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.StoneSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ stonean
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Empty) → ExtremallyDisconnected Empty := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Empty)
    have v_extremally_disconnected : ExtremallyDisconnected Empty := (i_5 v_discrete)
    have i_6 : (CompactSpace Empty) → (T2Space Empty) → (ExtremallyDisconnected Empty) → CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.Stonean.intro : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty)
    have v_stonean : CompactSpace Empty ∧ T2Space Empty ∧ ExtremallyDisconnected Empty := (i_6 v_compact v_t2 v_extremally_disconnected)
    exact v_stonean
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → ExtremallyDisconnected Unit := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Unit)
    have v_extremally_disconnected : ExtremallyDisconnected Unit := (i_4 v_discrete)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → (ExtremallyDisconnected Unit) → CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.Stonean.intro : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit)
    have v_stonean : CompactSpace Unit ∧ T2Space Unit ∧ ExtremallyDisconnected Unit := (i_5 v_compact v_t2 v_extremally_disconnected)
    exact v_stonean
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.Stonean.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.Stonean.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ strategically-menger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .fin .history X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .fin .history Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Empty) → TopologyByExample.CoverGames.Wins .point .fin .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .history Empty)
    have v_strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history Empty := (i_5 v_strategically_rothberger)
    exact v_strategically_menger
  have s2 : TopologyByExample.CoverGames.Wins .point .fin .history Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .one .history Unit) → TopologyByExample.CoverGames.Wins .point .fin .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .history Unit)
    have v_strategically_menger : TopologyByExample.CoverGames.Wins .point .fin .history Unit := (i_5 v_strategically_rothberger)
    exact v_strategically_menger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strategically-rothberger
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .one .history X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .one .history Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .one .history Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Empty)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Empty := (i_4 v_markov_rothberger)
    exact v_strategically_rothberger
  have s2 : TopologyByExample.CoverGames.Wins .point .one .history Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .one .history Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history Unit)
    have v_strategically_rothberger : TopologyByExample.CoverGames.Wins .point .one .history Unit := (i_4 v_markov_rothberger)
    exact v_strategically_rothberger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-2-homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X := by
  have s1 : TopologyByExample.StronglyTwoHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.StronglyTwoHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace : TopologyByExample.StronglyTwoHomogeneousSpace Empty)
    have v_strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Empty := (i_1 v_subsingleton)
    exact v_strongly_2_homogeneous
  have s2 : TopologyByExample.StronglyTwoHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.StronglyTwoHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace : TopologyByExample.StronglyTwoHomogeneousSpace Unit)
    have v_strongly_2_homogeneous : TopologyByExample.StronglyTwoHomogeneousSpace Unit := (i_1 v_subsingleton)
    exact v_strongly_2_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-choquet
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyChoquetSpace X := by
  have s1 : TopologyByExample.StronglyChoquetSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Empty) → TopologyByExample.StronglyChoquetSpace Empty := by
      intro h1
      exact (TopologyByExample.StronglyChoquetSpace.locally_finite : TopologyByExample.StronglyChoquetSpace Empty)
    have v_strongly_choquet : TopologyByExample.StronglyChoquetSpace Empty := (i_3 v_locally_finite)
    exact v_strongly_choquet
  have s2 : TopologyByExample.StronglyChoquetSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Unit) → TopologyByExample.StronglyChoquetSpace Unit := by
      intro h1
      exact (TopologyByExample.StronglyChoquetSpace.locally_finite : TopologyByExample.StronglyChoquetSpace Unit)
    have v_strongly_choquet : TopologyByExample.StronglyChoquetSpace Unit := (i_3 v_locally_finite)
    exact v_strongly_choquet
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 s1
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-collectionwise-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.StronglyCollectionwiseNormalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Empty) → TopologyByExample.StronglyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected : TopologyByExample.StronglyCollectionwiseNormalSpace Empty)
    have v_strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace Empty := (i_3 v_ultraconnected)
    exact v_strongly_collectionwise_normal
  have s2 : TopologyByExample.StronglyCollectionwiseNormalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Unit) → TopologyByExample.StronglyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected : TopologyByExample.StronglyCollectionwiseNormalSpace Unit)
    have v_strongly_collectionwise_normal : TopologyByExample.StronglyCollectionwiseNormalSpace Unit := (i_3 v_ultraconnected)
    exact v_strongly_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyCollectionwise_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyConnectedSpace X := by
  have s1 : TopologyByExample.StronglyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    exact v_strongly_connected
  have s2 : TopologyByExample.StronglyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_2 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_2 v_contractible)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_3 v_biconnected v_path_connected)
    exact v_strongly_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-kc
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyKCSpace X := by
  have s1 : TopologyByExample.StronglyKCSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → (SequentialSpace Empty) → TopologyByExample.StronglyKCSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SatA.t2_sequential_stronglyKC : TopologyByExample.StronglyKCSpace Empty)
    have v_strongly_kc : TopologyByExample.StronglyKCSpace Empty := (i_3 v_t2 v_sequential)
    exact v_strongly_kc
  have s2 : TopologyByExample.StronglyKCSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → (SequentialSpace Unit) → TopologyByExample.StronglyKCSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SatA.t2_sequential_stronglyKC : TopologyByExample.StronglyKCSpace Unit)
    have v_strongly_kc : TopologyByExample.StronglyKCSpace Unit := (i_3 v_t2 v_sequential)
    exact v_strongly_kc
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-locally-homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X := by
  have s1 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.StronglyLocallyHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace : TopologyByExample.StronglyLocallyHomogeneousSpace Empty)
    have v_strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace Empty := (i_1 v_subsingleton)
    exact v_strongly_locally_homogeneous
  have s2 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.StronglyLocallyHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace : TopologyByExample.StronglyLocallyHomogeneousSpace Unit)
    have v_strongly_locally_homogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace Unit := (i_1 v_subsingleton)
    exact v_strongly_locally_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyParacompactSpace X := by
  have s1 : TopologyByExample.StronglyParacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_4 v_second_countable)
    have i_5 : (RegularSpace Empty) → (LindelofSpace Empty) → TopologyByExample.StronglyParacompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof : TopologyByExample.StronglyParacompactSpace Empty)
    have v_strongly_paracompact : TopologyByExample.StronglyParacompactSpace Empty := (i_5 v_regular v_lindelof)
    exact v_strongly_paracompact
  have s2 : TopologyByExample.StronglyParacompactSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_4 v_second_countable)
    have i_5 : (RegularSpace Unit) → (LindelofSpace Unit) → TopologyByExample.StronglyParacompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof : TopologyByExample.StronglyParacompactSpace Unit)
    have v_strongly_paracompact : TopologyByExample.StronglyParacompactSpace Unit := (i_5 v_regular v_lindelof)
    exact v_strongly_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.strong_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-zero-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyZeroDimensionalSpace X := by
  have s1 : TopologyByExample.StronglyZeroDimensionalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_4 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_4 v_subsingleton)
    have i_5 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_5 v_cw_complex)
    have i_6 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_6 v_biconnected v_locally_connected)
    have i_7 : (NormalSpace Empty) → (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.UltranormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected : TopologyByExample.UltranormalSpace Empty)
    have v_ultranormal : TopologyByExample.UltranormalSpace Empty := (i_7 v_normal v_strongly_connected)
    have i_8 : (TopologyByExample.UltranormalSpace Empty) → TopologyByExample.StronglyZeroDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace Empty)
    have v_strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace Empty := (i_8 v_ultranormal)
    exact v_strongly_zero_dimensional
  have s2 : TopologyByExample.StronglyZeroDimensionalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_4 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_4 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_5 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_5 v_contractible)
    have i_6 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_6 v_biconnected v_path_connected)
    have i_7 : (NormalSpace Unit) → (TopologyByExample.StronglyConnectedSpace Unit) → TopologyByExample.UltranormalSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected : TopologyByExample.UltranormalSpace Unit)
    have v_ultranormal : TopologyByExample.UltranormalSpace Unit := (i_7 v_normal v_strongly_connected)
    have i_8 : (TopologyByExample.UltranormalSpace Unit) → TopologyByExample.StronglyZeroDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace Unit)
    have v_strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace Unit := (i_8 v_ultranormal)
    exact v_strongly_zero_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 s2
-- subsingleton-characterisation ⇒ submetacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubmetacompactSpace X := by
  have s1 : TopologyByExample.SubmetacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Empty) → TopologyByExample.SubmetacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace Empty)
    have v_submetacompact : TopologyByExample.SubmetacompactSpace Empty := (i_3 v_metacompact)
    exact v_submetacompact
  have s2 : TopologyByExample.SubmetacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Unit) → TopologyByExample.SubmetacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace Unit)
    have v_submetacompact : TopologyByExample.SubmetacompactSpace Unit := (i_3 v_metacompact)
    exact v_submetacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 s2
-- subsingleton-characterisation ⇒ submetrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubmetrizableSpace X := by
  have s1 : TopologyByExample.SubmetrizableSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_1 v_cw_complex)
    exact v_submetrizable
  have s2 : TopologyByExample.SubmetrizableSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.cw_submetrizable : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_1 v_cw_complex)
    exact v_submetrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ subparacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubparacompactSpace X := by
  have s1 : TopologyByExample.SubparacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Empty) → (T1Space Empty) → TopologyByExample.Develop.Semi Empty := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Empty)
    have v_semimetrizable : TopologyByExample.Develop.Semi Empty := (i_5 v_developable v_t1)
    have i_6 : (TopologyByExample.Develop.Semi Empty) → TopologyByExample.SubparacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.SatV2.subparacompact_of_semi : TopologyByExample.SubparacompactSpace Empty)
    have v_subparacompact : TopologyByExample.SubparacompactSpace Empty := (i_6 v_semimetrizable)
    exact v_subparacompact
  have s2 : TopologyByExample.SubparacompactSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Unit) → (T1Space Unit) → TopologyByExample.Develop.Semi Unit := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Unit)
    have v_semimetrizable : TopologyByExample.Develop.Semi Unit := (i_5 v_developable v_t1)
    have i_6 : (TopologyByExample.Develop.Semi Unit) → TopologyByExample.SubparacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.SatV2.subparacompact_of_semi : TopologyByExample.SubparacompactSpace Unit)
    have v_subparacompact : TopologyByExample.SubparacompactSpace Unit := (i_6 v_semimetrizable)
    exact v_subparacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 s2
-- subsingleton-characterisation ⇒ symmetrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Develop.Symmetrizable X := by
  have s1 : TopologyByExample.Develop.Symmetrizable Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Empty) → (T1Space Empty) → TopologyByExample.Develop.Semi Empty := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Empty)
    have v_semimetrizable : TopologyByExample.Develop.Semi Empty := (i_5 v_developable v_t1)
    have i_6 : (TopologyByExample.Develop.Semi Empty) → TopologyByExample.Develop.Symmetrizable Empty := by
      intro h1
      exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable Empty)
    have v_symmetrizable : TopologyByExample.Develop.Symmetrizable Empty := (i_6 v_semimetrizable)
    exact v_symmetrizable
  have s2 : TopologyByExample.Develop.Symmetrizable Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.Develop.Developable Unit) → (T1Space Unit) → TopologyByExample.Develop.Semi Unit := by
      intro h1 h2
      exact (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi Unit)
    have v_semimetrizable : TopologyByExample.Develop.Semi Unit := (i_5 v_developable v_t1)
    have i_6 : (TopologyByExample.Develop.Semi Unit) → TopologyByExample.Develop.Symmetrizable Unit := by
      intro h1
      exact (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable Unit)
    have v_symmetrizable : TopologyByExample.Develop.Symmetrizable Unit := (i_6 v_semimetrizable)
    exact v_symmetrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Develop.symm_iff h.some).2 s1
  · exact (TopologyByExample.Develop.symm_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t-d
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TDSpace X := by
  have s1 : TopologyByExample.TDSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    have i_3 : (T1Space Empty) → TopologyByExample.TDSpace Empty := by
      intro h1
      exact (TopologyByExample.tdSpace_of_t1Space : TopologyByExample.TDSpace Empty)
    have v_t_d : TopologyByExample.TDSpace Empty := (i_3 v_t1)
    exact v_t_d
  have s2 : TopologyByExample.TDSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    have i_3 : (T1Space Unit) → TopologyByExample.TDSpace Unit := by
      intro h1
      exact (TopologyByExample.tdSpace_of_t1Space : TopologyByExample.TDSpace Unit)
    have v_t_d : TopologyByExample.TDSpace Unit := (i_3 v_t1)
    exact v_t_d
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.tdSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t0
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T0Space X := by
  have s1 : T0Space Empty := by
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_1 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_1 v_rigid)
    exact v_t0
  have s2 : T0Space Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_1 v_fixed_point_property)
    exact v_t0
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t1
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T1Space X := by
  have s1 : T1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    exact v_t1
  have s2 : T1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    exact v_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t2
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T2Space X := by
  have s1 : T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    exact v_t2
  have s2 : T2Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    exact v_t2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ toronto
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorontoSpace X := by
  have s1 : TopologyByExample.TorontoSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.TorontoSpace Empty := by
      intro h1
      exact (TopologyByExample.TorontoSpace.of_discrete : TopologyByExample.TorontoSpace Empty)
    have v_toronto : TopologyByExample.TorontoSpace Empty := (i_2 v_discrete)
    exact v_toronto
  have s2 : TopologyByExample.TorontoSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.TorontoSpace Unit := by
      intro h1
      exact (TopologyByExample.TorontoSpace.of_discrete : TopologyByExample.TorontoSpace Unit)
    have v_toronto : TopologyByExample.TorontoSpace Unit := (i_2 v_discrete)
    exact v_toronto
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.TorontoSpace.invariant h.some).2 s1
  · exact (TopologyByExample.TorontoSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ torsion-free-fundamental-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X := by
  have s1 : TopologyByExample.TorsionFreeFundamentalGroupSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.TorsionFreeFundamentalGroupSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup : TopologyByExample.TorsionFreeFundamentalGroupSpace Empty)
    have v_torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Empty := (i_1 v_subsingleton)
    exact v_torsion_free_fundamental_group
  have s2 : TopologyByExample.TorsionFreeFundamentalGroupSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.TorsionFreeFundamentalGroupSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup : TopologyByExample.TorsionFreeFundamentalGroupSpace Unit)
    have v_torsion_free_fundamental_group : TopologyByExample.TorsionFreeFundamentalGroupSpace Unit := (i_1 v_subsingleton)
    exact v_torsion_free_fundamental_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ torsion-free-homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeHomologySpace X := by
  have s1 : TopologyByExample.TorsionFreeHomologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.TorsionFreeHomologySpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology : TopologyByExample.TorsionFreeHomologySpace Empty)
    have v_torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace Empty := (i_1 v_subsingleton)
    exact v_torsion_free_homology
  have s2 : TopologyByExample.TorsionFreeHomologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.TorsionFreeHomologySpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology : TopologyByExample.TorsionFreeHomologySpace Unit)
    have v_torsion_free_homology : TopologyByExample.TorsionFreeHomologySpace Unit := (i_1 v_subsingleton)
    exact v_torsion_free_homology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ torsion-homeomorphism-group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionHomeomorphismGroup X := by
  have s1 : TopologyByExample.TorsionHomeomorphismGroup Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.TorsionHomeomorphismGroup Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup Empty)
    have v_torsion_homeomorphism_group : TopologyByExample.TorsionHomeomorphismGroup Empty := (i_1 v_subsingleton)
    exact v_torsion_homeomorphism_group
  have s2 : TopologyByExample.TorsionHomeomorphismGroup Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.TorsionHomeomorphismGroup Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup Unit)
    have v_torsion_homeomorphism_group : TopologyByExample.TorsionHomeomorphismGroup Unit := (i_1 v_subsingleton)
    exact v_torsion_homeomorphism_group
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TotallyDisconnectedSpace X := by
  have s1 : TotallyDisconnectedSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have v_admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.HomogeneousSpace Empty) → (¬(TotallyDisconnectedSpace Empty)) → TopologyByExample.AdmitsTopologicalGroupStructure Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3 : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := Classical.byContradiction fun hj ↦ v_admits_topological_group_structure (i_1 v_embeddable_in_real_line v_homogeneous hj)
    exact v_totally_disconnected
  have s2 : TotallyDisconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_2 v_embeddable_in_real_line hj) v_rigid
    have i_3 : (CompactSpace Unit) → (TopologyByExample.PunctiformSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.compact_punctiform_totallyDisconnected : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_3 v_compact v_punctiform)
    exact v_totally_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-path-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TotallyPathDisconnectedSpace X := by
  have s1 : TopologyByExample.TotallyPathDisconnectedSpace Empty := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    have i_1 : (TopologyByExample.PunctiformSpace Empty) → TopologyByExample.TotallyPathDisconnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty := (i_1 v_punctiform)
    exact v_totally_path_disconnected
  have s2 : TopologyByExample.TotallyPathDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Unit) → (T2Space Unit) → TopologyByExample.TotallyPathDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace Unit)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Unit := (i_3 v_biconnected v_t2)
    exact v_totally_path_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-separated
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TotallySeparatedSpace X := by
  have s1 : TotallySeparatedSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (ZeroDimensionalSpace Empty) → (T0Space Empty) → TotallySeparatedSpace Empty := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Empty)
    have v_totally_separated : TotallySeparatedSpace Empty := (i_3 v_zero_dimensional v_t0)
    exact v_totally_separated
  have s2 : TotallySeparatedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_3 v_fixed_point_property)
    have i_4 : (ZeroDimensionalSpace Unit) → (T0Space Unit) → TotallySeparatedSpace Unit := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Unit)
    have v_totally_separated : TotallySeparatedSpace Unit := (i_4 v_zero_dimensional v_t0)
    exact v_totally_separated
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ trivial-first-homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TrivialFirstHomologySpace X := by
  have s1 : TopologyByExample.TrivialFirstHomologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.TrivialFirstHomologySpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology : TopologyByExample.TrivialFirstHomologySpace Empty)
    have v_trivial_first_homology : TopologyByExample.TrivialFirstHomologySpace Empty := (i_1 v_subsingleton)
    exact v_trivial_first_homology
  have s2 : TopologyByExample.TrivialFirstHomologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.TrivialFirstHomologySpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology : TopologyByExample.TrivialFirstHomologySpace Unit)
    have v_trivial_first_homology : TopologyByExample.TrivialFirstHomologySpace Unit := (i_1 v_subsingleton)
    exact v_trivial_first_homology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ tychonoff-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyRegularSpace X ∧ T2Space X := by
  have s1 : CompletelyRegularSpace Empty ∧ T2Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_2 v_zero_dimensional)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompletelyRegularSpace Empty) → (T2Space Empty) → CompletelyRegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Empty ∧ T2Space Empty)
    have v_tychonoff_space : CompletelyRegularSpace Empty ∧ T2Space Empty := (i_4 v_completely_regular v_t2)
    exact v_tychonoff_space
  have s2 : CompletelyRegularSpace Unit ∧ T2Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompletelyRegularSpace Unit) → (T2Space Unit) → CompletelyRegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Unit ∧ T2Space Unit)
    have v_tychonoff_space : CompletelyRegularSpace Unit ∧ T2Space Unit := (i_3 v_completely_regular v_t2)
    exact v_tychonoff_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ ultraconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltraconnectedSpace X := by
  have s1 : TopologyByExample.UltraconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    exact v_ultraconnected
  have s2 : TopologyByExample.UltraconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    exact v_ultraconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ultrametrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltrametrizableSpace X := by
  have s1 : TopologyByExample.UltrametrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.UltrametrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Empty)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Empty := (i_2 v_discrete)
    exact v_ultrametrizable
  have s2 : TopologyByExample.UltrametrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.UltrametrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Unit)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Unit := (i_2 v_discrete)
    exact v_ultrametrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultrametrizable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ultranormal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltranormalSpace X := by
  have s1 : TopologyByExample.UltranormalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_4 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_4 v_subsingleton)
    have i_5 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_5 v_cw_complex)
    have i_6 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_6 v_biconnected v_locally_connected)
    have i_7 : (NormalSpace Empty) → (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.UltranormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected : TopologyByExample.UltranormalSpace Empty)
    have v_ultranormal : TopologyByExample.UltranormalSpace Empty := (i_7 v_normal v_strongly_connected)
    exact v_ultranormal
  have s2 : TopologyByExample.UltranormalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_4 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_4 v_subsingleton)
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_5 : (ContractibleSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.contractible_pathPreconnected : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_5 v_contractible)
    have i_6 : (TopologyByExample.BiconnectedSpace Unit) → (TopologyByExample.PathPreconnectedSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_6 v_biconnected v_path_connected)
    have i_7 : (NormalSpace Unit) → (TopologyByExample.StronglyConnectedSpace Unit) → TopologyByExample.UltranormalSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected : TopologyByExample.UltranormalSpace Unit)
    have v_ultranormal : TopologyByExample.UltranormalSpace Unit := (i_7 v_normal v_strongly_connected)
    exact v_ultranormal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultranormal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultranormal_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ultraparacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltraparacompactSpace X := by
  have s1 : TopologyByExample.UltraparacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_embeddable_in_real_line)
    have i_3 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_3 v_second_countable)
    have i_4 : (ZeroDimensionalSpace Empty) → (LindelofSpace Empty) → TopologyByExample.UltraparacompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Empty)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Empty := (i_4 v_zero_dimensional v_lindelof)
    exact v_ultraparacompact
  have s2 : TopologyByExample.UltraparacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_4 v_second_countable)
    have i_5 : (ZeroDimensionalSpace Unit) → (LindelofSpace Unit) → TopologyByExample.UltraparacompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Unit)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Unit := (i_5 v_zero_dimensional v_lindelof)
    exact v_ultraparacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultra_iff h.some).2 s2
-- subsingleton-characterisation ⇒ unique-path-class
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IsEmpty X ∨ SimplyConnectedSpace X := by
  have s1 : IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
    have v_empty_space_property : IsEmpty Empty := inferInstance
    have i_1 : (IsEmpty Empty) → IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_isEmpty : IsEmpty Empty ∨ SimplyConnectedSpace Empty)
    have v_unique_path_class : IsEmpty Empty ∨ SimplyConnectedSpace Empty := (i_1 v_empty_space_property)
    exact v_unique_path_class
  have s2 : IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace Unit)
    have v_simply_connected : SimplyConnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (SimplyConnectedSpace Unit) → IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_simplyConnectedSpace : IsEmpty Unit ∨ SimplyConnectedSpace Unit)
    have v_unique_path_class : IsEmpty Unit ∨ SimplyConnectedSpace Unit := (i_2 v_simply_connected)
    exact v_unique_path_class
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s2
-- subsingleton-characterisation ⇒ unique-sequential-limits
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniqueSequentialLimitsSpace X := by
  have s1 : TopologyByExample.UniqueSequentialLimitsSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Empty) → TopologyByExample.UniqueSequentialLimitsSpace Empty := by
      intro h1
      exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace Empty)
    have v_unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Empty := (i_3 v_kc_space)
    exact v_unique_sequential_limits
  have s2 : TopologyByExample.UniqueSequentialLimitsSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Unit) → TopologyByExample.UniqueSequentialLimitsSpace Unit := by
      intro h1
      exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace Unit)
    have v_unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Unit := (i_3 v_kc_space)
    exact v_unique_sequential_limits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ uniquely-homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniquelyHomogeneousSpace X := by
  have s1 : TopologyByExample.UniquelyHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.UniquelyHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace : TopologyByExample.UniquelyHomogeneousSpace Empty)
    have v_uniquely_homogeneous : TopologyByExample.UniquelyHomogeneousSpace Empty := (i_1 v_subsingleton)
    exact v_uniquely_homogeneous
  have s2 : TopologyByExample.UniquelyHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.UniquelyHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace : TopologyByExample.UniquelyHomogeneousSpace Unit)
    have v_uniquely_homogeneous : TopologyByExample.UniquelyHomogeneousSpace Unit := (i_1 v_subsingleton)
    exact v_uniquely_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ urysohn
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T25Space X := by
  have s1 : T25Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (ZeroDimensionalSpace Empty) → (T0Space Empty) → TotallySeparatedSpace Empty := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Empty)
    have v_totally_separated : TotallySeparatedSpace Empty := (i_3 v_zero_dimensional v_t0)
    have i_4 : (TotallySeparatedSpace Empty) → T25Space Empty := by
      intro h1
      exact (inferInstance : T25Space Empty)
    have v_urysohn : T25Space Empty := (i_4 v_totally_separated)
    exact v_urysohn
  have s2 : T25Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (CompletelyRegularSpace Unit) → (T0Space Unit) → TopologyByExample.FunctionallyHausdorffSpace Unit := by
      intro h1 h2
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Unit)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Unit := (i_3 v_completely_regular v_t0)
    have i_4 : (TopologyByExample.FunctionallyHausdorffSpace Unit) → T25Space Unit := by
      intro h1
      exact (inferInstance : T25Space Unit)
    have v_urysohn : T25Space Unit := (i_4 v_functionally_hausdorff)
    exact v_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ w-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WSpace X := by
  have s1 : TopologyByExample.WSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.WSpace Empty := by
      intro h1
      exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace Empty)
    have v_w_space : TopologyByExample.WSpace Empty := (i_3 v_first_countable)
    exact v_w_space
  have s2 : TopologyByExample.WSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.WSpace Unit := by
      intro h1
      exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace Unit)
    have v_w_space : TopologyByExample.WSpace Unit := (i_3 v_first_countable)
    exact v_w_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.WSpace.invariant h.some).2 s1
  · exact (TopologyByExample.WSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ weak-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeakHausdorffSpace X := by
  have s1 : TopologyByExample.WeakHausdorffSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Empty) → TopologyByExample.WeakHausdorffSpace Empty := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Empty)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Empty := (i_3 v_kc_space)
    exact v_weak_hausdorff
  have s2 : TopologyByExample.WeakHausdorffSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Unit) → TopologyByExample.WeakHausdorffSpace Unit := by
      intro h1
      exact (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace Unit)
    have v_weak_hausdorff : TopologyByExample.WeakHausdorffSpace Unit := (i_3 v_kc_space)
    exact v_weak_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weakHausdorff_iff h.some).2 s2
-- subsingleton-characterisation ⇒ weakly-first-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.Weak X := by
  have s1 : TopologyByExample.RadialMore.Weak Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.RadialMore.Weak Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak Empty)
    have v_weakly_first_countable : TopologyByExample.RadialMore.Weak Empty := (i_3 v_first_countable)
    exact v_weakly_first_countable
  have s2 : TopologyByExample.RadialMore.Weak Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.RadialMore.Weak Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak Unit)
    have v_weakly_first_countable : TopologyByExample.RadialMore.Weak Unit := (i_3 v_first_countable)
    exact v_weakly_first_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.weak_iff h.some).2 s2
-- subsingleton-characterisation ⇒ weakly-infinite-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X := by
  have s1 : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_4 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_4 v_embeddable_in_real_line)
    have i_5 : (TopologyByExample.DimAtMostOneSpace Empty) → TopologyByExample.FiniteDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Empty)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Empty := (i_5 v_dim_at_most_one)
    have i_6 : (NormalSpace Empty) → (TopologyByExample.FiniteDimensionalSpace Empty) → TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty)
    have v_weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty := (i_6 v_normal v_finite_dimensional)
    exact v_weakly_infinite_dimensional
  have s2 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have i_4 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_4 v_embeddable_in_real_line)
    have i_5 : (TopologyByExample.DimAtMostOneSpace Unit) → TopologyByExample.FiniteDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Unit)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Unit := (i_5 v_dim_at_most_one)
    have i_6 : (NormalSpace Unit) → (TopologyByExample.FiniteDimensionalSpace Unit) → TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit)
    have v_weakly_infinite_dimensional : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit := (i_6 v_normal v_finite_dimensional)
    exact v_weakly_infinite_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ weakly-lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeaklyLindelofSpace X := by
  have s1 : TopologyByExample.WeaklyLindelofSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Empty) → TopologyByExample.WeaklyLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace Empty)
    have v_weakly_lindelof : TopologyByExample.WeaklyLindelofSpace Empty := (i_3 v_lindelof)
    exact v_weakly_lindelof
  have s2 : TopologyByExample.WeaklyLindelofSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Unit) → TopologyByExample.WeaklyLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace Unit)
    have v_weakly_lindelof : TopologyByExample.WeaklyLindelofSpace Unit := (i_3 v_lindelof)
    exact v_weakly_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 s1
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 s2
-- subsingleton-characterisation ⇒ weakly-locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    WeaklyLocallyCompactSpace X := by
  have s1 : WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    exact v_weakly_locally_compact
  have s2 : WeaklyLocallyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_compact)
    exact v_weakly_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ weight-at-most-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeightAtMostContinuum X := by
  have s1 : TopologyByExample.WeightAtMostContinuum Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.WeightAtMostContinuum Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum Empty)
    have v_weight_at_most_c : TopologyByExample.WeightAtMostContinuum Empty := (i_2 v_second_countable)
    exact v_weight_at_most_c
  have s2 : TopologyByExample.WeightAtMostContinuum Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.WeightAtMostContinuum Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum : TopologyByExample.WeightAtMostContinuum Unit)
    have v_weight_at_most_c : TopologyByExample.WeightAtMostContinuum Unit := (i_2 v_second_countable)
    exact v_weight_at_most_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weightAtMostContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ well-based
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.WellBased X := by
  have s1 : TopologyByExample.RadialMore.WellBased Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.RadialMore.WellBased Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased Empty)
    have v_well_based : TopologyByExample.RadialMore.WellBased Empty := (i_3 v_first_countable)
    exact v_well_based
  have s2 : TopologyByExample.RadialMore.WellBased Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.RadialMore.WellBased Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased Unit)
    have v_well_based : TopologyByExample.RadialMore.WellBased Unit := (i_3 v_first_countable)
    exact v_well_based
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 s2
-- subsingleton-characterisation ⇒ well-filtered
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WellFilteredSpace X := by
  have s1 : TopologyByExample.WellFilteredSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → TopologyByExample.WellFilteredSpace Empty := by
      intro h1
      exact (TopologyByExample.BiconnectedSpace.wellFilteredSpace : TopologyByExample.WellFilteredSpace Empty)
    have v_well_filtered : TopologyByExample.WellFilteredSpace Empty := (i_2 v_biconnected)
    exact v_well_filtered
  have s2 : TopologyByExample.WellFilteredSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.BiconnectedSpace Unit) → TopologyByExample.WellFilteredSpace Unit := by
      intro h1
      exact (TopologyByExample.BiconnectedSpace.wellFilteredSpace : TopologyByExample.WellFilteredSpace Unit)
    have v_well_filtered : TopologyByExample.WellFilteredSpace Unit := (i_2 v_biconnected)
    exact v_well_filtered
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ zero-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ZeroDimensionalSpace X := by
  have s1 : ZeroDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    exact v_zero_dimensional
  have s2 : ZeroDimensionalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    exact v_zero_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.zeroDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.zeroDimensionalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ zero-set-f-space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ZeroSetFSpace X := by
  have s1 : TopologyByExample.ZeroSetFSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_4 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_4 v_subsingleton)
    have i_5 : (Finite Empty) → TopologyByExample.FSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Empty)
    have v_f_space : TopologyByExample.FSpace Empty := (i_5 v_finite)
    have i_6 : (NormalSpace Empty) → (TopologyByExample.FSpace Empty) → TopologyByExample.ZeroSetFSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Empty)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Empty := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  have s2 : TopologyByExample.ZeroSetFSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_4 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_4 v_subsingleton)
    have i_5 : (Finite Unit) → TopologyByExample.FSpace Unit := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Unit)
    have v_f_space : TopologyByExample.FSpace Unit := (i_5 v_finite)
    have i_6 : (NormalSpace Unit) → (TopologyByExample.FSpace Unit) → TopologyByExample.ZeroSetFSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Unit)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Unit := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s2

end TopologyByExample.Generated.ContentCheck.Theorems01
