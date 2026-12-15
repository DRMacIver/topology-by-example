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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ErdosNormTopology
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.GoodDowker
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealExtensions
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
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BinaryHomology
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
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosuresMeet
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.CompressedRealMetric
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContinuumArcs
public import TopologyByExample.Theorems.ContractibleOrder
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
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.DendriteFiniteBoundaries
public import TopologyByExample.Theorems.DendritePlanarity
public import TopologyByExample.Theorems.Dendrites
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseOpenRefinement
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DieudonneRealcompact
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionCriteria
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
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FiniteArcCovers
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteOrbitsRank
public import TopologyByExample.Theorems.FiniteSupportKernel
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HSpaceProducts
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HemicompactKOmega
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.InverseApproximationLimit
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KOmegaSeparation
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LocallyOneEuclideanConnected
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LongCycles
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.Networks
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
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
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
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PlaneRectangle
public import TopologyByExample.Theorems.PlankDiscreteEdges
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.PointGames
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
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredAnticompact
public import TopologyByExample.Theorems.ScatteredMetricGDelta
public import TopologyByExample.Theorems.ScatteredObstructions
public import TopologyByExample.Theorems.SelectionCardinalResults
public import TopologyByExample.Theorems.SelectionPrinciples
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
public import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch11Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TripleCuts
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
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeakConvergenceSum
public import TopologyByExample.Theorems.WeakSeparationPFA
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

namespace TopologyByExample.Generated.ContentCheck.Theorems03

/-! ## Theorems and induced clauses with status `lean` -/

-- 2-markov-menger-implies-strategically-menger: 2-Markov Menger spaces are strategically Menger
public theorem cert0051dedd137588c3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1
-- abelian-homeo-open-orbits-hfpp-implies-has-isolated-point: The homeomorphism fixed-point property forces an isolated point for abelian groups with open orbits
public theorem certcb28019a8d6b2ef6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] [_inst3 : TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HomeoGroups.hasIsolatedPoint_of_abelian_openOrbits_hfpp
-- abelian-homeo-open-orbits-totally-disconnected-implies-discrete: Totally disconnected spaces with open orbits and abelian homeomorphism group are discrete
public theorem cert4976e2cd61d0b496 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] [_inst3 : TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.discrete_of_abelian_openOrbits_totallyDisconnected
-- abelian-homeomorphism-group-strongly-2-homogeneous-implies-locally-simply-connected: A space that has an abelian homeomorphism group and is strongly 2-homogeneous is locally simply connected
public theorem cert3bb3420e8e86ddca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst2 : TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T074 _ _ inferInstance hn inferInstance)
-- acyclic-countable-sets-closed-implies-2-markov-menger: A space that is acyclic and has all countable subsets closed is 2-Markov Menger
public theorem cert85d7decd275406ea (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AcyclicSpace X] [_inst2 : TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T612 _ _ hn inferInstance inferInstance)
-- acyclic-countable-sets-closed-implies-lc-one: A space that is acyclic and has all countable subsets closed is $LC^1$
public theorem cert97781621ce49dfdb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AcyclicSpace X] [_inst2 : TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T159 _ _ inferInstance inferInstance hn)
-- acyclic-implies-finitely-generated-homology: Acyclic spaces have finitely generated homology
public theorem cert1ea4c98b924ac6fa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AcyclicSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology
-- admits-group-structure-sigma-compact-weakly-locally-compact-implies-countable-chain-condition: σ-compact weakly locally compact topological groups satisfy the countable chain condition
public theorem certcec8561ce35b1e7d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst2 : SigmaCompactSpace X] [_inst3 : WeaklyLocallyCompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact fun S hSo hSdisj => TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj
-- aleph-space-menger-implies-not-cardinality-2-to-c: A space that is an $\aleph$-space and Menger does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert69dd27df245e91df (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T284 _ _ h1 hn h2)
-- aleph-space-strategically-k-menger-implies-cardinality-less-than-2-to-c: A space that is an $\aleph$-space and strategically k-Menger has cardinality less than $2^{\mathfrak c}$
public theorem cert182c0ceb5657d637 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T117 _ _ h1 hn h2)
-- alexandroff-duplicate-abelian-homeomorphism-group: Commutativity of the homeomorphism group descends from the Alexandroff duplicate
public theorem cert5fd835eb9e3753d8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).abelian
-- alexandroff-duplicate-compact-open-basis: Compact open bases and Alexandroff duplicates
public theorem cert26253ef99b0295a7 (X : Type u) [_inst0 : TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.AlexandroffDuplicate.prespectralSpace_iff
-- alexandroff-duplicate-completely-metrizable: Complete metrizability passes from an Alexandroff duplicate to its space
public theorem cert2ddc29d325e86134 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologicalSpace.IsCompletelyMetrizableSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.isCompletelyMetrizableSpace_of_duplicate
-- alexandroff-duplicate-completely-regular: Complete regularity and Alexandroff duplicates
public theorem cert12db4e8e53ff8625 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyRegularSpace X) :=
    TopologyByExample.AlexandroffDuplicate.completelyRegularSpace_iff
-- alexandroff-duplicate-connected: The Alexandroff duplicate of a nonempty space is disconnected
public theorem certd43845aff1f967d7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((PreconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → False) :=
    TopologyByExample.AlexandroffDuplicate.not_preconnectedSpace
-- alexandroff-duplicate-countable-chain-condition: The countable chain condition on an Alexandroff duplicate forces countability
public theorem cert99ef223f88e4759a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X)) :=
    fun h ↦ Classical.byContradiction (fun hn ↦ TopologyByExample.AlexandroffDuplicate.not_countableChainCondition hn h)
-- alexandroff-duplicate-countable-dimensional: Countable dimension of the Alexandroff duplicate
public theorem certcf35ba490e50a9a4 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countableDimensional_iff
-- alexandroff-duplicate-extremally-disconnected: Extremal disconnectedness passes from an Alexandroff duplicate to its space
public theorem certff03acf748c7be28 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.AlexandroffDuplicate X)) → (ExtremallyDisconnected X)) :=
    TopologyByExample.AlexandroffDuplicate.extremallyDisconnected_of_duplicate
-- alexandroff-duplicate-finite-homeomorphism-group: Finiteness of the homeomorphism group descends from the Alexandroff duplicate
public theorem cert2bc3f6b3616fb09f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).finiteGroup
-- alexandroff-duplicate-finitely-many-orbits: Finite orbit counts pass to the Alexandroff duplicate
public theorem certe7178efea7dadca5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.AlexandroffDuplicate X) :=
    TopologyByExample.AlexandroffDuplicate.finiteOrbits
-- alexandroff-duplicate-has-nontrivial-convergent-sequence: Nontrivial convergent sequences and Alexandroff duplicates
public theorem cert89e9027722a9b067 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.AlexandroffDuplicate.hasNontrivialConvergentSequence_iff
-- alexandroff-duplicate-kc-square: KC square and Alexandroff duplicates
public theorem cert1281c5b41aa70b27 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.KCSquare (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.KCSquare X) :=
    TopologyByExample.AlexandroffDuplicate.kcSquare_iff
-- alexandroff-duplicate-locally-path-connected: Local path connectedness passes from an Alexandroff duplicate to its space
public theorem cert26168ff4dafcb58c (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyPathConnectedSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.locallyPathConnectedSpace_of_duplicate
-- alexandroff-duplicate-metacompact: Metacompactness and Alexandroff duplicates
public theorem cert33d6f53e3b16c7d0 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.MetacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.metacompactSpace_iff
-- alexandroff-duplicate-metrizable: Metrizability passes from an Alexandroff duplicate to its space
public theorem cert83fd72cb6664312d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologicalSpace.MetrizableSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.metrizableSpace_of_duplicate
-- alexandroff-duplicate-normal: Normality and Alexandroff duplicates
public theorem cert728482d08178cea4 (X : Type u) [_inst0 : TopologicalSpace X] :
    (NormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (NormalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.normalSpace_iff
-- alexandroff-duplicate-omega-bounded: ω-boundedness and Alexandroff duplicates
public theorem cert0856f39304b4b0ae (X : Type u) [_inst0 : TopologicalSpace X] :
    (∀ s : Set (TopologyByExample.AlexandroffDuplicate X), s.Countable → IsCompact (closure s)) ↔ (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.AlexandroffDuplicate.omegaBounded_iff
-- alexandroff-duplicate-regular: Regularity and Alexandroff duplicates
public theorem cert834978b8e6266c75 (X : Type u) [_inst0 : TopologicalSpace X] :
    (RegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (RegularSpace X) :=
    TopologyByExample.AlexandroffDuplicate.regularSpace_iff
-- alexandroff-duplicate-scattered: Scatteredness and Alexandroff duplicates
public theorem cert20e23a873504011c (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.AlexandroffDuplicate.scatteredSpace_iff
-- alexandroff-duplicate-sequentially-discrete: Sequential discreteness and Alexandroff duplicates
public theorem cert9457918d271ecfd1 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) :=
    TopologyByExample.AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
-- alexandroff-duplicate-totally-disconnected: Total disconnectedness and Alexandroff duplicates
public theorem cert1652a78b7ce37d11 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TotallyDisconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallyDisconnectedSpace X) :=
    TopologyByExample.AlexandroffDuplicate.totallyDisconnectedSpace_iff
-- alexandroff-duplicate-unique-sequential-limits: Uniqueness of sequential limits and Alexandroff duplicates
public theorem cert7378858f032c41fb (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
    TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_iff
-- alexandrov-t0-implies-t-d: Alexandrov T₀ spaces are $T_D$
public theorem cert5ab0a3870dd6924d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : AlexandrovDiscrete X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_alexandrovDiscrete
-- almost-discrete-hereditarily-lindelof-implies-omega-menger: A space that is almost discrete and hereditarily Lindelöf is ω-Menger
public theorem certf69fafe86c0da868 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : HereditarilyLindelofSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T476 _ _ inferInstance inferInstance hn)
-- almost-discrete-implies-completely-normal: Almost discrete spaces are completely normal
public theorem certd746dbf1093e5b8b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace
-- almost-discrete-implies-door: Every almost discrete space is a door space
public theorem cert2e2f84ac1041117c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete
-- almost-discrete-r0-implies-not-open-components: A space that is almost discrete and R₀ does not have open components
public theorem cert9e063db1f06e97e0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : R0Space X] :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T199 _ _ inferInstance hn inferInstance)
-- almost-discrete-sigma-connected-implies-omega-menger: A space that is almost discrete and σ-connected is ω-Menger
public theorem certaf8fe10e38a23d17 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T548 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-not-open-path-components: A space that is almost discrete and symmetrizable does not have open path components
public theorem cert735111a0870cd28d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : TopologyByExample.Develop.Symmetrizable X] :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T702 _ _ inferInstance hn inferInstance)
-- alpha-2-implies-alpha-3: $\alpha_{2}$ implies $\alpha_{3}$
public theorem certadb473be20cda2ec (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1
-- anticompact-implies-coherent: Anticompact spaces are coherent
public theorem cert756147dc82b86d8a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_anticompactSpace
-- anticompact-locally-hausdorff-implies-k1-hausdorff: A space that is anticompact and locally Hausdorff is $k_1$-Hausdorff
public theorem cert13397b2d12cb434d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T425 _ _ inferInstance hn inferInstance)
-- anticompact-markov-k-rothberger-implies-hereditarily-lindelof: A space that is anticompact and Markov k-Rothberger is hereditarily Lindelöf
public theorem cert1e11d3b6ab0fffc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    HereditarilyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T628 _ _ inferInstance hn h2)
-- anticompact-omega-menger-implies-k-menger: A space that is anticompact and ω-Menger is k-Menger
public theorem certb727fa4eb2a4f0c5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)
-- anticompact-sigma-compact-implies-countable: Anticompact σ-compact spaces are countable
public theorem cert100cc64c9a62312d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable
-- anticompact-t1-implies-kc-space: T₁ anticompact spaces are KC spaces
public theorem cert568727642c78f5e7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : T1Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space
-- approximate-inverse-limit-homeomorphism: Homeomorphisms from controlled approximate inverse sequences
noncomputable example := @TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
assert_standard_axioms TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
-- arc-connected-t2-implies-embedded-arc-connected: Arc connected Hausdorff spaces are connected by embedded arcs
public theorem certd72349d91b186fc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] [_inst2 : T2Space X] :
    TopologyByExample.EmbeddedArcs.Connected X :=
    TopologyByExample.EmbeddedArcs.of_arc
-- arc-connected-zero-dimensional-implies-locally-simply-connected: A space that is arc connected and zero-dimensional is locally simply connected
public theorem cert086448ea5bc011a3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T656 _ _ inferInstance hn inferInstance)
-- arc-like-fiber-diameter: Equivalent small-fibre conditions for arc-likeness
noncomputable example := @TopologyByExample.ArcLike.hasIntervalMaps_iff_fiber_diameter
assert_standard_axioms TopologyByExample.ArcLike.hasIntervalMaps_iff_fiber_diameter
-- artinian-hereditarily-collectionwise-normal-implies-ultranormal: A space that is Artinian and hereditarily collectionwise normal is ultranormal
public theorem cert0603044d9d97e89a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArtinianSpace X] [_inst2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T510 _ _ inferInstance inferInstance hn)
-- artinian-k-omega-1-space-implies-sigma-locally-compact: A space that is Artinian and a $k_{\omega,1}$-space is σ-locally compact
public theorem cert320df9fa981939b7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArtinianSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T348 _ _ inferInstance h2 hn)
-- baire-continuous-surjection: A space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire
noncomputable example := @TopologyByExample.baireSpace_of_continuous_of_surjective
assert_standard_axioms TopologyByExample.baireSpace_of_continuous_of_surjective
-- baire-dense-open-subspace: A space with a dense open Baire subspace is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_isOpen_of_dense
assert_standard_axioms TopologyByExample.baireSpace_of_isOpen_of_dense
-- baire-hyperconnected-countable-dimensional-t0-nonempty-implies-hfpp: A common fixed point in Baire hyperconnected countable-dimensional T₀ spaces
public theorem cert0630b35b67516c17 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : BaireSpace X] [_inst2 : PreirreducibleSpace X] [_inst3 : TopologyByExample.CountableDimensionalSpace X] [_inst4 : T0Space X] [_inst5 : Nonempty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
-- baire-nonempty-implies-second-category: A nonempty Baire space is of second category
public theorem cert1eff5974b3b5928f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : BaireSpace X] [_inst2 : Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace
-- baire-not-second-category-implies-subsingleton: A Baire space that is not of second category has at most one point
public theorem cert6fb9547b0d724936 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)
-- basically-disconnected-hereditarily-realcompact-implies-countable-dimensional: A space that is basically disconnected and hereditarily realcompact is countable-dimensional
public theorem certb5d719f17b5cfcee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] [_inst2 : TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T866 _ _ inferInstance hn inferInstance)
-- basically-disconnected-k-omega-3-space-implies-totally-separated: A space that is basically disconnected and a $k_{\omega,3}$-space is totally separated
public theorem cert1d63b83b5543d254 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T057 _ _ inferInstance h2 hn)
-- basically-disconnected-normal-hausdorff-implies-countable-dimensional: A space that is basically disconnected and normal Hausdorff is countable-dimensional
public theorem certc62866d31bc0dc41 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T872 _ _ inferInstance hn h2)
-- biconnected-has-cut-point-implies-dispersion-point: A biconnected space with a cut point has a dispersion point
public theorem certc88912c2da3f8fa5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
-- biconnected-implies-connected: Biconnected spaces are connected
public theorem certff2de13ee6a335b1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- biconnected-k-omega-3-space-implies-countable-dimensional: A space that is biconnected and a $k_{\omega,3}$-space is countable-dimensional
public theorem certeee704e3f06699ec (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T238 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-countable-homeomorphism-group: A space that is biconnected and a $k_{\omega,3}$-space has a countable homeomorphism group
public theorem certd590eab0d34da931 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T222 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-gdelta-points: A space that is biconnected and a $k_{\omega,3}$-space has $G_\delta$ points
public theorem cert5f1500114b37239b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T449 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-gdelta-space: A space that is biconnected and a $k_{\omega,3}$-space is a $G_\delta$ space
public theorem cert69477c6079ce1e0c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T817 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-sequentially-discrete: A space that is biconnected and a $k_{\omega,3}$-space is sequentially discrete
public theorem certabc235f0f922f897 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T718 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-strongly-kc: A space that is biconnected and a $k_{\omega,3}$-space is strongly KC
public theorem cert634d085220332f97 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T431 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-weakly-locally-compact: A space that is biconnected and a $k_{\omega,3}$-space is weakly locally compact
public theorem cert98e9ce5752461970 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T297 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-half-space-implies-path-connected: A space that is biconnected and locally a Euclidean half-space is path connected
public theorem cert56ffcd93c713e08a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T711 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-implies-compact: A space that is biconnected and locally Euclidean is compact
public theorem cert831726d1c9985564 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T675 _ _ inferInstance hn h2)
-- biconnected-locally-euclidean-implies-not-at-least-four-points: A space that is biconnected and locally Euclidean has fewer than four points
public theorem cert758078e42138b05f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(4 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T216 _ _ hn inferInstance h2)
-- biconnected-locally-euclidean-implies-not-cardinality-2-to-c: A space that is biconnected and locally Euclidean does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert350b2d7d269db858 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T822 _ _ inferInstance hn h2)
-- biconnected-locally-n-euclidean-implies-k-menger: A space that is biconnected and locally $n$-Euclidean is k-Menger
public theorem cert5438bc601a17036a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T829 _ _ inferInstance hn h2)
-- biconnected-locally-n-euclidean-implies-sigma-compact: A space that is biconnected and locally $n$-Euclidean is σ-compact
public theorem cert9b71a606f14df96b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T781 _ _ inferInstance h2 hn)
-- biconnected-not-t0-implies-omega-rothberger: A space that is biconnected and not T₀ is ω-Rothberger
public theorem cert550c5106d399fdfb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T710 _ _ inferInstance hn h2)
-- biconnected-t2-implies-totally-path-disconnected: Hausdorff biconnected spaces are totally path disconnected
public theorem cert0532fec752156053 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace
-- biconnected-t2-locally-connected-implies-subsingleton: Locally connected Hausdorff biconnected spaces have at most one point
public theorem certcf3716ed719615e6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : T2Space X] [_inst3 : LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
-- biconnected-topological-manifold-with-boundary-implies-strongly-locally-homogeneous: A space that is biconnected and a topological manifold with boundary is strongly locally homogeneous
public theorem cert9caced6eb7c002ce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T662 _ _ inferInstance hn h2)
-- bihomogeneous-implies-homogeneous: Bihomogeneous spaces are homogeneous
public theorem certbfaf55d364ce5cec (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
-- binary-souslin-tree-line: A normal binary Souslin tree gives a complete Suslin line
noncomputable example := @TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
assert_standard_axioms TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
-- bounded-countable-sets-sequentially-compact-order: A first countable space with a linear order whose closed intervals are compact and whose countable sets are bounded is sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
assert_standard_axioms TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
-- c-space-implies-locally-compact: $C$-spaces are locally compact
public theorem cert13acbe95a24fa678 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_cSpace
-- c-space-implies-locally-connected: $C$-spaces are locally connected
public theorem cert5d6fd45117b01a80 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SatF.locallyConnectedSpace_of_cSpace
-- c-space-t1-implies-van-douwen-d-space: A space that is a $C$-space and T₁ is a D-space in the sense of van Douwen
public theorem cert2a2c33ffd5e97f06 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CSpace X] [_inst2 : T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T160 _ _ inferInstance inferInstance hn)
-- cardinality-at-most-c-implies-cardinality-at-most-2-to-c: Every space of cardinality at most $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
public theorem cert0076938e5b54c0a2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1
-- cardinality-less-than-c-weakly-contractible-implies-f-space: A space that has cardinality less than $\mathfrak{c}$ and is weakly contractible is an F-space
public theorem certba9c42a333a2f7a3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T606 _ _ h1 hn h2)
-- ccc-hereditarily-paracompact-implies-countable-spread: Spaces with the countable chain condition and every subspace paracompact have countable spread
public theorem cert172999c1e58836ce (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] :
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
public theorem cert5748c8db92facc41 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : TopologyByExample.CountableKNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T787 _ _ inferInstance inferInstance hn)
-- cech-complete-countable-k-network-implies-semimetrizable: A space that is Čech complete and has a countable $k$-network is semimetrizable
public theorem certa97bfa211cc88964 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : TopologyByExample.CountableKNetwork X] :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T648 _ _ inferInstance inferInstance hn)
-- cech-complete-cover-criterion: The cover criterion for Čech completeness
noncomputable example := @TopologyByExample.cechComplete_iff_isGδ
assert_standard_axioms TopologyByExample.cechComplete_iff_isGδ
-- cech-complete-hemicompact-implies-weakly-locally-compact: Čech-complete hemicompact spaces are weakly locally compact
public theorem certad4cfef0ddf89ab9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.cech_hemicompact_weaklyLocallyCompact
-- cech-complete-implies-strongly-choquet: Čech-complete spaces are strongly Choquet
public theorem cert39e540956ce8427e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech
-- cgwh-noetherian-implies-cardinality-at-most-c: A space that is CGWH and Noetherian has cardinality at most $\mathfrak{c}$
public theorem certc9c9dba81d628678 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T418 _ _ hn h1 inferInstance)
-- cgwh-noetherian-implies-locally-simply-connected: A space that is CGWH and Noetherian is locally simply connected
public theorem cert57158a42bf00c905 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T509 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-torsion-homeomorphism-group: A space that is CGWH and Noetherian has a torsion homeomorphism group
public theorem certdeb271b5d37c4a89 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T076 _ _ h1 inferInstance hn)
-- clopen-countable-shrinking-refinement: A countable shrinking cover on a clopen subset
noncomputable example := @TopologyByExample.clopen_countable_shrinking_refinement
assert_standard_axioms TopologyByExample.clopen_countable_shrinking_refinement
-- closed-discrete-continuum-implies-has-closed-point: Spaces with a closed discrete subset of cardinality $\mathfrak{c}$ have a closed point
public theorem cert119549e9da3b60a6 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1
-- closed-discrete-edge-of-deleted-product: A closed discrete edge in a deleted product
noncomputable example := @TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
assert_standard_axioms TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
-- closed-extension-abelian-homeo: A closed extension has an abelian homeomorphism group iff the space does
public theorem cert6cf100d9d2ce7589 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.AbelianHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_abelian_iff
-- closed-extension-almost-discrete: Almost discrete closed extensions
public theorem cert17f095e608430fde (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.almost_iff.mp, TopologyByExample.ClosedExtension.almost_iff.mpr⟩
-- closed-extension-cardinality-at-most-2-to-c: A closed extension has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
public theorem cert1ea2439a89f7d576 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_closedExtension_iff
-- closed-extension-cardinality-c: A closed extension has cardinality $\mathfrak{c}$ iff the original space does
public theorem certed1c37f4c779c916 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_closedExtension_iff
-- closed-extension-cardinality-less-than-c: A closed extension has cardinality less than $\mathfrak{c}$ iff the original space does
public theorem cert5b42eb65969d5f53 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_closedExtension_iff
-- closed-extension-closed-discrete-continuum-reflects: A closed extension reflects having a closed discrete set of size continuum
public theorem certc8d8d354e6241d49 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∃ s : Set (TopologyByExample.ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    TopologyByExample.closedExtension_closedDiscreteContinuum_reflects
-- closed-extension-coherent: A closed extension is coherent iff the space is
public theorem cert18601c03f909571b (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoherentSpace X) :=
    TopologyByExample.ClosedExtension.coherentSpace_iff
-- closed-extension-countable-extent-reflection: Countable extent and closed extensions
public theorem cert74dde95845b9ad9e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.ClosedExtension.extent_reflect
-- closed-extension-countable-tightness-reflection: Countable tightness and closed extensions
public theorem cert68613c23e0d0cdb1 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.tightness_reflect
-- closed-extension-countable: A closed extension is countable iff the space is
public theorem cert2294505f722162fc (X : Type u) [_inst0 : TopologicalSpace X] :
    (Countable (TopologyByExample.ClosedExtension X)) ↔ (Countable X) :=
    TopologyByExample.ClosedExtension.countable_iff
-- closed-extension-discrete-compact-open-homeo-group: Closed extensions of discrete spaces have a compact-open topological homeomorphism group
public theorem cert94979857e274b3d2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension X))) :=
    fun h ↦ let _ := h; TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_of_discrete
-- closed-extension-h-space: Every closed extension admits an H-space structure
public theorem cert22524b239a2943a7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_admitsHSpace
-- closed-extension-has-closed-point-reflects: Closed extensions of nonempty spaces reflect having a closed point
public theorem cert538703334fb8ad40 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension X)) → (TopologyByExample.HasClosedPoint X)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hasClosedPoint_closedExtension_iff.1 h)
-- closed-extension-has-countable-dispersion-set: A closed extension preserves having a countable dispersion set
public theorem certd98cf025d15656fc (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_hasCountableDispersionSet
-- closed-extension-has-nontrivial-convergent-sequence: A closed extension preserves having a nontrivial convergent sequence
public theorem cert60d5cc004695bf63 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_hasNontrivialConvergentSequence
-- closed-extension-hereditarily-connected: A closed extension is hereditarily connected iff the space is
public theorem cert220670aaa8f81b54 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
    TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff
-- closed-extension-hereditarily-lindelof: The hereditary Lindelöf property and closed extensions
public theorem cert93852e55fb376197 (X : Type u) [_inst0 : TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.ClosedExtension.lindelof_transfer
-- closed-extension-hereditarily-separable: Hereditary separability and closed extensions
public theorem certd8ae666afbe0246e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.ClosedExtension.separable_transfer
-- closed-extension-limit-point-compact-reflection: Limit-point compactness and closed extensions
public theorem cert39c416c9b8c98061 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.ClosedExtension.limitPoint_reflect
-- closed-extension-markov-rothberger: A closed extension is Markov Rothberger iff the space is
public theorem certf720790a228e2beb (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .current X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-menger: A closed extension is Menger iff the space is
public theorem cert860c13dffeb4030f (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-not-arc-connected: The closed extension of a nonempty space is not arc connected
public theorem cert0894f691c4b64749 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_arcConnectedSpace
-- closed-extension-not-regular: The closed extension of a nonempty space is not regular
public theorem certf19a2585204643f7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((RegularSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_regularSpace
-- closed-extension-not-zero-dimensional: The closed extension of a nonempty space is not zero-dimensional
public theorem certc4652a26be865cde (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_zeroDimensionalSpace
-- closed-extension-path-connected: A closed extension is path connected
public theorem cert2809f21e06c5930e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-rothberger: A closed extension is Rothberger iff the space is
public theorem certcd98459d3e319712 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-scott: Scott topology transfer for closed extensions
public theorem cert5cb4b9526d3e1fb3 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.DSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X))) :=
    ⟨fun h ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_closedExtension X _ h, fun h₁ h₂ ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_dSpace X _ h₁ h₂⟩
-- closed-extension-separable: A closed extension is separable
public theorem certb2158d2560f8f679 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-sigma-compact: A closed extension is σ-compact iff the space is
public theorem cert9b18503bae8ce817 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.ClosedExtension.sigmaCompactSpace_iff
-- closed-extension-sigma-locally-finite-base: A closed extension has a σ-locally finite base iff the space is second countable
public theorem cert7dbb82727b46ada2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.2⟩
-- closed-extension-strategically-menger: A closed extension is strategically Menger iff the space is
public theorem cert94c040c25ec4962d (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .history X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-submetacompact: A closed extension is submetacompact iff the space is compact
public theorem certc07a7e14cd245194 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SubmetacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.SubmetacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.SatV3.submetacompactSpace_iff.1, TopologyByExample.SatV3.submetacompactSpace_iff.2⟩
-- closed-extension-ultraconnected: A closed extension is ultraconnected iff the space is
public theorem cert4cc8bd23017e8842 (X : Type u) [_inst0 : TopologicalSpace X] :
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
-- closures-of-open-sets-meet: If the closures of any two nonempty open sets meet, the space is connected and is Urysohn only if it has at most one point
noncomputable example := @TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
assert_standard_axioms TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
-- cofinite-point-connected: Connectedness of a cofinite-point extension
public theorem cert378e2a890ceb51ab (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PreconnectedSpace X) → (Finite X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) ∧ ((T1Space X) → (TopologyByExample.HasIsolatedPoint X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨fun _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.preconnected), fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.CofinitePoint.preconnected_of_no_isolated⟩
-- cofinite-point-has-closed-point: The cofinite point is closed
public theorem cert2eb665de80e69cee (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.CofinitePoint X))) :=
    TopologyByExample.CofinitePoint.hasClosedPoint
-- cofinite-point-has-isolated-point: Isolated points in a cofinite-point extension
public theorem certa442e181f2002e1a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X))) ∧ ((TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X)) → (Finite X) ∨ (TopologyByExample.HasIsolatedPoint X)) ∧ ((Finite X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X))) :=
    ⟨fun _ ↦ TopologyByExample.CofinitePoint.isolated, fun h ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.reflectIsolated h), fun h ↦ TopologyByExample.CofinitePoint.isolatedPoint_of_finite h⟩
-- cofinite-point-hereditarily-separable: Hereditary separability of a cofinite-point extension
public theorem certce61efcfabb6d2b3 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.CofinitePoint.hereditarilySeparable_iff
-- cofinite-point-k2-hausdorff: The cofinite-point extension of a T₁ anticompact space is $k_2$-Hausdorff
public theorem certef13b3fb1b133bc5 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CompactTests.KTwoHausdorff (TopologyByExample.CofinitePoint X))) :=
    fun h1 h2 ↦ @TopologyByExample.SatX3.kTwoHausdorff_cofinitePoint X _ h1 h2
-- cofinite-point-radial: Radiality and cofinite-point extensions
public theorem certf060d7c569ebdbee (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.CofinitePoint.radial_iff
-- cofinite-point-separable: Separability of a cofinite-point extension
public theorem cert03b2e31503d90743 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.CofinitePoint.separable_iff
-- cofinite-point-sequential: Sequentiality of a cofinite-point extension
public theorem cert82ad316632d2bafc (X : Type u) [_inst0 : TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.CofinitePoint X)) ↔ (SequentialSpace X) :=
    TopologyByExample.CofinitePoint.sequential_iff
-- cofinite-point-t2: A cofinite-point extension is Hausdorff iff the space is discrete
public theorem certd45495a572cc1e3f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T2Space (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (T2Space (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.CofinitePoint.t2Space_iff.mp, TopologyByExample.CofinitePoint.t2Space_iff.mpr⟩
-- cofinite-point-weak-hausdorff-reflection: If a cofinite-point extension is weak Hausdorff, the space is discrete
public theorem cert16866c14d2106960 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.WeakHausdorffSpace (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) :=
    fun h ↦ @TopologyByExample.SatX3.discrete_of_weakHausdorff X _ h
-- cofinite-refinement-cardinality-at-most-2-to-c: Cofinite refinement and spaces with cardinality at most $2^{\mathfrak{c}}$
public theorem cert4100502934982d19 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityLePowerC_iff
-- cofinite-refinement-core-compact: Core compactness and cofinite refinement
public theorem cert93c57bb216b79be1 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.coreCompactSpace_iff
-- cofinite-refinement-countable-tightness: Countable tightness and cofinite refinement
public theorem certdce05cd04a4cd4a0 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CofiniteRefinement.countablyTightSpace_iff
-- cofinite-refinement-frechet-urysohn: The Fréchet–Urysohn property and cofinite refinement
public theorem cert31f69550254280cf (X : Type u) [_inst0 : TopologicalSpace X] :
    (FrechetUrysohnSpace (TopologyByExample.CofiniteRefinement X)) ↔ (FrechetUrysohnSpace X) :=
    TopologyByExample.CofiniteRefinement.frechetUrysohnSpace_iff
-- cofinite-refinement-has-nontrivial-convergent-sequence: Injective convergent sequences and cofinite refinement
public theorem cert2e7b32d6c3918ec4 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CofiniteRefinement.nontrivialConvergentSequence_iff
-- cofinite-refinement-homeomorphism-fixed-point-property: Homeomorphism fixed points and cofinite refinement
public theorem cert726119f7454774ef (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
    TopologyByExample.CofiniteRefinement.reflectHomeomorphismFixedPointProperty
-- cofinite-refinement-scattered: Cofinite refinement preserves scatteredness
public theorem cert64c4e7773185439a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace X) → (TopologyByExample.ScatteredSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.scattered
-- cofinite-refinement-second-countable: Second countability of the cofinite refinement implies second countability of the space
public theorem cert92a35d67a79d2d9e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.CofiniteRefinement X)) → (SecondCountableTopology X)) :=
    TopologyByExample.CofiniteRefinement.reflectSecondCountableTopology
-- cofinite-refinement-separable: Separability of the cofinite refinement implies separability of the space
public theorem certa8cb77de5ba74b3d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement X)) → (TopologicalSpace.SeparableSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectSeparable
-- cofinite-refinement-sequentially-compact: Sequential compactness and cofinite refinement
public theorem cert196bded22ca8797d (X : Type u) [_inst0 : TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.seqCompactSpace_iff
-- cofinite-refinement-subsingleton: Cofinite refinement and spaces with at most one point
public theorem certc0764970aa7bcc0a (X : Type u) [_inst0 : TopologicalSpace X] :
    (Subsingleton (TopologyByExample.CofiniteRefinement X)) ↔ (Subsingleton X) :=
    TopologyByExample.CofiniteRefinement.subsingleton_iff
-- cofinite-refinement-unique-sequential-limits: Cofinite refinement preserves uniqueness of sequential limits
public theorem cert2ec309f07deaae19 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.uniqueSequentialLimits
-- cofinite-refinement-well-filtered: Well-filteredness of the cofinite refinement implies well-filteredness of the space
public theorem cert215d6317c8b17512 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.WellFilteredSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectWellFilteredSpace
-- coherent-retract: Retracts of coherent spaces are coherent
noncomputable example := @TopologyByExample.coherentSpace_of_retract
assert_standard_axioms TopologyByExample.coherentSpace_of_retract
-- collectionwise-normal-developable-implies-sigma-locally-finite-base: Developable collectionwise normal spaces have a σ-locally finite base
public theorem certec34d804800ecfcb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CollectionwiseNormalSpace X] [_inst2 : TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable
-- collectionwise-normal-extremally-disconnected-implies-ultranormal: A space that is collectionwise normal and extremally disconnected is ultranormal
public theorem cert91a2a1024d9e62ee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CollectionwiseNormalSpace X] [_inst2 : ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T134 _ _ inferInstance inferInstance hn)
-- compact-connected-t2-slh-implies-strongly-2-homogeneous: Compact connected Hausdorff strongly locally homogeneous spaces are strongly 2-homogeneous
public theorem cert2c8f3c31a90cd94c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : CompactSpace X] [_inst3 : T2Space X] [_inst4 : TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_compact
-- compact-implies-paracompact: Compact spaces are paracompact
public theorem certc1a1553b98308530 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
-- compact-k1-hausdorff-implies-connected-quasicomponents: A space that is compact and $k_1$-Hausdorff has connected quasicomponents
public theorem cert28ea5705fb94d866 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T205 _ _ inferInstance hn inferInstance)
-- compact-k1-hausdorff-implies-semi-hausdorff: A space that is compact and $k_1$-Hausdorff is semi-Hausdorff
public theorem cert75aa29e8fcb701c7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T448 _ _ inferInstance inferInstance hn)
-- compact-k1-hausdorff-implies-strongly-choquet: A space that is compact and $k_1$-Hausdorff is strongly Choquet
public theorem cert78affd494e07c939 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T099 _ _ inferInstance inferInstance hn)
-- compact-metrizable-implies-eberlein-compact: Compact metrizable spaces are Eberlein compact
public theorem cert4fba683f3a7f17a0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact
-- compact-open-basis-cosmic-implies-embeds-in-w-group: A space that has a basis of compact open sets and is cosmic embeds in a topological $W$-group
public theorem cert82fe2bd5755702cd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T329 _ _ inferInstance h2 hn)
-- compact-open-basis-implies-locally-compact: Spaces with a basis of compact open sets are locally compact
public theorem cert72bdd31d9e2f7daa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance
-- compact-open-basis-quasi-sober-implies-strongly-choquet: Quasi-sober spaces with a basis of compact open sets are strongly Choquet
public theorem cert85fcde944f0c03aa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PrespectralSpace X] [_inst2 : QuasiSober X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.SatM.stronglyChoquetSpace_of_prespectral_quasiSober
-- compact-perfectly-normal-product: A compact perfectly normal product with one countable base
noncomputable example := @TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
assert_standard_axioms TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
-- compact-small-fibers-uniform-control: Uniform control from small fibres on a compact domain
noncomputable example := @TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
assert_standard_axioms TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
-- compact-t1-implies-not-cut-point-space: No compact T₁ space is a cut-point space
public theorem cert078909ef39e5b958 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T1Space X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1
-- compact-t2-completely-normal-sequential-implies-frechet-urysohn: Compact Hausdorff completely normal sequential spaces are Fréchet–Urysohn
public theorem cert44898a27d30b0b47 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : CompletelyNormalSpace X] [_inst4 : SequentialSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn
-- compact-t2-countably-tight-ccc-implies-weight-at-most-c: Compact Hausdorff countably tight ccc spaces have weight at most continuum
public theorem certbe1055040d8aaa75 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
-- compact-t2-hereditarily-paracompact-implies-frechet-urysohn: Compact Hausdorff hereditarily paracompact spaces are Fréchet–Urysohn
public theorem certf289de0fac89e6bf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
-- compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact: Compact Hausdorff hereditarily paracompact scattered spaces are Eberlein compact
public theorem certc1d870d7a0f1c83f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.HereditarilyParacompactSpace X] [_inst4 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein
-- compact-t2-implies-compact-open-homeo-group: Compact Hausdorff spaces have a compact-open topological homeomorphism group
public theorem cert1a31097d0a2cb306 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup
-- compact-t2-scattered-implies-sequentially-compact: Scattered compact Hausdorff spaces are sequentially compact
public theorem certdb692d1c8b859e50 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_seqCompact
-- compact-t2-sequentially-compact-ccc-implies-weight-at-most-c: Compact Hausdorff sequentially compact ccc spaces have weight at most continuum
public theorem certde28cc788cb3ef36 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : SeqCompactSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_seqCompact_ccc_weightAtMostContinuum h4
-- compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh: Nonempty compact crowded zero-dimensional second-countable T1 spaces are countable dense homogeneous
public theorem certba08eec251e8cf9a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [_inst5 : Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5
-- compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete: Compact crowded zero-dimensional second-countable T1 rigid spaces are discrete
public theorem certff53da4861ca6df2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [_inst5 : TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_rigid_discrete h5
-- complete-linearly-orderable-countable-sets-closed-implies-lc-one: A space that is completely linearly orderable and has all countable subsets closed is $LC^1$
public theorem cert7b0b5487e32bb185 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) [_inst1 : TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T485 _ _ h1 inferInstance hn)
-- complete-linearly-orderable-implies-compact: Completely linearly orderable spaces are compact
public theorem cert6543fa1629a3a3be (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_exists_completeLinearOrder h1
-- completely-metrizable-countable-implies-scattered: Countable completely metrizable spaces are scattered
public theorem cert8cf7f70bbac2bea0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : Countable X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.PolishSpaces.completelyMetrizable_countable_scattered
-- completely-metrizable-implies-dieudonne-complete: Completely metrizable spaces are Dieudonné complete
public theorem cert72fc2030ab71426d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_completelyMetrizable
-- completely-metrizable-implies-metrizable: Completely metrizable spaces are metrizable
public theorem cert03c9df3733472724 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
-- completely-metrizable-not-scattered-implies-not-cardinality-less-than-c: Non-scattered completely metrizable spaces have cardinality at least the continuum
public theorem certd34c9f8af832a667 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)
-- completely-metrizable-ultraparacompact-implies-totally-disconnected: A space that is completely metrizable and ultraparacompact is totally disconnected
public theorem certe2afb4216a3d004b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance)
-- completely-normal-extremally-disconnected-implies-ultranormal: A space that is completely normal and extremally disconnected is ultranormal
public theorem certe93d564231cb7921 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyNormalSpace X] [_inst2 : ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T255 _ _ inferInstance inferInstance hn)
-- completely-normal-hausdorff-weakly-contractible-implies-arc-connected: A space that is completely normal Hausdorff and weakly contractible is arc connected
public theorem cert79eb22bed53c467f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T162 _ _ hn h1 h2)
-- completely-normal-strongly-connected-implies-ultranormal: A space that is completely normal and strongly connected is ultranormal
public theorem cert9a8afbf02f823d45 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyNormalSpace X] [_inst2 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T415 _ _ inferInstance inferInstance hn)
-- completely-regular-countable-chain-condition-implies-cozero-complemented: Completely regular spaces satisfying the countable chain condition are cozero complemented
public theorem certfafce0b82ba3ee0c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.completelyRegular_ccc_cozeroComplemented h2
-- completely-regular-k-omega-1-space-implies-shrinking: A space that is completely regular and a $k_{\omega,1}$-space is shrinking
public theorem cert601ea03b3e5c3999 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn)
-- completely-regular-less-than-continuum-implies-zero-dimensional: Completely regular spaces smaller than the continuum are zero-dimensional
public theorem cert59690fd5caa65e6f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2
-- completely-regular-t0-implies-functionally-hausdorff: Completely regular T₀ spaces are functionally Hausdorff
public theorem cert454c54509e9c0db9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] [_inst2 : T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
-- composants-countable-compact-union: Composants are countable unions of proper compact connected sets
noncomputable example := @TopologyByExample.composant_eq_iUnion
assert_standard_axioms TopologyByExample.composant_eq_iUnion
-- compressed-real-metric: An incomplete bounded metric with the usual real topology
noncomputable example := @TopologyByExample.CompressedRealMetric.metric_spec
assert_standard_axioms TopologyByExample.CompressedRealMetric.metric_spec
-- conditions-imply-completely-normal-hausdorff: A space that is completely normal and Hausdorff is completely normal Hausdorff
public theorem cert999d598491fc0abe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyNormalSpace X] [_inst2 : T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro
-- conditions-imply-normal-hausdorff: A space that is normal and Hausdorff is normal Hausdorff
public theorem certdea57e0ecf3dd8c5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : T2Space X] :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.intro
-- conditions-imply-perfectly-normal-t1: A space that is perfectly normal and T₁ is perfectly normal T₁
public theorem cert4d0469505185c9fd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] [_inst2 : T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro
-- connected-compact-homogeneous-embeddable-in-real-line-implies-subsingleton: Connected compact homogeneous subspaces of the real line have at most one point
public theorem cert15655341a7a1b734 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : CompactSpace X] [_inst3 : TopologyByExample.HomogeneousSpace X] [_inst4 : TopologyByExample.EmbeddableInRealLine X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_compact_homogeneous_embeddableInRealLine_subsingleton
-- connected-compact-nonempty-embeddable-in-real-line-implies-fpp: Nonempty compact connected subspaces of the real line have the fixed-point property
public theorem cert32bbe99f0b656864 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : CompactSpace X] [_inst3 : TopologyByExample.EmbeddableInRealLine X] [_inst4 : Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.connected_compact_nonempty_embeddableInRealLine_fixedPointProperty
-- connected-discrete-isolated-implies-dispersion-point: Connected discrete spaces with an isolated point have a dispersion point
public theorem cert1257899b761afee3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : DiscreteTopology X] [_inst3 : TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_dispersionPoint
-- connected-linearly-orderable-separable-implies-embeddable-in-real-line: Every connected separable linearly orderable space embeds in the real line
public theorem certe10f25bca65b9b3c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [_inst2 : TopologicalSpace.SeparableSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine h2
-- connected-locally-compact-polish-cdh-implies-bihomogeneous: Connected locally compact countable dense homogeneous Polish spaces are bihomogeneous
public theorem cert812db59675ac8bbb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : PreconnectedSpace X] [_inst4 : LocallyCompactSpace X] [_inst5 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous
-- connected-locally-connected-scattered-implies-strongly-connected: Connected locally connected scattered spaces are strongly connected
public theorem cert7814dd09f1439386 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : LocallyConnectedSpace X] [_inst3 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
-- connected-sequentially-compact-orderable-fixed-points: Sequentially compact connected linearly orderable spaces with at least two points have the fixed-point property
public theorem cert5f83c950da59b27c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : SeqCompactSpace X] (h3 : ¬(Subsingleton X)) (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPoint_of_linearlyOrderable h3 h4
-- connected-zero-dimensional-implies-indiscrete: Connected, zero-dimensional spaces are indiscrete
public theorem certbd8b844fc1a42d88 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace
-- contains-beta-nat-implies-not-hereditarily-lindelof: Spaces containing $\beta\mathbb{N}$ are not hereditarily Lindelöf
public theorem cert5f6a9f12ccc800b7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    ¬(HereditarilyLindelofSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat
-- contains-beta-nat-implies-not-hereditarily-paracompact: No hereditarily paracompact space contains a copy of βℕ
public theorem certd241eb18477137d4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.HereditarilyParacompactSpace X) :=
    TopologyByExample.containsBetaNat_not_hereditarilyParacompact
-- contains-beta-nat-implies-not-scattered: Spaces containing $\beta\mathbb{N}$ are not scattered
public theorem cert4c796034c37551ae (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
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
public theorem cert39af492a32f71e5d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T798 _ _ h1 hn inferInstance)
-- continuum-space-ultraparacompact-implies-subsingleton: A space that is a continuum and ultraparacompact has at most one point
public theorem certe86d141eba45aefb (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T196 _ _ h1 hn inferInstance)
-- contractible-implies-rationally-acyclic: Contractible spaces are rationally acyclic
public theorem cert73a9f226fb4e23f0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
-- contractible-implies-simply-connected: Contractible spaces are simply connected
public theorem certc42143049a49a3f2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected
-- contractible-implies-weakly-locally-contractible: Contractible spaces are weakly locally contractible
public theorem certa229d495d47c6201 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_contractible
-- contractible-linearly-orderable-implies-sigma-compact: Contractible linearly orderable spaces are σ-compact
public theorem cert60183d8a790bdce7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SigmaCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.sigmaCompactSpace_of_contractibleSpace_orderTopology
-- convex-set-path-connected: Two points of a convex set are joined by a path inside it
noncomputable example := @TopologyByExample.joinedIn_of_convex
assert_standard_axioms TopologyByExample.joinedIn_of_convex
-- corson-compact-implies-t2: Corson compact spaces are Hausdorff
public theorem certfec53515a090bdc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
-- corson-compact-ultraparacompact-implies-totally-separated: A space that is Corson compact and ultraparacompact is totally separated
public theorem cert334e91016dc8fa84 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)
-- corson-compact-weakly-first-countable-implies-well-based: A space that is Corson compact and weakly first countable is well-based
public theorem certe3f3b20fbd5f0a1c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] [_inst2 : TopologyByExample.RadialMore.Weak X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T095 _ _ inferInstance inferInstance hn)
-- cosmic-finite-cantor-bendixson-rank-implies-ultranormal: A space that is cosmic and has finite Cantor-Bendixson rank is ultranormal
public theorem certa2145e3f4dccfa53 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T650 _ _ h1 inferInstance hn)
-- cosmic-k-omega-3-space-implies-sequential: A space that is cosmic and a $k_{\omega,3}$-space is sequential
public theorem certcbca63d5fb7ed6e0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T737 _ _ h1 h2 hn)
-- countable-arc-connected-implies-subsingleton: Countable arc connected spaces have at most one point
public theorem cert580b0e656e785f7b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_countable_of_arcConnectedSpace
-- countable-baire-open-orbits-implies-alexandrov: Countable Baire spaces with open orbits are Alexandrov
public theorem cert720ee38ff7aa7c4c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : BaireSpace X] [_inst3 : TopologyByExample.OpenOrbitsSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrov_of_countable_baire_openOrbits
-- countable-baire-open-orbits-implies-r0: Countable Baire spaces with open orbits are R₀
public theorem cert4df07d2d20f25b69 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : BaireSpace X] [_inst3 : TopologyByExample.OpenOrbitsSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_countable_baire_openOrbits
-- countable-chain-condition-implies-weakly-lindelof: The countable chain condition implies the weak Lindelöf property
public theorem cert88a896930afb8cea (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1
-- countable-chain-condition-pseudometrizable-implies-k-lindelof: A space that satisfies the countable chain condition and is pseudometrizable is k-Lindelöf
public theorem certac0d05bdab924668 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T052 _ _ h1 hn inferInstance)
-- countable-coherent-core-compact-d-space-implies-locally-compact: Countable coherent core-compact d-spaces are locally compact
public theorem certa245897381d51c65 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.CoherentSpace X] [_inst3 : TopologyByExample.CoreCompactSpace X] [_inst4 : TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableCoherentCore.locallyCompactSpace_of_dSpace
-- countable-core-compact-scott-d-space-implies-sober: Countable core-compact dcpos in the Scott topology are sober
public theorem cert9cc322afa6e80e3a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.CoreCompactSpace X] [_inst3 : TopologyByExample.ScottTopologySpace X] [_inst4 : TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.CountableScott.soberSpace
-- countable-core-compact-scott-implies-locally-compact: Countable core-compact Scott spaces are locally compact
public theorem certd0569038c367c960 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.CoreCompactSpace X] [_inst3 : TopologyByExample.ScottTopologySpace X] :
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
-- countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional: Second countable completely normal countable-dimensional spaces are weakly infinite-dimensional
public theorem certc21c9336b5c27fe1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : CompletelyNormalSpace X] [_inst3 : TopologyByExample.CountableDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
-- countable-endomorphisms-not-finite-implies-t0: A space that has countably many continuous self-maps and is not finite is T₀
public theorem cert94d440c75d03f9a4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : ¬(Finite X)) :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_1 _ _ inferInstance h2 hn)
-- countable-endomorphisms-topological-manifold-implies-punctiform: A space that has countably many continuous self-maps and is a topological manifold is punctiform
public theorem cert292689e5b31f6489 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T826 _ _ inferInstance hn h2)
-- countable-endomorphisms-topological-manifold-implies-ultranormal: A space that has countably many continuous self-maps and is a topological manifold is ultranormal
public theorem cert284775568f652d8e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T755 _ _ inferInstance h2 hn)
-- countable-extent-closed-subspace: Closed subspaces preserve countable extent
noncomputable example := @TopologyByExample.countableExtent_of_isClosedEmbedding
assert_standard_axioms TopologyByExample.countableExtent_of_isClosedEmbedding
-- countable-extent-t1-gdelta-space-implies-countable-spread: T₁ $G_\delta$ spaces of countable extent have countable spread
public theorem cert34ed188cca85799b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [_inst1 : T1Space X] [_inst2 : TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1
-- countable-functionally-hausdorff-implies-submetrizable: Countable functionally Hausdorff spaces are submetrizable
public theorem cert623e51b4c9f5348a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.FunctionallyHausdorffSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace
-- countable-implies-countable-network: Countable spaces have a countable network
public theorem certf7c07f15db935582 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable
-- countable-k-network-implies-sigma-locally-finite-k-network: A countable $k$-network is σ-locally finite
public theorem cert01b53086cd249168 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable
-- countable-network-implies-hereditarily-separable: Spaces with a countable network are hereditarily separable
public theorem cert8267a61f991cd819 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable
-- countable-not-discrete-not-cdh: Countable non-discrete spaces are not countable dense homogeneous
public theorem cert3cd606cf610da526 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2
-- countable-path-images-obstruct-arcs: Countable path images obstruct arcs in nondiscrete spaces
noncomputable example := @TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
assert_standard_axioms TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
-- countable-pi-weight-implies-separable: Spaces of countable $\pi$-weight are separable
public theorem cert7b3d69366fff8285 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable
-- countable-power-acyclic-reflects: Countable powers reflect acyclicity
public theorem certfe44eb442ca8f0a2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AcyclicSpace (ℕ → X)) → (TopologyByExample.AcyclicSpace X)) :=
    TopologyByExample.CWComplexes.piNat_acyclic_reflect
-- countable-power-bihomogeneous: Countable power of a bihomogeneous space is bihomogeneous
public theorem cert134502a5ef25cf38 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_bihomogeneous
-- countable-power-c-space: A countable power is a $C$-space iff its factor is a compact ultraconnected $C$-space
public theorem cert30e2307e2e2ceb5b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.CSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.CSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
-- countable-power-cardinality-at-most-2-to-c-reflection: Bounds on cardinality for countable powers at $2^{\mathfrak{c}}$
public theorem certd2e2ca07de85dae7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.Factors.Power.cardTwoC
-- countable-power-cardinality-less-than-c: A countable power has cardinality below the continuum iff the space has at most one point
public theorem cert6620b20641c26f39 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) < Cardinal.continuum) → (Subsingleton X)) ∧ ((Subsingleton X) → (Cardinal.mk (ℕ → X) < Cardinal.continuum)) :=
    ⟨TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.1, TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.2⟩
-- countable-power-connected: A countable power is connected iff the space is
public theorem cert75bcf7d34ee4f3e9 (X : Type u) [_inst0 : TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
    TopologyByExample.preconnectedSpace_pi_nat_iff
-- countable-power-countable-tightness-reflection: Countable tightness reflected by countable powers
public theorem certe2fcf3fe79e2b6f0 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.tightness
-- countable-power-countably-compact: If a countable power is countably compact, so is the space
public theorem certf56ca92ffc82635c (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CountablyCompactSpace (ℕ → X)) → (CountablyCompactSpace X)) :=
    fun _ ↦ TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat
-- countable-power-discrete-ultrametrizable: Countable powers of discrete spaces are ultrametrizable
public theorem cert096d701d5db27847 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))) :=
    fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power
-- countable-power-emb-cds-reflects: Countable powers reflect real-line embeddability and countable dispersion sets
public theorem certcdd679188e18ef25 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.EmbeddableInRealLine (ℕ → X)) → (TopologyByExample.EmbeddableInRealLine X)) ∧ ((TopologyByExample.HasCountableDispersionSet (ℕ → X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_embeddableInRealLine_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_hasCountableDispersionSet_of_piNat⟩
-- countable-power-extremally-disconnected: A countable power is extremally disconnected iff its factor is hyperconnected
public theorem certe1dc953098766e5a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) :=
    ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩
-- countable-power-f-space: A countable power is an F-space iff its factor is strongly connected
public theorem certbd19094f80dde072 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FSpace (ℕ → X)) → (TopologyByExample.StronglyConnectedSpace X)) :=
    TopologyByExample.stronglyConnected_of_fSpace_countablePower
-- countable-power-first-countable: A countable power is first countable iff the space is
public theorem certdd6dfebb4df83818 (X : Type u) [_inst0 : TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.firstCountableTopology_pi_nat_iff
-- countable-power-frechet-urysohn-reflection: The Fréchet–Urysohn property reflected by countable powers
public theorem cert9df01175a492bf35 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((FrechetUrysohnSpace (ℕ → X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.frechet
-- countable-power-functionally-hausdorff: A countable power is functionally Hausdorff iff the space is
public theorem cert86e8241e6c53939e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
    TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
-- countable-power-hereditarily-lindelof-reflection: The hereditary Lindelöf property reflected by countable powers
public theorem cert499ec140cb7097d9 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((HereditarilyLindelofSpace (ℕ → X)) → (HereditarilyLindelofSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.hereditaryLindelof
-- countable-power-indiscrete: When a countable power is a P-space or Noetherian
public theorem cert06ab3bd07a07ed85 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) :=
    ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
-- countable-power-kc-space: A countable power is KC iff the space has KC square
public theorem cert4fc554414a389914 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSquare X)) ∧ ((TopologyByExample.KCSquare X) → (TopologyByExample.KCSpace (ℕ → X))) :=
    ⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩
-- countable-power-lindelof: If a countable power is Lindelöf, so is the space
public theorem cert723a32816b53b2d5 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LindelofSpace (ℕ → X)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat
-- countable-power-menger-implies-compact: A space with Menger countable power is compact
public theorem cert71afdd73b7bb4d83 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → X)) → (CompactSpace X)) :=
    TopologyByExample.CoverGames.compact_of_power
-- countable-power-not-cds-of-not-td: Countable powers of non-totally-disconnected spaces lack countable dispersion sets
public theorem cert953ef793bdbb74db (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (ℕ → X)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.EmbeddableInRealLine (ℕ → X)) → (TotallyDisconnectedSpace X)) :=
    ⟨fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected hntd h, fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_embeddableInRealLine_of_not_totallyDisconnected hntd h⟩
-- countable-power-paracompact: If a countable power is paracompact, so is the space
public theorem certf1e3a91752cef95d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ParacompactSpace (ℕ → X)) → (ParacompactSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.paracompactSpace_of_pi_nat X _ h
-- countable-power-r0: A countable power is R₀ iff the space is
public theorem cert1e9f05541b958195 (X : Type u) [_inst0 : TopologicalSpace X] :
    (R0Space (ℕ → X)) ↔ (R0Space X) :=
    TopologyByExample.r0Space_pi_nat_iff
-- countable-power-scattered: A countable power is scattered iff the space has at most one point
public theorem cert3f53324590beb98a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) :=
    ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩
-- countable-power-scott: The Scott topology on a countable power
public theorem cert852d5b82be861a84 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) :=
    ⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩
-- countable-power-second-category: If a countable power is of second category, so is the space
public theorem certd68ad9493b854dde (X : Type u) [_inst0 : TopologicalSpace X] :
    ((¬ IsMeagre (Set.univ : Set (ℕ → X))) → (¬ IsMeagre (Set.univ : Set X))) :=
    TopologyByExample.not_isMeagre_univ_of_pi_nat
-- countable-power-second-countable: A countable power is second countable iff the space is
public theorem cert9115cfc78caa77e8 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.secondCountableTopology_pi_nat_iff
-- countable-power-separable: A countable power is separable iff the space is
public theorem cert8e328e40f81030e9 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_pi_nat_iff
-- countable-power-sequential-reflection: Sequentiality reflected by countable powers
public theorem certc4853ff484b4f2c8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SequentialSpace (ℕ → X)) → (SequentialSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.sequential
-- countable-power-sequential: If a countable power is sequential, so is the space
public theorem certea8fa7160360da42 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SequentialSpace (ℕ → X)) → (SequentialSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.sequentialSpace_of_pi_nat X _ h
-- countable-power-sigma-locally-finite-base-reflection: σ-locally finite bases reflected by countable powers
public theorem cert1d723150437a7e2d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) → (TopologyByExample.SigmaLocallyFiniteBase X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.sigmaBasis
-- countable-power-square-and-power: A countable power is homeomorphic to its square and to its own countable power
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
-- countable-power-strongly-connected: A countable power is strongly connected iff the space is
public theorem cert0e01ee0660e9ffc3 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) :=
    TopologyByExample.stronglyConnectedSpace_pi_nat_iff
-- countable-power-t2: A countable power is Hausdorff iff the space is
public theorem cert7fc3f7ebaee7d6c3 (X : Type u) [_inst0 : TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
    TopologyByExample.t2Space_pi_nat_iff
-- countable-power-unique-sequential-limits: A countable power has unique sequential limits iff the space does
public theorem certd9f24f7cac9cc699 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
    TopologyByExample.uniqueSequentialLimitsSpace_pi_nat_iff
-- countable-power-urysohn: A countable power is Urysohn iff the space is
public theorem certc52066e5f87b874b (X : Type u) [_inst0 : TopologicalSpace X] :
    (T25Space (ℕ → X)) ↔ (T25Space X) :=
    TopologyByExample.t25Space_pi_nat_iff
-- countable-power-well-filtered: A countable power is well-filtered iff its base is
public theorem certfc7ee082d23a090f (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (ℕ → X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.wellFilteredSpace_countablePower_iff
-- countable-sets-closed-finitely-generated-homology-implies-countable-tightness: A space that has all countable subsets closed and has finitely generated total homology has countable tightness
public theorem certec2b2b6362c95d92 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T594 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-hereditarily-separable-implies-lindelof: A space that has all countable subsets closed and is hereditarily separable is Lindelöf
public theorem cert9992adc6bc934beb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : TopologyByExample.HereditarilySeparableSpace X] :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T716 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-hereditarily-separable-implies-scattered: A space that has all countable subsets closed and is hereditarily separable is scattered
public theorem cert1f9a8c5d344540c0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.ScatteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T301 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-locally-path-connected-implies-locally-embedded-arc-connected: A space that has all countable subsets closed and is locally path connected is locally connected by embedded arcs
public theorem certb94c065d0c10190a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : LocallyPathConnectedSpace X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T583 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-proximal-implies-well-based: A space that has all countable subsets closed and is proximal is well-based
public theorem certed09dd1951c1af1f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : TopologyByExample.ProximalSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T831 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-sequentially-compact-implies-markov-menger: A space that has all countable subsets closed and is sequentially compact is Markov Menger
public theorem cert982a447584c1f2ad (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T488 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-simply-connected-implies-h-space: A space that has all countable subsets closed and is simply connected admits an H-space structure
public theorem cert1d0766af795dd5f6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : SimplyConnectedSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T549 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-weakly-contractible-implies-2-markov-menger: A space that has all countable subsets closed and is weakly contractible is 2-Markov Menger
public theorem cert4f2690bf913b72de (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T455 _ _ hn inferInstance h2)
-- countable-sets-closed-weakly-contractible-implies-finitely-many-open-sets: A space that has all countable subsets closed and is weakly contractible has finitely many open sets
public theorem certdce9e8ab3afa0b7a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T833 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-limit-point-compact: A space that has all countable subsets closed and is weakly contractible is limit point compact
public theorem certee654474b0b58285 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T575 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-sober: A space that has all countable subsets closed and is weakly contractible is sober
public theorem cert1faa44b809f2bc88 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T553 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-well-based: A space that has all countable subsets closed and is weakly contractible is well-based
public theorem cert641b5bc29af2a514 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T832 _ _ inferInstance h2 hn)
-- countable-spread-locally-countable-implies-hereditarily-separable: Locally countable spaces of countable spread are hereditarily separable
public theorem certedb180a80a406832 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSpread X] [_inst2 : TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_locallyCountable_hereditarilySeparable
-- countable-t1-implies-gdelta-diagonal: Countable T₁ spaces have a $G_\delta$-diagonal
public theorem cert089caa643492e210 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : T1Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_countable
-- countable-t1-implies-metacompact: Countable T₁ spaces are metacompact
public theorem cert78b3c23e333db4ca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : T1Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_countable_of_t1Space
-- countable-t1-second-category-implies-isolated-point: A countable T₁ space of second category has an isolated point
public theorem certb37cafa1e6829273 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3
-- countable-tightness-t1-p-space-implies-discrete: Countably tight T₁ P-spaces are discrete
public theorem cert8485b896c08d324f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.PSpace X] [_inst3 : TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discrete_of_countablyTight
-- countable-uniquely-homogeneous-implies-countable-homeo: Countable uniquely homogeneous spaces have countable homeomorphism groups
public theorem cert93a3e716e7c019c4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.countable_uniquelyHomogeneous_countableHomeo
-- countably-compact-dieudonne-complete-implies-compact: Countably compact Dieudonné complete spaces are compact
public theorem certb2b3084e8decea11 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : TopologyByExample.DieudonneCompleteSpace X] :
    CompactSpace X :=
    TopologyByExample.SatV2.compactSpace_of_countablyCompact_dieudonneComplete
-- countably-compact-dieudonne-complete-implies-k-menger: A space that is countably compact and Dieudonné complete is k-Menger
public theorem cert48a11c7cf9c0da6f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn)
-- countably-compact-implies-countably-paracompact: Countably compact spaces are countably paracompact
public theorem cert3718dd4afe4bc7b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- countably-compact-omega-menger-implies-k-menger: A space that is countably compact and ω-Menger is k-Menger
public theorem cert71355dcd0bc40a7d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T706 _ _ inferInstance hn h2)
-- countably-compact-part-lindelof-remainder-implies-countable-extent: A countably compact part with Lindelöf remainder gives countable extent
noncomputable example := @TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
assert_standard_axioms TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
-- countably-compact-perfectly-normal-implies-first-countable: Countably compact perfectly normal spaces are first countable
public theorem cert6dbea624c3296661 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
-- countably-compact-regular-gdelta-points-implies-first-countable: Countably compact regular spaces with $G_\delta$ points are first countable
public theorem cert39abf61f390b1f38 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3
-- countably-compact-set-plus-isolated-points-countably-paracompact: A countably compact set together with isolated points gives a countably paracompact space
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
-- countably-compact-sigma-locally-finite-base-implies-second-countable: Countably compact spaces with a σ-locally finite base are second countable
public theorem cert28ad3229dea019a1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
-- countably-infinite-implies-infinite: Countably infinite spaces are infinite
public theorem certcf40033e0813b483 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    ¬(Finite X) :=
    TopologyByExample.not_finite_of_cardinalityAleph0 h1
-- countably-infinite-locally-hausdorff-implies-not-weakly-contractible: A space that is countably infinite and locally Hausdorff is not weakly contractible
public theorem certaa4f2e886f5e64dd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [_inst1 : TopologyByExample.LocallyHausdorffSpace X] :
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
-- cw-abelian-aspherical-implies-torsion-free-homology: Torsion-free homology of compact connected aspherical CW-complexes with abelian fundamental group
public theorem cert8828e61eb6c8fc8d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] [_inst3 : PreconnectedSpace X] [_inst4 : TopologyByExample.AsphericalSpace X] [_inst5 : TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology
-- cw-compact-connected-dim1-abelian-implies-h-space: Finite connected graphs with abelian fundamental group admit H-space structures
public theorem cert5a2db9d2eaab3c6b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] [_inst3 : PreconnectedSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] [_inst5 : TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_hSpace h6
-- cw-compact-connected-dim1-homogeneous-implies-not-simply-connected: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes are not simply connected
public theorem certa8f8c0f4d0e99ec3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] [_inst5 : TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_not_simplyConnected h6
-- cw-compact-connected-dim1-implies-aspherical: Compact connected one-dimensional CW-complexes are aspherical
public theorem cert289b1eb3a2791c94 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_aspherical
-- cw-compact-connected-dim1-not-contractible-implies-not-fpp: Non-contractible compact connected one-dimensional CW-complexes lack the fixed-point property
public theorem cert7e081de1912670b8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] (h5 : ¬(ContractibleSpace X)) (h6 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty h5 h6
-- cw-compact-connected-dim1-trivial-h1-implies-contractible: Compact connected one-dimensional CW-complexes with trivial first homology are contractible
public theorem cert1928e673ae0c073f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] [_inst5 : TopologyByExample.TrivialFirstHomologySpace X] (h6 : ¬(Subsingleton X)) :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_trivialH1_contractible h6
-- cw-complex-compact-implies-locally-compact: Compact CW-complexes are locally compact
public theorem cert653782dd5c0b7f64 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_compact_locallyCompact
-- cw-complex-compact-implies-separable: Compact CW-complexes are separable
public theorem certbb6575933384a7c6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_separable
-- cw-complex-connected-finite-dimensional-not-subsingleton-implies-not-rigid: Non-subsingleton connected finite-dimensional CW-complexes are not rigid
public theorem cert06228899d0cea531 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : TopologyByExample.FiniteDimensionalSpace X] (h4 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid h4
-- cw-complex-connected-locally-compact-implies-separable: Connected locally compact CW-complexes are separable
public theorem cert249b1c52ef1f64d0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : LocallyCompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_connected_locallyCompact_separable
-- cw-complex-finite-dimensional-homogeneous-implies-strongly-locally-homogeneous: Finite-dimensional homogeneous CW-complexes are strongly locally homogeneous
public theorem cert3a44d63ab9c6d2e9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : TopologyByExample.FiniteDimensionalSpace X] [_inst3 : TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
-- cw-complex-implies-locally-connected: CW-complexes are locally connected
public theorem cert28e69509437767c5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyConnected
-- cw-complex-implies-perfectly-normal: CW-complexes are perfectly normal
public theorem cert6a74dec7c226b197 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal
-- cw-complex-implies-t2: CW-complexes are Hausdorff
public theorem certffb4910980ed9af0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2
-- cw-complex-locally-compact-implies-compact-open-homeo-group: Locally compact CW-complexes have a compact-open topological homeomorphism group
public theorem cert6a7f804631e40622 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : LocallyCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.CWComplexes.cw_locallyCompact_compactOpenHomeoGroup
-- cw-complex-omega-rothberger-implies-countable-dense-homogeneous: A space that is a CW-complex and ω-Rothberger is countable dense homogeneous
public theorem certfd5cacbf0d6a4434 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T246 _ _ hn inferInstance h2)
-- cw-complex-omega-rothberger-implies-frechet-urysohn: A space that is a CW-complex and ω-Rothberger is Fréchet–Urysohn
public theorem certef8ea9c72ad711e5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    FrechetUrysohnSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T569 _ _ inferInstance hn h2)
-- cw-complex-omega-rothberger-implies-homogeneous: A space that is a CW-complex and ω-Rothberger is homogeneous
public theorem certe398233b5bfcca0d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)
-- cw-complex-strategically-menger-implies-not-cardinality-2-to-c: A space that is a CW-complex and strategically Menger does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert6f42c895c8e536ea (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T454 _ _ hn inferInstance h2)
-- cw-complex-ultraparacompact-implies-developable: A space that is a CW-complex and ultraparacompact is developable
public theorem cert2448da07b940e21a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T733 _ _ inferInstance hn inferInstance)
-- cw-connected-abelian-pi1-fg-homology-not-subsingleton-implies-fg-pi1: Connected CW-complexes with abelian fundamental group and finitely generated homology have finitely generated fundamental group
public theorem cert4f5236ce7ef38f1a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : TopologyByExample.AbelianFundamentalGroupSpace X] [_inst4 : TopologyByExample.FinitelyGeneratedHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abPi1_fgH_not_subsingleton_fgPi1 h5
-- cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected: Connected CW-complexes with abelian fundamental group and trivial first homology are simply connected
public theorem cert602e5c2d0b6a993a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : TopologyByExample.AbelianFundamentalGroupSpace X] [_inst4 : TopologyByExample.TrivialFirstHomologySpace X] (h5 : ¬(Subsingleton X)) :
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
public theorem certd253c20647b676a8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first
-- diagonal-pseudo-intersection: A countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection
noncomputable example := @TopologyByExample.exists_infinite_forall_almostSubset
assert_standard_axioms TopologyByExample.exists_infinite_forall_almostSubset
-- diamond-implies-binary-souslin-tree: Diamond implies a normal binary Souslin tree exists
noncomputable example := @TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
assert_standard_axioms TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
-- dieudonne-complete-pseudocompact-implies-collectionwise-normal: A space that is Dieudonné complete and pseudocompact is collectionwise normal
public theorem cert55b01f807d32ee96 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T868 _ _ hn inferInstance inferInstance)
-- dieudonne-complete-pseudocompact-implies-compact: A space that is Dieudonné complete and pseudocompact is compact
public theorem cert253a601c37303589 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)
-- dieudonne-complete-pseudocompact-implies-k-lindelof: A space that is Dieudonné complete and pseudocompact is k-Lindelöf
public theorem certdc228e31a323fe1c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T728 _ _ inferInstance hn inferInstance)
-- discrete-implies-extremally-disconnected: Discrete spaces are extremally disconnected
public theorem cert79c52ce5dae69bf0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance
-- discrete-implies-metrizable: Discrete spaces are metrizable
public theorem cert465faffdf6b8c8d9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- discrete-implies-slh: Discrete spaces are strongly locally homogeneous
public theorem cert39bc531d5765c506 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_slh
-- discrete-implies-toronto: Every discrete space is Toronto
public theorem certece20c4e8c63a1c2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete
-- discrete-implies-ultrametrizable: Discrete spaces are ultrametrizable
public theorem certcc62bd82254fddd3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_discrete
-- discrete-implies-zero-dimensional: Discrete spaces are zero-dimensional
public theorem certff5eba0d272b0a59 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- discrete-lindelof-implies-k-menger: A space that is discrete and Lindelöf is k-Menger
public theorem cert997773d53df5e683 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : LindelofSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T585 _ _ inferInstance hn inferInstance)
-- dispersion-free-implies-not-has-dispersion-point: Dispersion-free spaces have no dispersion point
public theorem cert371f79032f5d7098 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬ TopologyByExample.HasDispersionPoint X) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    ‹¬ TopologyByExample.HasDispersionPoint X›
-- dispersion-point-implies-countable-dispersion-set: A dispersion point gives a countable dispersion set
public theorem cert04b8b7e0c43bbd0b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
-- dispersion-point-locally-connected-implies-locally-path-connected: Locally connected spaces with a dispersion point are locally path connected
public theorem certfce3866ef8ffb87d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] [_inst2 : LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected
-- dispersion-point-locally-connected-implies-path-connected: Locally connected spaces with a dispersion point are path connected
public theorem certe52c3e97cf18567d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] [_inst2 : LocallyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected
-- dispersion-point-totally-path-disconnected: A T₁ space that is totally disconnected after removing one point is totally path disconnected
noncomputable example := @TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
assert_standard_axioms TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
-- dyadic-implies-ccc: Dyadic spaces satisfy the countable chain condition
public theorem certcdf4ab1ac8a3bd2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CompactHausdorff.dyadic_ccc
-- dyadic-lc-implies-locally-arc-connected: A space that is dyadic and $LC$ is locally arc connected
public theorem certfe0772612ee9d138 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T637 _ _ inferInstance h2 hn)
-- dyadic-ultraparacompact-implies-totally-separated: A space that is dyadic and ultraparacompact is totally separated
public theorem cert308f9a986d461c14 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T322 _ _ inferInstance hn inferInstance)
-- eberlein-compact-weakly-contractible-implies-arc-connected: A space that is Eberlein compact and weakly contractible is arc connected
public theorem cert2cd38bde6716ab67 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T155 _ _ hn inferInstance h2)
-- embeddable-in-euclidean-space-implies-metrizable: Spaces embeddable in Euclidean space are metrizable
public theorem certc9a52a5f8fca526e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable
-- embeddable-in-euclidean-space-ultraparacompact-implies-linearly-orderable: A space that is embeddable in Euclidean space and ultraparacompact is linearly orderable
public theorem cert9c9cec3ec93eb620 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EuclideanEmbeddable X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T497 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-implies-metrizable: Subspaces of the real line are metrizable
public theorem certbb5d4326a6fda59f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.embeddableInRealLine_metrizable
-- embeddable-in-real-line-not-punctiform-implies-not-rigid: Non-punctiform spaces embeddable in the real line are not rigid
public theorem cert45a77a3396bfe65f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2
-- embeddable-in-real-line-nowhere-locally-compact-implies-strongly-zero-dimensional: A space that is embeddable in the real line and nowhere locally compact is strongly zero-dimensional
public theorem cert1d75167447fc99e9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.NowhereLocallyCompactSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T129 _ _ inferInstance inferInstance hn)
-- embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional: Nowhere locally compact subspaces of the real line are zero-dimensional
public theorem cert30ea2cd88966d5b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.NowhereLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
-- embeddable-in-real-line-tpd-implies-zero-dim: Totally path-disconnected subspaces of the real line are zero-dimensional
public theorem certb1f1d278b10774e6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional
-- embedded-arc-connected-has-isolated-point-implies-omega-menger: A space that is connected by embedded arcs and has an isolated point is ω-Menger
public theorem certb6c6c2d1da743f6e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T093 _ _ inferInstance inferInstance hn)
-- embedded-arc-connected-implies-arc-connected: Spaces connected by embedded arcs are arc connected
public theorem certff370b5e34b09243 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc
-- embedded-arc-connected-ultraparacompact-implies-cozero-complemented: A space that is connected by embedded arcs and ultraparacompact is cozero complemented
public theorem certe5a944027be3e4c0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T516 _ _ hn inferInstance inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-k1-space: A space that is connected by embedded arcs and ultraparacompact is a $k_1$-space
public theorem cert31d6471d0f16c118 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    CompactlyCoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T533 _ _ inferInstance hn inferInstance)
-- embeds-in-w-group-symmetrizable-implies-well-based: A space that embeds in a topological $W$-group and is symmetrizable is well-based
public theorem cert0a547e8133fc7eba (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbedsInWGroup X] [_inst2 : TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T551 _ _ inferInstance inferInstance hn)
-- empty-implies-subsingleton: Empty spaces have at most one point
public theorem certbc01cab4d2f66176 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IsEmpty X] :
    Subsingleton X :=
    inferInstance
-- euler-characteristic-zero-hereditarily-connected-implies-omega-rothberger: A space that has vanishing Euler characteristic and is hereditarily connected is ω-Rothberger
public theorem certb3e2c0d4737f34ed (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EulerCharacteristicZeroSpace X] [_inst2 : TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T090 _ _ inferInstance inferInstance hn)
-- extremally-disconnected-implies-basically-disconnected: Extremally disconnected spaces are basically disconnected
public theorem cert5d3724f1f3c6d2e1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected
-- f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence: Completely regular Hausdorff F-spaces have no nontrivial convergent sequence
public theorem cert4e20a6d10042c405 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FSpace X] [_inst2 : CompletelyRegularSpace X] [_inst3 : T2Space X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
-- f-space-cozero-complemented-implies-basically-disconnected: Cozero complemented F-spaces are basically disconnected
public theorem cert98bb205882d78691 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FSpace X] [_inst2 : TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected
-- finite-arc-cover-puncture-components: Finite unions of arcs meet finitely many puncture components
noncomputable example := @TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
assert_standard_axioms TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
-- finite-cantor-bendixson-rank-implies-scattered: Spaces of finite Cantor-Bendixson rank are scattered
public theorem cert62a650ecfe0a024f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace
-- finite-cantor-bendixson-rank-k-omega-3-space-implies-ultranormal: A space that has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space is ultranormal
public theorem certb59b8ba5de94f600 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T767 _ _ inferInstance h2 hn)
-- finite-cantor-bendixson-rank-sequentially-compact-implies-omega-lindelof: A space that has finite Cantor-Bendixson rank and is sequentially compact is ω-Lindelöf
public theorem certf0f6ffe01de0e9c1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] [_inst2 : SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T501 _ _ inferInstance hn inferInstance)
-- finite-implies-alexandrov: Finite spaces are Alexandrov
public theorem cert3fee607f2ac0dc03 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete
-- finite-implies-finite-homeomorphism-group: Finite spaces have a finite homeomorphism group
public theorem cert069c59566ca28018 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup
-- finite-implies-finitely-many-orbits: Finite spaces have finitely many homeomorphism orbits
public theorem certd67e5eb49fc80149 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finite_finitelyManyOrbits
-- finite-implies-locally-finite: Finite spaces are locally finite
public theorem certf2718fa727c9be6d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite
-- finite-implies-not-has-nontrivial-convergent-sequence: Finite spaces have no nontrivial convergent sequence
public theorem certacc266b064a0ff34 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence
-- finite-implies-second-countable: Finite spaces are second countable
public theorem cert1be7966d3cef1024 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    SecondCountableTopology X :=
    inferInstance
-- finite-support-kernel: A finite kernel for an uncountable family of finite sets
noncomputable example := @TopologyByExample.finiteSupportKernel
assert_standard_axioms TopologyByExample.finiteSupportKernel
-- finite-t0-homogeneous-implies-discrete: Finite T0 homogeneous spaces are discrete
public theorem cert74f03f0705f71b06 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] [_inst2 : T0Space X] [_inst3 : TopologyByExample.HomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finite_t0_homogeneous_discrete
-- finite-t0-implies-finite-cantor-bendixson-rank: Finite T₀ spaces have finite Cantor-Bendixson rank
public theorem certf9510312b9a61d5c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] [_inst2 : T0Space X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space
-- finite-t0-implies-sober: Finite T₀ spaces are sober
public theorem cert891f39f512f973f8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] [_inst2 : T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_finite_of_t0Space
-- finitely-many-open-sets-implies-noetherian: Every space with finitely many open sets is Noetherian
public theorem cert3749cd3d02a1e636 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.FiniteOpens.noetherian h1
-- first-countable-ccc-hausdorff-cardinality: First-countable ccc Hausdorff spaces have size at most the continuum
public theorem cert7205e2d2b8d97880 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst2 : FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable h2
-- first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov: Every first-countable space with no nontrivial convergent sequence is Alexandrov
public theorem cert80bff2d126294b97 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
-- first-countable-unique-sequential-limits-implies-t2: First countable spaces with unique sequential limits are Hausdorff
public theorem cert4f8af3db887c31ac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace
-- first-countable-weak-hausdorff-implies-semi-hausdorff: A space that is first countable and weak Hausdorff is semi-Hausdorff
public theorem cert84e7af9626047b18 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T258 _ _ inferInstance hn inferInstance)
-- first-factor-embeds-in-product: A space embeds in its product with a space as a horizontal slice
noncomputable example := @isEmbedding_prodMkLeft
assert_standard_axioms isEmbedding_prodMkLeft
-- fixed-point-property-implies-hfpp: The fixed-point property implies the homeomorphism fixed-point property
public theorem cert9e1b518d73f5dd84 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp
-- fixed-point-property-semilocally-contractible-implies-path-connected: A space that has the fixed-point property and is semilocally contractible is path connected
public theorem certbd4d80cc47fc6cbe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T445 _ _ inferInstance hn h2)
-- fixed-point-property-topological-manifold-implies-compact: A space that has the fixed-point property and is a topological manifold is compact
public theorem cert06dfef58dfa2dc91 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T685 _ _ hn inferInstance h2)
-- fractional-bounded-metric: Fractional compression gives an equivalent bounded metric
noncomputable example := @TopologyByExample.BoundedMetrics.fractionMetric_spec
assert_standard_axioms TopologyByExample.BoundedMetrics.fractionMetric_spec
-- fully-normal-implies-fully-t4: Fully normal spaces are fully T₄
public theorem cert9976371821808ab6 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
-- fully-normal-implies-t1: Fully normal spaces are T₁
public theorem cert514f5f4706bc0082 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1
-- fully-normal-ultraparacompact-implies-has-countable-dispersion-set: A space that is fully normal and ultraparacompact has a countable dispersion set
public theorem cert923414a961160e29 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T732 _ _ h1 hn inferInstance)
-- fully-t4-implies-countably-paracompact: Fully T₄ spaces are countably paracompact
public theorem certe6666af235660244 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.FullyT4Space.countablyParacompactSpace
-- fully-t4-implies-strongly-collectionwise-normal: Fully T₄ spaces are strongly collectionwise normal
public theorem certddfeda50ddcc6a62 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4
-- fully-t4-r0-implies-dieudonne-complete: Fully T₄ R₀ spaces are Dieudonné complete
public theorem cert92be5d43206a6665 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] [_inst2 : R0Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_fullyT4_r0
-- fully-t4-strongly-connected-implies-ultranormal: A space that is fully T₄ and strongly connected is ultranormal
public theorem certe0e69ea8c42dc8bc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] [_inst2 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T152 _ _ inferInstance inferInstance hn)
-- functionally-hausdorff-f-space-implies-sequentially-discrete: A space that is functionally Hausdorff and an F-space is sequentially discrete
public theorem certf247a1defb4cedda (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FunctionallyHausdorffSpace X] [_inst2 : TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)
-- gdelta-diagonal-t2-implies-strongly-kc: Hausdorff spaces with a $G_\delta$-diagonal are strongly KC
public theorem cert2e73f93282a735ec (X : Type u) [_inst0 : TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [_inst1 : T2Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatG.stronglyKC_of_gdelta_diagonal h1
-- gdelta-points-implies-t1: $G_\delta$ points imply the T₁ axiom
public theorem cert4088a74a4220bf84 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1
-- gdelta-points-strategically-rothberger-implies-totally-path-disconnected: A space that has $G_\delta$ points and is strategically Rothberger is totally path disconnected
public theorem certc2614f1bafd7cbbf (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T686 _ _ h1 h2 hn)
-- gdelta-space-implies-countably-metacompact: Every $G_\delta$ space is countably metacompact
public theorem cert41f9c574e2933290 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact
-- gdelta-space-implies-r0: Every $G_\delta$ space is R₀
public theorem cert4ba0b17d91d478ca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.GDeltaSpace X] :
    R0Space X :=
    TopologyByExample.GDeltaSpace.r0
-- gdelta-space-k-omega-1-space-implies-countable-spread: A space that is a $G_\delta$ space and a $k_{\omega,1}$-space has countable spread
public theorem certcd213138e10c2b6f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)
-- go-space-implies-monotonically-normal: Generalized ordered spaces are monotonically normal
public theorem cert55d0a303d5701668 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered
-- go-space-k-omega-1-space-implies-paracompact: A space that is a GO-space and a $k_{\omega,1}$-space is paracompact
public theorem certe4d70571aa8eee73 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.GeneralizedOrderedSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T126 _ _ inferInstance h2 hn)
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
public theorem cert55effa0361843b37 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst2 : T2Space X] [_inst3 : BaireSpace X] [_inst4 : TopologyByExample.NowhereLocallyCompactSpace X] [_inst5 : TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.group_baire_nowhereLocallyCompact_cds_punctiform
-- has-cofinite-topology-implies-toronto: Every space with the cofinite topology is Toronto
public theorem cert050da15cdad1c1cb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.HasCofiniteTopology.toronto
-- has-cofinite-topology-not-finite-implies-hyperconnected: Every infinite space with the cofinite topology is hyperconnected
public theorem certbac557dfee161392 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    PreirreducibleSpace X :=
    TopologyByExample.HasCofiniteTopology.hyperconnected h2
-- has-cofinite-topology-not-strongly-choquet-implies-not-open-path-components: A space that has the cofinite topology and is not strongly Choquet does not have open path components
public theorem certe98b592f57e7b28a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] (h2 : ¬(TopologyByExample.StronglyChoquetSpace X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T721 _ _ inferInstance hn h2)
-- has-cofinite-topology-ultraparacompact-implies-developable: A space that has the cofinite topology and is ultraparacompact is developable
public theorem cert241162e1a8cab68c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T818 _ _ hn inferInstance inferInstance)
-- has-cut-point-lc-implies-not-totally-path-disconnected: A space that has a cut point and is $LC$ is not totally path disconnected
public theorem cert673ce2f8fc6fee8f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCutPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T386 _ _ inferInstance h2 hn)
-- has-dispersion-point-k-omega-3-space-implies-countably-compact: A space that has a dispersion point and is a $k_{\omega,3}$-space is countably compact
public theorem cert3b83edec9705edf9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CountablyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T173 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-embedded-arc-connected: A space that has a dispersion point and is a $k_{\omega,3}$-space is connected by embedded arcs
public theorem cert53e0a878678a690c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.EmbeddedArcs.Connected X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T821 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-fixed-point-property: A space that has a dispersion point and is a $k_{\omega,3}$-space has the fixed-point property
public theorem certade13b7c524fbcd0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T280 _ _ hn inferInstance h2)
-- has-focal-point-k-omega-3-space-implies-lc: A space that has a focal point and is a $k_{\omega,3}$-space is $LC$
public theorem certa8fa6d55cbdd4b34 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T777 _ _ inferInstance h2 hn)
-- has-focal-point-k-omega-3-space-implies-locally-simply-connected: A space that has a focal point and is a $k_{\omega,3}$-space is locally simply connected
public theorem cert91a05c5a4d9ffa4a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T811 _ _ inferInstance h2 hn)
-- has-focal-point-proximal-implies-lc: A space that has a focal point and is proximal is $LC$
public theorem cert07e1ef864cd1f0a8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasFocalPoint X] [_inst2 : TopologyByExample.ProximalSpace X] :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T139 _ _ inferInstance hn inferInstance)
-- has-generic-point-implies-contractible: Every space with a generic point is contractible
public theorem cert8aed54deb0ed3ac5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible
-- has-generic-point-omega-bounded-implies-omega-lindelof: A space that has a generic point and is ω-bounded is ω-Lindelöf
public theorem cert0b30228f624e65a8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T646 _ _ inferInstance h2 hn)
-- has-generic-point-open-orbits-implies-omega-lindelof: A space that has a generic point and has open homeomorphism orbits is ω-Lindelöf
public theorem cert6651c2892e6fd021 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T857 _ _ inferInstance hn inferInstance)
-- has-generic-point-r0-implies-indiscrete: Every R₀ space with a generic point is indiscrete
public theorem certc71a04b60566716a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] [_inst2 : R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete
-- has-isolated-point-implies-not-nowhere-locally-compact: Spaces with an isolated point are not nowhere locally compact
public theorem cert53feeb0a8a041494 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasIsolatedPoint X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact
-- hemicompact-submetrizable-implies-countable-k-network: Hemicompact submetrizable spaces have a countable $k$-network
public theorem certe2cac7eab4f896b1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CompactTests.Hemicompact X] [_inst2 : TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable
-- hemicompact-zero-dimensional-implies-ultranormal: A space that is hemicompact and zero-dimensional is ultranormal
public theorem certb52c6eaa152cbcfb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CompactTests.Hemicompact X] [_inst2 : ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T298 _ _ inferInstance hn inferInstance)
-- hereditarily-collectionwise-normal-hyperconnected-implies-locally-contractible: A space that is hereditarily collectionwise normal and hyperconnected is locally contractible
public theorem cert1f8946d24a5ea5f5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X] [_inst2 : PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T346 _ _ inferInstance inferInstance hn)
-- hereditarily-collectionwise-normal-implies-completely-normal: Hereditarily collectionwise normal spaces are completely normal
public theorem cert09ea9894e2bd492f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise
-- hereditarily-connected-biconnected-implies-finite: Hereditarily connected biconnected spaces are finite
public theorem cert57f1ba372a772d78 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] [_inst2 : TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
-- hereditarily-connected-implies-completely-normal: Hereditarily connected spaces are completely normal
public theorem certedb2c697f610ef10 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace
-- hereditarily-connected-implies-locally-path-connected: Hereditarily connected spaces are locally path connected
public theorem cert3e36193eec1549bf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace
-- hereditarily-connected-implies-ultraconnected: Hereditarily connected spaces are ultraconnected
public theorem certd19f522026694e14 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace
-- hereditarily-lindelof-implies-countable-spread: Hereditarily Lindelöf spaces have countable spread
public theorem cert05022f5a407058c9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof
-- hereditarily-lindelof-k-omega-3-space-implies-gdelta-space: A space that is hereditarily Lindelöf and a $k_{\omega,3}$-space is a $G_\delta$ space
public theorem certcba339ca8a6e3090 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T311 _ _ hn inferInstance h2)
-- hereditarily-lindelof-no-nontrivial-convergent-sequence-implies-anticompact: Hereditarily Lindelöf spaces with no nontrivial convergent sequence are anticompact
public theorem cert2b55f26680891cc3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [_inst1 : HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_hereditarilyLindelofSpace h1
-- hereditarily-lindelof-ordinal-space-implies-omega-menger: A space that is hereditarily Lindelöf and an ordinal space is ω-Menger
public theorem certe44c8e856ff328fe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] [_inst2 : TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T103 _ _ inferInstance hn inferInstance)
-- hereditarily-lindelof-scattered-implies-countable: Hereditarily Lindelöf scattered spaces are countable
public theorem cert8988766b92baafb0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable
-- hereditarily-metacompact-topology-plus-one-open-subset: Making one subset of a hereditarily metacompact space open
noncomputable example := @TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
assert_standard_axioms TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
-- hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal: Hereditarily paracompact normal T₁ spaces with the countable chain condition are perfectly normal
public theorem cert28235227f3cdcc47 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst2 : NormalSpace X] [_inst3 : T1Space X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal h2
-- hereditarily-paracompact-hyperconnected-implies-noetherian: Hereditarily paracompact hyperconnected spaces are Noetherian
public theorem certbb5e1b6cf679c0bd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] [_inst2 : PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
-- hereditarily-realcompact-implies-strongly-kc: Hereditarily realcompact spaces are strongly KC
public theorem cert1b36109db8da8653 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatC.stronglyKC_of_hereditarilyRealcompact
-- hereditarily-realcompact-weakly-contractible-implies-arc-connected: A space that is hereditarily realcompact and weakly contractible is arc connected
public theorem cert6ad01458f33a48da (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyRealcompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T127 _ _ hn inferInstance h2)
-- hereditarily-separable-implies-countable-extent: Every hereditarily separable space has countable extent
public theorem cert4298eebd35532c70 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable
-- hereditarily-separable-implies-countable-spread: Hereditarily separable spaces have countable spread
public theorem cert73e9ff6ae87f1538 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable
-- homogeneous-baire-cds-not-punctiform-implies-locally-connected: Local connectedness in homogeneous Baire spaces with a countable dispersion set
public theorem certa1014b4ebcd6a31b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : RegularSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : BaireSpace X] [_inst5 : TopologyByExample.HomogeneousSpace X] [_inst6 : TopologyByExample.HasCountableDispersionSet X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_of_homogeneous_cds_not_punctiform h7
-- homogeneous-cdh-baire-not-punctiform-implies-locally-connected: Local connectedness in homogeneous countable dense homogeneous Baire spaces
public theorem cert5a2154af2afb1a47 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : SecondCountableTopology X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] [_inst4 : TopologyByExample.HomogeneousSpace X] [_inst5 : RegularSpace X] [_inst6 : BaireSpace X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_cdh_not_punctiform_locallyConnected h7
-- homogeneous-countable-homeo-implies-countable: Homogeneous spaces with a countable homeomorphism group are countable
public theorem cert998f9e7f8d716e48 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable
-- homogeneous-finite-homeo-implies-finite: Homogeneous spaces with a finite homeomorphism group are finite
public theorem cert00fba79603050704 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.homogeneous_finiteHomeo_finite
-- homogeneous-scattered-implies-discrete: Homogeneous scattered spaces are discrete
public theorem cert2809eacb11759628 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_scattered_discrete
-- homogeneous-van-douwen-d-space-implies-t1: A space that is homogeneous and a D-space in the sense of van Douwen is T₁
public theorem certd6d823a616fd2ba7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)
-- homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group: Nonempty homogeneous zero-dimensional nowhere locally compact Hausdorff spaces lack a compact-open topological homeomorphism group
public theorem cert91286230db3a880c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : TopologyByExample.HomogeneousSpace X] [_inst4 : TopologyByExample.NowhereLocallyCompactSpace X] [_inst5 : Nonempty X] :
    ¬(TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
-- hyperconnected-completely-normal-implies-hereditarily-connected: Completely normal hyperconnected spaces are hereditarily connected
public theorem cert3a6bdb2ebb77ebef (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
-- hyperconnected-implies-extremally-disconnected: Hyperconnected spaces are extremally disconnected
public theorem cert9b8115cff3c75d5c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
-- hyperconnected-implies-strongly-connected: Hyperconnected spaces are strongly connected
public theorem cert9ca843de0c3e2b12 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
-- hyperconnected-isolated-point-implies-locally-path-connected: A hyperconnected space with an isolated point is locally path connected
public theorem cert26bbae6e7b8c5f4b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : TopologyByExample.HasIsolatedPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-k-omega-3-space-implies-locally-contractible: A space that is hyperconnected and a $k_{\omega,3}$-space is locally contractible
public theorem cert15827414b9e7b2f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T823 _ _ inferInstance h2 hn)
-- indiscrete-implies-hyperconnected: Indiscrete spaces are hyperconnected
public theorem certeb8a4fc9a7850eed (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology
-- indiscrete-implies-partition-topology: Indiscrete spaces have partition topologies
public theorem certaf82d460025fbc1e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete
-- indiscrete-implies-strongly-locally-homogeneous: Every indiscrete space is strongly locally homogeneous
public theorem cert9590305283880a7b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyLocallyHomogeneous
-- indiscrete-implies-toronto: Every indiscrete space is Toronto
public theorem certb335cfc5a3ab58b5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_indiscrete
-- indiscrete-loop-blowup-completely-normal: Indiscrete loop blow-ups and completely normal
public theorem cert6055c91fdf55c2c3 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompletelyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mp h⟩
-- indiscrete-loop-blowup-connected: Indiscrete loop blow-ups and connected
public theorem certae74eb580acaffb4 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (PreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mp h⟩
-- indiscrete-t0-implies-subsingleton: Indiscrete T₀ spaces have at most one point
public theorem certd87f8911428998e3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] [_inst2 : T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance
-- indiscrete-tail-blowup-compact: Indiscrete tail blow-ups and compactness
public theorem cert800e4ecc84747f1f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompactSpace X) → (CompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-has-closed-point: Indiscrete tail blow-ups have a closed point
public theorem cert68d371803d426657 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp X))) :=
    TopologyByExample.IndiscreteTailBlowUp.hasClosedPoint
-- indiscrete-tail-blowup-path-connected: Indiscrete tail blow-ups and path connected
public theorem certfdfa3ea9dc2e2f97 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (TopologyByExample.PathPreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-second-countable: Indiscrete tail blow-ups and second countability
public theorem cert0fdc4ae020966bf5 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology X) → (SecondCountableTopology (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology (TopologyByExample.IndiscreteTailBlowUp X)) → (SecondCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.secondCountableTopology_iff.mp h⟩
-- indiscrete-tail-blowup-sequentially-compact: Indiscrete tail blow-ups and sequential compactness
public theorem cert788991b93ed2fdfb (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace X) → (SeqCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (SeqCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-sigma-compact: Indiscrete tail blow-ups and σ-compactness
public theorem certab5f64eb7aa4ea03 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace X) → (SigmaCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (SigmaCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mp h⟩
-- intersecting-arc-connected-subspaces: The union of two intersecting arc connected subspaces of a Hausdorff space is arc connected
noncomputable example := @TopologyByExample.arcConnectedSpace_union
assert_standard_axioms TopologyByExample.arcConnectedSpace_union
-- interval-attachment-dendrites: Attaching an interval to a dendrite
noncomputable example := @TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
assert_standard_axioms TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
-- interval-endpoints-countable: Only countably many points outside a set end an interval inside it
noncomputable example := @TopologyByExample.countable_setOf_notMem_Ioo_subset_left
assert_standard_axioms TopologyByExample.countable_setOf_notMem_Ioo_subset_left
-- isolated-point-implies-second-category: A space with an isolated point is of second category
public theorem cert24d27dcff92345ad (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasIsolatedPoint X] :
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
public theorem certefcbd13d4d22e87b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_1 _ _ h1 hn)
-- k-lindelof-ordinal-space-implies-fully-t4: A space that is k-Lindelöf and an ordinal space is fully T₄
public theorem cert4b222383f2776b81 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) [_inst1 : TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T558 _ _ hn h1 inferInstance)
-- k-menger-implies-k-lindelof: k-Menger spaces are k-Lindelöf
public theorem cert460e3194b1638b78 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1
-- k-menger-locally-n-euclidean-half-space-implies-hemicompact: A space that is k-Menger and locally an $n$-dimensional Euclidean half-space is hemicompact
public theorem cert8b3153eb7369b1cc (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T680 _ _ hn h1 h2)
-- k-omega-1-space-implies-k1-space: Every $k_{\omega,1}$-space is a $k_1$-space
public theorem certdf4d4721eb96f514 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1
-- k-omega-1-space-k1-hausdorff-implies-k-omega-3-space: Every $k_1$-Hausdorff $k_{\omega,1}$-space is a $k_{\omega,3}$-space
public theorem certdd5d8947b7c869db (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1
-- k-omega-1-space-kc-square-implies-semiregular: A space that is a $k_{\omega,1}$-space and has a KC square is semiregular
public theorem cert4592862c6a76c5f4 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T054 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-shrinking: A space that is a $k_{\omega,1}$-space and has a KC square is shrinking
public theorem certdb5e42ee59149258 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T764 _ _ h1 inferInstance hn)
-- k-omega-1-space-locally-countable-implies-not-cardinality-c: A space that is a $k_{\omega,1}$-space and locally countable does not have cardinality equal to $\mathfrak{c}$
public theorem cert5973239eaadea6b9 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.LocallyCountableSpace X] :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T498 _ _ hn h1 inferInstance)
-- k-omega-1-space-regular-implies-strongly-paracompact: A space that is a $k_{\omega,1}$-space and regular is strongly paracompact
public theorem cert782043b742536e10 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T723 _ _ h1 inferInstance hn)
-- k-omega-3-space-implies-k3-space: Every $k_{\omega,3}$-space is a $k_3$-space
public theorem certfb942b6791b63122 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.omega_three h1
-- k-omega-3-space-locally-pseudometrizable-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and locally pseudometrizable does not have cardinality equal to $2^{\mathfrak c}$
public theorem certc49761e535dd4171 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.LocallyPseudoMetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T871 _ _ hn h1 inferInstance)
-- k-omega-3-space-markov-rothberger-implies-hereditarily-paracompact: A space that is a $k_{\omega,3}$-space and Markov Rothberger is hereditarily paracompact
public theorem certf0b1d5acda196c4d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T128 _ _ hn h1 h2)
-- k-omega-3-space-strategically-rothberger-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and strategically Rothberger is totally path disconnected
public theorem certa87eab01341c20a3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T657 _ _ h1 h2 hn)
-- k-omega-3-space-ultraparacompact-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and ultraparacompact is totally path disconnected
public theorem certfd2485bbc3d4dd8f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T847 _ _ h1 hn inferInstance)
-- k-omega-3-space-zero-set-f-space-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and an F-space in the zero-set sense is totally path disconnected
public theorem certea691bead0087504 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T305 _ _ h1 hn inferInstance)
-- kc-square-implies-k1-hausdorff: A space that has a KC square is $k_1$-Hausdorff
public theorem cert799a1395b5be9eb6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_2 _ _ inferInstance hn)
-- kc-square-locally-one-euclidean-implies-semiregular: A space that has a KC square and is locally 1-Euclidean is semiregular
public theorem cert9aec091d65e42491 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSquare X] (h2 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T313 _ _ inferInstance h2 hn)
-- l2-coordinate-norm-convergence: Coordinate and norm convergence in real ℓ²
noncomputable example := @TopologyByExample.CompleteErdos.tendsto_of_coordinates_and_norm
assert_standard_axioms TopologyByExample.CompleteErdos.tendsto_of_coordinates_and_norm
-- lc-noncompact-zero-dim-2nd-t1-no-iso-implies-not-rigid: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces are not rigid
public theorem cert6aa8c1fa78bb8681 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [_inst2 : ZeroDimensionalSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_not_rigid h2 h6
-- lc-one-implies-semilocally-simply-connected: $LC^1$ spaces are semilocally simply connected
public theorem cert3181313a47a618b8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_one h1
-- lc-totally-disconnected-implies-proximal: A space that is $LC$ and totally disconnected is proximal
public theorem cert4d2de413d7b1004d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TotallyDisconnectedSpace X] :
    TopologyByExample.ProximalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T636 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-metacompact: A space that is $LC$ and totally path disconnected is metacompact
public theorem certc6614e3a572caa33 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T469 _ _ h1 hn inferInstance)
-- lc-totally-separated-implies-finite-dimensional: A space that is $LC$ and totally separated is finite-dimensional
public theorem cert827ac5499e3e0b9a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T819 _ _ hn h1 inferInstance)
-- lc-zero-dimensional-implies-para-lindelof: A space that is $LC$ and zero-dimensional is para-Lindelöf
public theorem cert15e967df7e225d30 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T080 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-sigma-locally-finite-k-network: A space that is $LC$ and zero-dimensional has a σ-locally finite $k$-network
public theorem cert920cdb5ba2ad0aac (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T146 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-strongly-collectionwise-normal: A space that is $LC$ and zero-dimensional is strongly collectionwise normal
public theorem cert31e4c3730542843c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T136 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-zero-set-f-space: A space that is $LC$ and zero-dimensional is an F-space in the zero-set sense
public theorem certa420abc24f741337 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T467 _ _ h1 inferInstance hn)
-- lexicographic-product-complete: A lexicographic product of two complete linear orders is complete
noncomputable example := @TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
assert_standard_axioms TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
-- limit-point-compact-perfectly-normal-t1-implies-not-cardinality-2-to-c: A space that is limit point compact and perfectly normal T₁ does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert9116f51a228d75da (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T416 _ _ hn h1 h2)
-- lindelof-implies-countable-extent: Lindelöf spaces have countable extent
public theorem cert2a50bf847695ac60 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace
-- lindelof-implies-weakly-lindelof: Lindelöf spaces are weakly Lindelöf
public theorem cert17ec74ea2062a5f5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
-- lindelof-perfectly-normal-implies-hereditarily-lindelof: Lindelöf perfectly normal spaces are hereditarily Lindelöf
public theorem certc06ecc836708b466 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] [_inst2 : PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
-- linearly-orderable-ccc-implies-hereditarily-lindelof: Linearly orderable spaces with the countable chain condition are hereditarily Lindelöf
public theorem cert50b957baba8f867f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc h1 h2
-- linearly-orderable-connected-implies-locally-connected: Connected linearly orderable spaces are locally connected
public theorem cert67d3b2bd88d6b6c0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [_inst1 : PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1
-- linearly-orderable-connected-separable-implies-second-countable: Connected separable linearly orderable spaces are second countable
public theorem certcf4200d54fd11faf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3
-- linearly-orderable-countable-tightness-implies-first-countable: Every countably tight linearly orderable space is first countable
public theorem cert8c2d018203d495ff (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [_inst1 : TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h1
-- linearly-orderable-first-category-implies-totally-separated: Linearly orderable spaces of the first category are totally separated
public theorem certa6ad66db9caefb7b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    TotallySeparatedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_isMeagre_univ (not_not.1 h2)
-- linearly-orderable-implies-abelian-fundamental-group: Every linearly orderable space has abelian fundamental groups
public theorem cert0af9859234dd45b0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1
-- linearly-orderable-implies-go-space: Every linearly orderable space is a GO-space
public theorem certa2f909afe2bc1073 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1
-- locally-compact-well-filtered-implies-baire: Locally compact well-filtered spaces are Baire
public theorem certb07977acc9a334ae (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyCompactSpace X] [_inst2 : TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered
-- locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete: Locally connected completely metrizable totally path disconnected spaces are discrete
public theorem cert6bfefac0673619cb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : LocallyConnectedSpace X] [_inst3 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
-- locally-connected-embeddable-in-real-line-implies-locally-compact: Locally connected subspaces of the real line are locally compact
public theorem cert683911e50a2c6e80 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact
-- locally-connected-implies-open-components: Locally connected spaces have open components
public theorem cert5d3deea418300839 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_local
-- locally-connected-linearly-orderable-implies-locally-compact: Locally connected linearly orderable spaces are locally compact
public theorem certff331e2a9002912a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology
-- locally-connected-zero-dimensional-implies-sigma-locally-finite-base: Locally connected zero-dimensional spaces have a σ-locally finite base
public theorem cert844703093e100ac0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase
-- locally-connected-zero-dimensional-lindelof-implies-second-countable: Locally connected zero-dimensional Lindelöf spaces are second countable
public theorem certa5b1f12a2a630303 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : LindelofSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof
-- locally-embedded-arc-connected-implies-locally-arc-connected: Spaces locally connected by embedded arcs are locally arc connected
public theorem certdb2f47aaf726a14d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Local X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc
-- locally-embedded-arc-connected-ultraparacompact-implies-hereditarily-paracompact: A space that is locally connected by embedded arcs and ultraparacompact is hereditarily paracompact
public theorem certd692d8a9b6bdc33f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Local X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T269 _ _ hn inferInstance inferInstance)
-- locally-euclidean-half-space-implies-locally-contractible: A space that is locally a Euclidean half-space is locally contractible
public theorem cert1401ad986f147aed (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)
-- locally-euclidean-implies-locally-contractible: A space that is locally Euclidean is locally contractible
public theorem cert24b7fc424516f091 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn)
-- locally-euclidean-implies-weakly-locally-compact: A space that is locally Euclidean is weakly locally compact
public theorem cert7bef5fb6aad71982 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_4 _ _ h1 hn)
-- locally-euclidean-second-countable-implies-sigma-compact: A space that is locally Euclidean and second countable is σ-compact
public theorem certfd64f6f97d574355 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [_inst1 : SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T673 _ _ h1 inferInstance hn)
-- locally-euclidean-separable-implies-countable-pi-weight: A space that is locally Euclidean and separable has countable $\pi$-weight
public theorem certef62b13f13cd4878 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [_inst1 : TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T682 _ _ hn h1 inferInstance)
-- locally-euclidean-spectral-implies-not-cardinality-2-to-c: A space that is locally Euclidean and spectral does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert765fbf8ef15fce82 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [_inst1 : SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T334 _ _ hn h1 inferInstance)
-- locally-euclidean-totally-disconnected-implies-submetacompact: A space that is locally Euclidean and totally disconnected is submetacompact
public theorem cert600ead8e7cac52c6 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [_inst1 : TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T534 _ _ h1 hn inferInstance)
-- locally-finite-implies-locally-countable: Locally finite spaces are locally countable
public theorem cert7fd5fd215d551364 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable
-- locally-finite-implies-quasi-sober: Locally finite spaces are quasi-sober
public theorem certe3ea70f612818a6e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober
-- locally-half-line-t2-implies-functionally-hausdorff: A space that is locally a Euclidean half-line and Hausdorff is functionally Hausdorff
public theorem cert2473f7bd77189fb3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [_inst1 : T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T620 _ _ hn h1 inferInstance)
-- locally-n-euclidean-half-space-markov-rothberger-implies-hereditarily-paracompact: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is hereditarily paracompact
public theorem cert71af23018f1f81cc (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T592 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-markov-rothberger-implies-k-rothberger: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is k-Rothberger
public theorem certde1934df4879e9f5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T705 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-ultraparacompact-implies-completely-regular: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is completely regular
public theorem cert2a6ad7d22f16f8a7 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T849 _ _ hn h1 inferInstance)
-- locally-n-euclidean-implies-locally-euclidean: A space that is locally n-Euclidean is locally Euclidean
public theorem certa3300fb8f661c223 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1
-- locally-one-euclidean-implies-locally-connected: A locally 1-Euclidean space is locally connected
public theorem cert145e42283c314459 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_charts h1
-- locally-one-euclidean-second-countable-implies-sigma-compact: A space that is locally 1-Euclidean and second countable is σ-compact
public theorem cert60d26067f04706a0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [_inst1 : SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T478 _ _ h1 inferInstance hn)
-- locally-orderable-implies-locally-hausdorff: Locally orderable spaces are locally Hausdorff
public theorem certe53da49732ba661e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff
-- locally-pseudometrizable-implies-r0: Locally pseudometrizable spaces are R₀
public theorem certb67e47528fa19c7d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0
-- locally-pseudometrizable-t0-implies-locally-metrizable: Locally pseudometrizable T₀ spaces are locally metrizable
public theorem cert9fc4b516dcac2d64 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyPseudoMetrizableSpace X] [_inst2 : T0Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable
-- locally-simply-connected-implies-lc-one: Locally simply connected spaces are $LC^1$
public theorem certa80112b52706cd05 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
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
public theorem cert589d03f6eb63ceec (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [_inst1 : TopologyByExample.Develop.Moore X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T060 _ _ hn h1 inferInstance)
-- markov-k-menger-zero-dimensional-implies-strongly-collectionwise-normal: A space that is Markov k-Menger and zero-dimensional is strongly collectionwise normal
public theorem cert5d91ca666c782528 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T602 _ _ h1 hn inferInstance)
-- markov-k-rothberger-implies-markov-k-menger: Markov k-Rothberger spaces are Markov k-Menger
public theorem cert91aa9b5553d0b65d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- markov-menger-implies-sigma-relatively-compact: Markov Menger spaces are σ-relatively compact
public theorem certd02ed6f67eaecfcd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_markov h1
-- markov-rothberger-implies-strategically-rothberger: Markov Rothberger spaces are strategically Rothberger
public theorem certecc0218ba12a45c1 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
-- martins-axiom-aleph-one-implies-no-souslin-tree: Martin’s axiom at $\aleph_1$ excludes normal binary Souslin trees
noncomputable example := @TopologyByExample.SetTheory.not_existsBinarySouslinTree_of_maAlephOne
assert_standard_axioms TopologyByExample.SetTheory.not_existsBinarySouslinTree_of_maAlephOne
-- metacompact-implies-countably-metacompact: Metacompact implies countably metacompact
public theorem certa80d1f24db06a137 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
-- metacompact-implies-meta-lindelof: Metacompact spaces are meta-Lindelöf
public theorem certb6a4bfa3b480b836 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact
-- metric-products-normality-criterion: Stone's normality criterion for products of metrizable spaces
noncomputable example := @TopologyByExample.normalSpace_pi_iff_countable_noncompact
assert_standard_axioms TopologyByExample.normalSpace_pi_iff_countable_noncompact
-- metrizable-implies-developable: Metrizable spaces are developable
public theorem cert931b14b2362b11d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.metric
-- metrizable-implies-locally-metrizable: Metrizable spaces are locally metrizable
public theorem cert2b4f3374f7b2acfe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable
-- metrizable-implies-pseudometrizable: Metrizable spaces are pseudometrizable
public theorem certcc7e5c6766f466af (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance
-- metrizable-strategically-menger-implies-sigma-compact: A space that is metrizable and strategically Menger is σ-compact
public theorem cert7e8ab3813fcb8d28 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T016 _ _ inferInstance hn h2)
-- metrizable-strategically-rothberger-implies-sigma-compact: A space that is metrizable and strategically Rothberger is σ-compact
public theorem cert17371a2ccae77c2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T676 _ _ inferInstance hn h2)
-- metrizable-strategically-rothberger-implies-totally-path-disconnected: A space that is metrizable and strategically Rothberger is totally path disconnected
public theorem cert8c9271994eb3344e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn)
-- metrizable-weakly-locally-compact-implies-completely-metrizable: Weakly locally compact metrizable spaces are completely metrizable
public theorem certd1c801131995adcc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
-- misra-sparse-limit-disconnected: Disconnectedness of the sparse Misra attachment limit
noncomputable example := @TopologyByExample.MisraSparse.not_connectedSpace
assert_standard_axioms TopologyByExample.MisraSparse.not_connectedSpace
-- monotone-inverse-limit-projection-fibers: Connected fibres of monotone inverse-limit projections
noncomputable example := @TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
assert_standard_axioms TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
-- monotonically-normal-implies-t1: Monotonically normal spaces are T₁
public theorem certb8907e01f444c72e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal
-- moore-space-implies-developable: Moore spaces are developable
public theorem cert20197a42055ff27c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable
-- moore-space-omega-rothberger-implies-totally-path-disconnected: A space that is a Moore space and ω-Rothberger is totally path disconnected
public theorem certa8001f0d41000e6a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Moore X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T507 _ _ inferInstance h2 hn)
-- morita-conjecture-mb: Morita's conjecture M(b)
noncomputable example := @TopologyByExample.OpenProblemTheorems.morita_M_b
assert_standard_axioms TopologyByExample.OpenProblemTheorems.morita_M_b
-- morita-conjecture-mc: Morita's conjecture M(c)
noncomputable example := @TopologyByExample.OpenProblemTheorems.morita_M_c
assert_standard_axioms TopologyByExample.OpenProblemTheorems.morita_M_c
-- multiplying-a-point-in-a-subspace-of-the-line-obstructs-arcs: Multiplying a point in a space with a continuous injection into the line obstructs arc connectedness
noncomputable example := @TopologyByExample.WithOrigins.not_arcConnectedSpace
assert_standard_axioms TopologyByExample.WithOrigins.not_arcConnectedSpace
-- noetherian-alexandrov-d-space-implies-finite: Noetherian Alexandrov $d$-spaces are finite
public theorem cert70a3162a3da2c80b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : AlexandrovDiscrete X] [_inst3 : TopologyByExample.DSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_alexandrov_of_dSpace
-- noetherian-implies-ccc: Every Noetherian space satisfies the countable chain condition
public theorem certe7ef469c790e027e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian
-- noetherian-implies-coherent: Noetherian spaces are coherent
public theorem certfa6fa3f8c0c21a71 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_noetherianSpace
-- noetherian-quasi-sober-implies-separable: Noetherian quasi-sober spaces are separable
public theorem certc5091dfbc7954638 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : QuasiSober X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.noetherian_quasiSober_separable
-- noetherian-sober-first-countable-implies-countable: Noetherian sober first-countable spaces are countable
public theorem cert2dfb2cd5894497f7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : TopologyByExample.SoberSpace X] [_inst3 : FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_sober_of_firstCountable
-- nonempty-subsingleton-implies-admits-topological-group-structure: Every one-point space admits a topological group structure
public theorem certe362a7c4ec4df570 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_admitsTopologicalGroupStructure
-- nonempty-subsingleton-implies-contractible: Every one-point space is contractible
public theorem certf6199f1255c9458e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible
-- nonempty-subsingleton-implies-has-isolated-point: Every one-point space has an isolated point
public theorem cert8bc60c870cfbfd8b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint
-- normal-f-space-implies-zero-set-f-space: Normal F-spaces are F-spaces in the zero-set sense
public theorem certdbd41745ce921ae3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : TopologyByExample.FSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.normal_fSpace_zeroSetF
-- normal-hausdorff-implies-t2: Every space that is normal Hausdorff is Hausdorff
public theorem certd1e308b3610f558b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1
-- normal-less-than-continuum-implies-dim-at-most-one: Normal spaces smaller than the continuum have dimension at most one
public theorem certfe4b07a521d0fd35 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_small h2
-- normal-strongly-zero-dimensional-implies-ultranormal: Normal strongly zero-dimensional spaces are ultranormal
public theorem cert2621a1693a8805b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong
-- normality-countable-clopen-envelopes: Normality from countable clopen envelopes
noncomputable example := @TopologyByExample.normalSpace_of_countable_clopen_envelopes
assert_standard_axioms TopologyByExample.normalSpace_of_countable_clopen_envelopes
-- not-at-least-four-points-zero-dimensional-implies-ultranormal: A space that has fewer than four points and is zero-dimensional is ultranormal
public theorem cert78a5ff72c4e39923 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T743 _ _ h1 hn inferInstance)
-- not-bihomogeneous-stonean-implies-not-weakly-locally-simply-connected: A space that is not bihomogeneous and is Stonean is not weakly locally simply connected
public theorem cert4c64de4e019d7b05 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T659 _ _ h1 h2 hn)
-- not-d-space-not-dispersion-free-implies-omega-menger: A space that is not a $d$-space and has a dispersion point is ω-Menger
public theorem cert63e784f9d75eac25 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T228 _ _ h1 h2 hn)
-- not-dispersion-free-topological-manifold-with-boundary-implies-pseudocompact: A space that has a dispersion point and is a topological manifold with boundary is pseudocompact
public theorem cert16e40282c5040743 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T842 _ _ h1 hn h2)
-- not-h-space-hereditarily-connected-implies-strategically-k-menger: A space that does not admit an H-space structure and is hereditarily connected is strategically k-Menger
public theorem cert51b197d17b7230e0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.AdmitsHSpaceStructure X)) [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T226 _ _ h1 inferInstance hn)
-- not-has-nontrivial-convergent-sequence-implies-alpha-1: Spaces without nontrivial convergent sequences have property $\alpha_{1}$
public theorem certbec8dcb2d598b7b8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1
-- not-strongly-connected-weakly-contractible-implies-at-least-three-points: A space that is not strongly connected and is weakly contractible has at least three points
public theorem cert0fb535fa84c39fc3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.StronglyConnectedSpace X)) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    3 ≤ Cardinal.mk X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T210 _ _ hn h1 h2)
-- not-t1-biconnected-not-dispersion-locally-connected-implies-completely-normal: Non-T₁ biconnected locally connected spaces without a dispersion point are completely normal
public theorem certa629b3cf4191aabd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(T1Space X)) [_inst1 : TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [_inst2 : LocallyConnectedSpace X] :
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
public theorem certdb6484f59dcb5366 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [_inst1 : TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T399 _ _ hn h1 inferInstance)
-- omega-rothberger-ordinal-space-implies-van-douwen-d-space: A space that is ω-Rothberger and an ordinal space is a D-space in the sense of van Douwen
public theorem cert103a1a7aa408c1f3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [_inst1 : TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T235 _ _ h1 inferInstance hn)
-- omega-rothberger-sigma-connected-implies-strongly-connected: A space that is ω-Rothberger and σ-connected is strongly connected
public theorem certe07a71e205883853 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [_inst1 : TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T225 _ _ h1 inferInstance hn)
-- omega-rothberger-topological-manifold-implies-scott: A space that is ω-Rothberger and a topological manifold has the Scott topology
public theorem cert6030f7dddb5cfb5f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T608 _ _ h1 hn h2)
-- omega-rothberger-topological-manifold-with-boundary-implies-c-space: A space that is ω-Rothberger and a topological manifold with boundary is a $C$-space
public theorem cert9113cd51276a6595 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T629 _ _ hn h1 h2)
-- one-point-compactification-baire: One-point compactification preserves being a Baire space
public theorem cert607c323c2e92c3fe (X : Type u) [_inst0 : TopologicalSpace X] :
    ((BaireSpace X) → (BaireSpace (OnePoint X))) :=
    TopologyByExample.onePoint_baireSpace
-- one-point-compactification-cardinality-aleph-one: One-point compactification preserves cardinality $\aleph_1$
public theorem certbcbe115f53ecc008 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk (OnePoint X) = Cardinal.aleph 1 :=
    TopologyByExample.CardinalityAlephOne.onePoint h1
-- one-point-compactification-cardinality-at-most-c: One-point compactification preserves and reflects cardinality at most continuum
public theorem certadb30588f923f4ca (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff
-- one-point-compactification-cardinality-less-than-c: One-point compactifications and cardinality less than $\mathfrak{c}$
public theorem cert5ebae9a3ecf8a44a (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_onePoint_iff
-- one-point-compactification-compact: A one-point compactification is compact
public theorem certd2d781688410de8a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
    inferInstance
-- one-point-compactification-conditionally-complete-order: The one-point compactification of a conditionally complete linear order with a least element is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
-- one-point-compactification-contains-beta-nat: One-point compactification preserves containing a copy of βℕ
public theorem certca4a8dc547b31471 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (OnePoint X) :=
    TopologyByExample.CompactHausdorff.onePoint_containsBetaNat_of_arg
-- one-point-compactification-extremally-disconnected: If a one-point compactification is extremally disconnected, so is the space
public theorem cert2f07f3c9a5e589c6 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ExtremallyDisconnected (OnePoint X)) → (ExtremallyDisconnected X)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_onePoint
-- one-point-compactification-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and the one-point compactification
public theorem cert712e00faccbe8c20 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (OnePoint X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.onePoint_finiteRank_iff
-- one-point-compactification-first-countable: If a one-point compactification is first countable, so is the space
public theorem cert8836a11ba9e43c7d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((FirstCountableTopology (OnePoint X)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_onePoint
-- one-point-compactification-frechet-urysohn-reflection: One-point compactification reflects Fréchet–Urysohn
public theorem certd59fd218411f442d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((FrechetUrysohnSpace (OnePoint X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_frechetUrysohn_reflection
-- one-point-compactification-has-nontrivial-convergent-sequence: One-point compactification preserves nontrivial convergent sequences
public theorem certba9ecf5a80bd190a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasNontrivialConvergentSequence X] :
    TopologyByExample.HasNontrivialConvergentSequence (OnePoint X) :=
    TopologyByExample.CompactHausdorff.onePoint_hasNontrivialConvergentSequence_of_arg
-- one-point-compactification-locally-connected-criterion: The one-point compactification of a locally connected space is locally connected if the new point has connected neighbourhoods
noncomputable example := @TopologyByExample.locallyConnectedSpace_onePoint
assert_standard_axioms TopologyByExample.locallyConnectedSpace_onePoint
-- one-point-compactification-locally-connected: If a one-point compactification is locally connected, so is the space
public theorem cert56b6322ba96552af (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint
-- one-point-compactification-perfectly-normal: If a one-point compactification is perfectly normal, so is the space
public theorem certa0d79b9bdfd44cc4 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint
-- one-point-compactification-regular-iff: The one-point compactification of a T₁ space is regular iff the space is Hausdorff and weakly locally compact
public theorem cert32d173e205a8e565 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T1Space X) → (RegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (RegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (RegularSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.regularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-regular: If a one-point compactification is regular, so is the space
public theorem certa248bedf7bde184a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((RegularSpace (OnePoint X)) → (RegularSpace X)) :=
    fun _ ↦ TopologyByExample.regularSpace_of_onePoint
-- one-point-compactification-sequentially-compact: The one-point compactification of a sequentially compact space is sequentially compact
public theorem certb2bc274524ffc88c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SeqCompactSpace X] :
    SeqCompactSpace (OnePoint X) :=
    TopologyByExample.seqCompactSpace_onePoint
-- one-point-compactification-torsion-homeomorphism-group: The torsion property of the homeomorphism group descends from the one-point compactification
public theorem certa30c779f6f2da506 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (OnePoint X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).torsion
-- one-point-compactification-totally-separated: If a one-point compactification is totally separated, so is the space
public theorem cert00296f55f0b364bd (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
    fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint
-- one-point-compactification-zero-dimensional-weakly-locally-compact: The one-point compactification of a zero-dimensional, weakly locally compact space is zero-dimensional
public theorem cert844d1856d165a7c6 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
    fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint
-- open-cell-compact-engulfing: Compact engulfing in nested open cells
noncomputable example := @TopologyByExample.BrownMonotone.exists_engulfing
assert_standard_axioms TopologyByExample.BrownMonotone.exists_engulfing
-- open-components-implies-connected-quasicomponents: Spaces with open components have connected quasicomponents
public theorem certf5da38d6992ca8fe (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_openComponents h1
-- open-components-stone-space-implies-cardinality-at-most-2-to-c: A space that has open components and is a Stone space has cardinality at most $2^{\mathfrak{c}}$
public theorem cert55e33cc22512c232 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T402 _ _ hn h1 h2)
-- open-components-stone-space-implies-torsion-homeomorphism-group: A space that has open components and is a Stone space has a torsion homeomorphism group
public theorem cert4a65272c374767ee (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T369 _ _ h1 h2 hn)
-- open-components-totally-separated-implies-locally-compact: A space that has open components and is totally separated is locally compact
public theorem certc7d0c2abfa1f4509 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T869 _ _ hn h1 inferInstance)
-- open-extension-biconnected-reflection: Biconnectedness descends from the open extension of a connected space
public theorem cert38ab640bffa40f5b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PreconnectedSpace X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.BiconnectedSpace X)) :=
    fun _ _ ↦ TopologyByExample.OpenExtension.biconnectedSpace_of_openExtension
-- open-extension-c-space: An open extension is $C$-space iff the space is
public theorem cert7f77f9b3deb57442 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CSpace X) :=
    TopologyByExample.OpenExtension.cSpace_iff
-- open-extension-cardinality-c: An open extension has cardinality $\mathfrak{c}$ iff the original space does
public theorem cert8ee2df22772e5ca8 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.OpenExtension X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_openExtension_iff
-- open-extension-completely-normal: An open extension is completely normal iff the space is
public theorem cert63417e5feb160272 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.OpenExtension X)) ↔ (CompletelyNormalSpace X) :=
    TopologyByExample.OpenExtension.completelyNormalSpace_iff
-- open-extension-connected: An open extension is connected
public theorem certaec1220428d1751a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.preconnectedSpace
-- open-extension-contractible: Every open extension is contractible
public theorem cert4203904d6ea39cb9 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.GapTransfers.contractibleSpace_openExtension
-- open-extension-countable-dimensional: Countable dimension of the open extension
public theorem certd514941fc08e49bc (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.OpenExtension.countableDimensional_iff
-- open-extension-countable-k-network: The open extension of a space with a countable k-network has a countable k-network
public theorem certd62c531bc0ec4d52 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableKNetwork (TopologyByExample.OpenExtension X) :=
    TopologyByExample.SatX3.countableKNetwork_openExtension
-- open-extension-countable-pi-weight: An open extension has countable π-weight iff the space does
public theorem cert85d3d4b72ab39a54 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountablePiWeight X) :=
    TopologyByExample.SatX3.countablePiWeight_openExtension_iff
-- open-extension-countable-tightness: Countable tightness and open extensions
public theorem cert0a76816a0cf60696 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.OpenExtension.tightness_iff
-- open-extension-countable: An open extension is countable iff the space is
public theorem certda4a88a90412b52d (X : Type u) [_inst0 : TopologicalSpace X] :
    (Countable (TopologyByExample.OpenExtension X)) ↔ (Countable X) :=
    TopologyByExample.OpenExtension.countable_iff
-- open-extension-dispersion-point: The open extension has a dispersion point iff the space is totally disconnected
public theorem certd8f3fcb3a08e7e88 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X)) → (TotallyDisconnectedSpace X)) :=
    ⟨TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr, TopologyByExample.OpenExtension.hasDispersionPoint_iff.mp⟩
-- open-extension-frechet-urysohn: The Fréchet–Urysohn property and open extensions
public theorem cert7de01138ceb8c931 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.frechet
-- open-extension-has-focal-point: An open extension has a focal point
public theorem cert0aa246ef0871fced (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasFocalPoint (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.hasFocalPoint
-- open-extension-hereditarily-paracompact-reflection: Hereditary paracompactness and open extensions
public theorem certc42c891ba5db8835 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.OpenExtension.paracompact_reflect
-- open-extension-hereditarily-paracompact: An open extension preserves hereditary paracompactness
public theorem cert24a89d519f91826f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_hereditarilyParacompactSpace
-- open-extension-nonconstant-path-arc-connected: Arc connectedness with a nonconstant path passes to the open extension
public theorem certf2e6a1b165092eb6 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ by
  by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.OpenExtension.arcConnectedSpace_of_not_totallyPathDisconnected h)
-- open-extension-not-closed-discrete-continuum: Open extensions have no closed discrete subset of cardinality $\mathfrak{c}$
public theorem certec3dec9550ef4542 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∃ s : Set (TopologyByExample.OpenExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → False) :=
    TopologyByExample.GapTransfers.not_closedDiscreteContinuum_openExtension
-- open-extension-not-completely-metrizable: The open extension of a nonempty space is not completely metrizable
public theorem cert248d3dec93df2742 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_isCompletelyMetrizableSpace
-- open-extension-not-semiregular: The open extension of a nonempty hyperconnected space is not semiregular
public theorem cert4515d020fd6c9c2e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((PreirreducibleSpace X) → (TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun _ ↦ TopologyByExample.OpenExtension.not_semiregularSpace
-- open-extension-not-zero-dimensional: The open extension of a nonempty space is not zero-dimensional
public theorem cert9d31f822d72c8d73 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_zeroDimensionalSpace
-- open-extension-paracompact: An open extension is paracompact
public theorem cert79faafc8a23f70f2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.paracompactSpace
-- open-extension-path-connected: An open extension is path connected
public theorem cert26017c327292dc05 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.pathPreconnectedSpace
-- open-extension-scattered: An open extension is scattered iff the space is
public theorem cert6f60a45f5b80691e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.OpenExtension.scatteredSpace_iff
-- open-extension-second-category: The open extension of a nonempty space is of second category iff the space is
public theorem certa976e09e35ea6235 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    (¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X))) ↔ (¬ IsMeagre (Set.univ : Set X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ_iff

public theorem cert34ad72832930107b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ h1
-- open-extension-weakly-locally-compact: An open extension is weakly locally compact
public theorem cert7dd4f4208112fad1 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.weaklyLocallyCompactSpace
-- open-orbits-abelian-compact-open-homeo-group-implies-r0: Open orbits and an abelian compact-open topological homeomorphism group imply R₀
public theorem cert23e2ef35019cd6d0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.OpenOrbitsSpace X] [_inst2 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst3 : TopologyByExample.CompactOpenHomeoGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup
-- open-orbits-compact-implies-finitely-many-orbits: Compact spaces with open homeomorphism orbits have finitely many orbits
public theorem certda7d6016268f6622 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.OpenOrbitsSpace X] [_inst2 : CompactSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_compact_finitelyManyOrbits
-- open-orbits-rigid-implies-subsingleton: Rigid spaces with open homeomorphism orbits have at most one point
public theorem certb92dc6aa8d3377bf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.OpenOrbitsSpace X] [_inst2 : TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.openOrbits_rigid_subsingleton
-- open-orbits-zero-dimensional-implies-strongly-locally-homogeneous: Zero-dimensional spaces with open homeomorphism orbits are strongly locally homogeneous
public theorem certf3898df03c4161a2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_zeroDimensional_slh
-- open-path-components-connected-implies-path-connected: A space that has open path components and is connected is path connected
public theorem cert363e9d8c26e0d873 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)
-- open-path-components-implies-open-components: Spaces with open path components have open components
public theorem cert51f211bad6324c6e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1
-- open-path-components-punctiform-implies-regular-hausdorff: A space that has open path components and is punctiform is regular Hausdorff
public theorem cert8470d03b21f79e5f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.PunctiformSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T875 _ _ h1 inferInstance hn)
-- open-path-components-sequentially-discrete-implies-k1-hausdorff: A space that has open path components and is sequentially discrete is $k_1$-Hausdorff
public theorem cert33e31076a6861529 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T839 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-meta-lindelof: A space that has open path components and is sequentially discrete is meta-Lindelöf
public theorem cert5614f603d571f292 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T375 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-open-orbits: A space that has open path components and is sequentially discrete has open homeomorphism orbits
public theorem cert3d79ab77511f0edf (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T428 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-strongly-choquet: A space that has open path components and is sequentially discrete is strongly Choquet
public theorem cert786731ca615611ad (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T555 _ _ h1 inferInstance hn)
-- open-path-components-sequentially-discrete-implies-weakly-locally-compact: A space that has open path components and is sequentially discrete is weakly locally compact
public theorem cert8aceefbf56c4b9e9 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T460 _ _ h1 inferInstance hn)
-- open-path-components-stone-space-implies-cozero-complemented: A space that has open path components and is a Stone space is cozero complemented
public theorem cert701879371464753e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T731 _ _ hn h1 h2)
-- open-path-components-totally-separated-implies-cozero-complemented: A space that has open path components and is totally separated is cozero complemented
public theorem certb5772cdfdf134f97 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T184 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-finite-dimensional: A space that has open path components and is totally separated is finite-dimensional
public theorem certa5cb04c05d4a5b67 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T557 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-strongly-choquet: A space that has open path components and is totally separated is strongly Choquet
public theorem cert8f65849194380190 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T231 _ _ h1 hn inferInstance)
-- open-path-components-totally-separated-implies-toronto: A space that has open path components and is totally separated is Toronto
public theorem cert16bde4b637c4ea41 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T377 _ _ h1 hn inferInstance)
-- open-sets-meet-locally-connected: Hyperconnected spaces are locally connected
public theorem cert3c644adf57a8f598 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace
-- open-subsets-peano-continua-locally-arc-connected: Open subsets of Peano continua are locally arc connected
noncomputable example := @TopologyByExample.Peano.locallyArcConnectedSpace_open
assert_standard_axioms TopologyByExample.Peano.locallyArcConnectedSpace_open
-- p-space-sequentially-compact-finite: Sequentially compact T1 P-spaces are finite
noncomputable example := @TopologyByExample.PSpace.finite_of_seqCompactSpace
assert_standard_axioms TopologyByExample.PSpace.finite_of_seqCompactSpace
-- p-space-sequentially-discrete: T1 P-spaces are sequentially discrete
public theorem certcaf8da4e76c2188e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.PSpace.sequentiallyDiscreteSpace
-- p-space-t1-implies-anticompact: T₁ P-spaces are anticompact
public theorem cert63905a2fa8b34650 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : T1Space X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.anticompactSpace_of_pSpace_of_t1Space
-- paracompact-countable-chain-condition-implies-lindelof: Paracompact spaces satisfying the countable chain condition are Lindelöf
public theorem cert7925b07b357fadcf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2
-- paracompact-countably-compact-implies-compact: Countably compact paracompact spaces are compact
public theorem cert9c36af433241b6a7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace
-- paracompact-implies-countably-paracompact: Paracompact spaces are countably paracompact
public theorem cert4e42c4431516e352 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- paracompact-implies-para-lindelof: Paracompact spaces are para-Lindelöf
public theorem certf6c7aa7a0ecbef23 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact
-- paracompact-scattered-dispersion-point-implies-compact: Paracompact scattered spaces with a dispersion point are compact
public theorem certecdf13043c00aa9e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] [_inst3 : TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint
-- path-connected-finite-torsion-free-pi1-implies-simply-connected: Nonempty path-connected spaces with finite torsion-free fundamental group are simply connected
public theorem cert1671ec6e951922c8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PathPreconnectedSpace X] [_inst2 : TopologyByExample.FiniteFundamentalGroupSpace X] [_inst3 : TopologyByExample.TorsionFreeFundamentalGroupSpace X] [_inst4 : Nonempty X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected
-- path-connected-h-space-implies-abelian-fundamental-group: Path-connected H-spaces have abelian fundamental group
public theorem cert9390585dd7a4adf2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PathPreconnectedSpace X] [_inst2 : TopologyByExample.AdmitsHSpaceStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
-- path-connected-linearly-orderable-implies-first-countable: Path connected linearly orderable spaces are first countable
public theorem certf83e1b00c987008d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology
-- pathless-cone-compact: Uniform cones with lexicographic height and compactness
public theorem cert28a33b7fdb46fcd1 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CompactSpace (TopologyByExample.PathlessCone X)) ↔ (CompactSpace X) :=
    TopologyByExample.PathlessCone.compactSpace_iff
-- pathless-cone-countably-metacompact: Uniform cones with lexicographic height preserve countable metacompactness
public theorem certebd89f5e1f809d70 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone X))) :=
    fun _ ↦ TopologyByExample.PathlessCone.countablyMetacompactSpace
-- pathless-cone-first-countable-reflection: First countability of a lexicographic cone passes to its original space
public theorem cert27ead24265a46d3d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.PathlessCone X)) → (FirstCountableTopology X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.firstCountableTopology_of
-- pathless-cone-has-closed-point: Pathless cones have a closed point
public theorem certaf7a00149412cb7a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone X))) :=
    TopologyByExample.hasClosedPoint_pathlessCone
-- pathless-cone-not-biconnected: Uniform lexicographic cones over nonempty Hausdorff spaces are not biconnected
public theorem certb987e6a529ad6d00 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((T2Space X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone X)) → False) :=
    fun h hb ↦ by let := h; exact TopologyByExample.PathlessCone.not_biconnectedSpace hb
-- pathless-cone-paths: Uniform cones with lexicographic height preserve total path disconnectedness
public theorem cert079d7a986856d194 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone X) :=
    inferInstance
-- pathless-cone-perfectly-normal-reflection: Perfectly normal uniform cones with lexicographic height have perfectly normal bases
public theorem certf5d574b06842bfa4 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.PathlessCone X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.PathlessCone.perfectlyNormalSpace_of
-- pathless-cone-weakly-locally-compact-reflection: A weakly locally compact lexicographic cone has a compact original space
public theorem cert9a3ce8a05c8d1139 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone X)) → (CompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.compactSpace_of_weaklyLocallyCompactSpace
-- perfectly-normal-implies-cozero-complemented: Perfectly normal spaces are cozero complemented
public theorem cert596bded7fdcaeaa8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented
-- pfa-tower-sequential: Countably tight locally compact Hausdorff spaces are sequential under PFA and the tower hypothesis
public theorem certadd55f7cfe285a9b (a1 : TopologyByExample.SetTheory.PFA) (a2 : TopologyByExample.towerNumber = Cardinal.continuum) (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : LocallyCompactSpace X] [_inst3 : TopologyByExample.CountablyTightSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact a1 a2
-- plane-obstructs-local-orderability: A continuous injection from the plane obstructs local orderability
noncomputable example := @TopologyByExample.LocallyOrderableSpace.not_of_plane
assert_standard_axioms TopologyByExample.LocallyOrderableSpace.not_of_plane
-- plane-open-separation-continuum: A continuum outside two disjoint plane opens
noncomputable example := @TopologyByExample.PlaneRectangle.exists_compact_connected_outside
assert_standard_axioms TopologyByExample.PlaneRectangle.exists_compact_connected_outside
-- pointwise-function-space-functionally-hausdorff: The pointwise function space with a functionally Hausdorff target is functionally Hausdorff
public theorem cert34563d877fde9bdb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.FunctionallyHausdorffSpace Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.functionallyHausdorffSpace
-- pointwise-function-space-hfpp-reflects: The homeomorphism fixed-point property passes from a pointwise function space to its target
public theorem cert78ec32c1d5683497 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectHFPP
-- pointwise-function-space-reflects-completely-regular: A completely regular pointwise function space on a nonempty domain has a completely regular target
public theorem cert82b341b3d7f79d6e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (CompletelyRegularSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectCompletelyRegularSpace
-- pointwise-function-space-reflects-core-compact: A core-compact pointwise function space on a nonempty domain has a core-compact target
public theorem cert6d0bdab89331229e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((TopologyByExample.CoreCompactSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.CoreCompactSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectCoreCompactSpace
-- pointwise-function-space-t0: Pointwise function space into a $T_0$ space is $T_0$
public theorem certd3b91dcf22d43477 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((T0Space Y) → (T0Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t0Space
-- polish-cdh-cds-locally-connected-implies-locally-compact: Local compactness of locally connected Polish CDH spaces with a countable dispersion set
public theorem cert6e28b1a778be23b4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] [_inst4 : TopologyByExample.HasCountableDispersionSet X] [_inst5 : LocallyConnectedSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_polish_cdh_cds_locallyConnected
-- polish-cdh-cds-totally-path-disconnected-implies-punctiform: Punctiformity in totally path disconnected Polish CDH spaces with a countable dispersion set
public theorem certa18d756cf7de5c38 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] [_inst4 : TopologyByExample.HasCountableDispersionSet X] [_inst5 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_cds_tpd
-- polish-implies-completely-metrizable: Every space that is Polish is completely metrizable
public theorem certa0c8c097b077ea2a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1
-- polish-implies-separable: Every space that is Polish is separable
public theorem cert80947e38b963efae (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1
-- polish-locally-compact-locally-connected-noncompact-implies-not-fpp: Noncompact locally compact locally connected Polish spaces lack the fixed-point property
public theorem cert738e0304d805909a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : LocallyCompactSpace X] [_inst4 : LocallyConnectedSpace X] (h5 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact h5
-- preconnected-between-closure: A set between a preconnected set and its closure is preconnected
noncomputable example := @IsPreconnected.subset_closure
assert_standard_axioms IsPreconnected.subset_closure
-- product-abelian-homeo-reflects: Product of nonempty spaces reflects abelian homeomorphism group
public theorem certe3fc544d3182b099 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).2)⟩
-- product-acyclic-contractible-factor: Multiplying by a contractible space preserves and reflects acyclicity
public theorem certaea4da3f8ffb9e9b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace X) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace Y) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-acyclic-reflects: Nonempty products reflect acyclicity
public theorem cert88f49b01a7a4e6f4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    TopologyByExample.CWComplexes.prod_acyclic_reflect
-- product-admits-topological-group-structure: A product of spaces admitting group structures admits a group structure
public theorem cert73ad06d597de18ff (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst3 : TopologyByExample.AdmitsTopologicalGroupStructure Y] :
    TopologyByExample.AdmitsTopologicalGroupStructure (X × Y) :=
    TopologyByExample.PolishSpaces.prod_admitsTopologicalGroupStructure
-- product-alexandrov: A product of two nonempty spaces is Alexandrov iff both factors are
public theorem cert13327e69ae60e82e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (AlexandrovDiscrete (X × Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
    TopologyByExample.alexandrovDiscrete_prod_iff

public theorem certdedeb9cf0a4a76fa (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : AlexandrovDiscrete X] [_inst3 : AlexandrovDiscrete Y] :
    AlexandrovDiscrete (X × Y) :=
    inferInstance
-- product-cardinality-c-left-smaller-other: A smaller nonempty factor preserves continuum cardinality in the product (left)
public theorem cert75d65c5bd1bc0568 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.prod_left_less
-- product-cardinality-less-than-c-reflects: Nonempty products reflect cardinality less than $\mathfrak{c}$
public theorem cert0b2f543eb3d6576a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (Cardinal.mk (X × Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_prod_iff
-- product-compact-perfectly-normal-second-countable-first: Compact perfectly normal products with a second-countable first factor
public theorem certe55c4dc6fee4411c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (PerfectlyNormalSpace X) → (CompactSpace Y) → (T2Space Y) → (PerfectlyNormalSpace Y) → (SecondCountableTopology X) → (PerfectlyNormalSpace (X × Y))) :=
    fun _ _ _ _ _ _ _ ↦ TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
-- product-completely-metrizable: A product of two nonempty spaces is completely metrizable iff both factors are
public theorem cert7e21365bfff33fb3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X × Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.isCompletelyMetrizableSpace_prod_iff

public theorem cert262b0ed114f37b62 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst3 : TopologicalSpace.IsCompletelyMetrizableSpace Y] :
    TopologicalSpace.IsCompletelyMetrizableSpace (X × Y) :=
    inferInstance
-- product-completely-regular: A product of two nonempty spaces is completely regular iff both factors are
public theorem cert58afd06e5b13f736 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_prod_iff

public theorem cert6c7526a9598641de (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : CompletelyRegularSpace X] [_inst3 : CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X × Y) :=
    inferInstance
-- product-connected-quasicomponents: Connected quasicomponents in products
public theorem cert7f3710b70aeecb34 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.ConnectedQuasicomponents (X × Y)) ↔ (TopologyByExample.ConnectedQuasicomponents X) ∧ (TopologyByExample.ConnectedQuasicomponents Y) :=
    TopologyByExample.ConnectedQuasicomponents.prod_iff

public theorem certc0175a82276969d3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.ConnectedQuasicomponents X] [_inst3 : TopologyByExample.ConnectedQuasicomponents Y] :
    TopologyByExample.ConnectedQuasicomponents (X × Y) :=
    TopologyByExample.ConnectedQuasicomponents.prod
-- product-contains-beta-nat: A product of nonempty spaces contains a copy of βℕ if either factor does
public theorem cert9d7db4bab0d89a70 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X × Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X × Y))) :=
    ⟨fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_left, fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_right⟩
-- product-countable-homeo-reflects: Product of nonempty spaces reflects countable homeomorphism group
public theorem certcb9f30340e6724eb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).2)⟩
-- product-countable: A product of two nonempty spaces is countable iff both factors are
public theorem certc59747890ac48f32 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) :=
    TopologyByExample.countable_prod_iff

public theorem cert3f0a3bad9ae44321 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Countable X] [_inst3 : Countable Y] :
    Countable (X × Y) :=
    inferInstance
-- product-countably-compact-compact-factor: The product of a countably compact space and a compact space is countably compact
public theorem cert877bc3be9a5b65bb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((CountablyCompactSpace X) → (CompactSpace Y) → (CountablyCompactSpace (X × Y))) ∧ ((CompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_right, fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_left⟩
-- product-countably-metacompact-second-factor: A countably metacompact product has a countably metacompact second factor if the first is nonempty
public theorem certc1817db440b688c0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_right
-- product-density-at-most-c: Density at most continuum is preserved by binary products
public theorem certacdba6bac5e0252c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density Y ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density (X × Y) ≤ Cardinal.continuum)) :=
    TopologyByExample.SmallDensity.prod
-- product-dim-at-most-one-reflects: A nonempty product has dimension at most one only if both factors do
public theorem certce27584e63644d0c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace X)) ∧ ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_right hY h⟩
-- product-dyadic: A product of two nonempty spaces is dyadic iff both factors are
public theorem cert92ace45bc45f7de8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.DyadicSpace (X × Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_prod_iff

public theorem cert8ecbcf0ea3c51c73 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.DyadicSpace X] [_inst3 : TopologyByExample.DyadicSpace Y] :
    TopologyByExample.DyadicSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_prod
-- product-embeddable-in-euclidean-space: Products of two Euclidean subspaces embed in Euclidean space
public theorem cert6e2009de1c8e0594 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.EuclideanEmbeddable Y) → (TopologyByExample.EuclideanEmbeddable (X × Y))) :=
    TopologyByExample.EuclideanEmbeddable.prod
-- product-first-countable-second-factor: If a product is first countable and its first factor is nonempty, its second factor is first countable
public theorem cert3b04c8c37b091470 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology Y)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)
-- product-gdelta-diagonal-reflects: Products of nonempty spaces reflect a Gδ-diagonal
public theorem certe9d0a92b65501ed4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((IsGδ (Set.diagonal (X × Y))) → (IsGδ (Set.diagonal X))) ∧ ((IsGδ (Set.diagonal (X × Y))) → (IsGδ (Set.diagonal Y))) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_right X Y _ _ _ h⟩
-- product-has-closed-point: Products preserve having a closed point
public theorem cert087c1f5f0a2d5f75 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.HasClosedPoint X] [_inst3 : TopologyByExample.HasClosedPoint Y] :
    TopologyByExample.HasClosedPoint (X × Y) :=
    TopologyByExample.hasClosedPoint_prod
-- product-hereditarily-separable-second-countable: Product of a hereditarily separable space with a second-countable space is hereditarily separable
public theorem cert5891267348df1542 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HereditarilySeparableSpace X) → (SecondCountableTopology Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) ∧ ((SecondCountableTopology X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩
-- product-homogeneous: A product of homogeneous spaces is homogeneous
public theorem cert30c4ad67092007ca (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.HomogeneousSpace X] [_inst3 : TopologyByExample.HomogeneousSpace Y] :
    TopologyByExample.HomogeneousSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_homogeneous
-- product-indiscrete-countably-paracompact: A product with a nonempty indiscrete second factor is countably paracompact iff the first factor is
public theorem cert036fef59f813cc8b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-left-completely-normal: A product with a nonempty indiscrete first factor is completely normal iff the second factor is
public theorem certdc20c325a17da64a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((IndiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-locally-arc-connected-t1-connected: Products with an indiscrete first factor preserve local arc connectedness under T₁ connectedness
public theorem cert91ca2e85e64bccbc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial Y] :
    ((IndiscreteTopology X) → (T1Space Y) → (PreconnectedSpace Y) → (TopologyByExample.LocallyArcConnectedSpace Y) → (TopologyByExample.LocallyArcConnectedSpace (X × Y))) :=
    fun _ _ _ _ ↦ TopologyByExample.locallyArcConnectedSpace_indiscrete_prod_t1_preconnected
-- product-indiscrete-quasi-sober: A product with an indiscrete factor is quasi-sober if the other factor is
public theorem certa43169fc50396423 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (QuasiSober X) → (QuasiSober (X × Y))) ∧ ((IndiscreteTopology X) → (QuasiSober Y) → (QuasiSober (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology, fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology_left⟩
-- product-k2-hausdorff-reflects: Products of nonempty spaces reflect k₂-Hausdorff
public theorem certe73b38e6800e0357 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.CompactTests.KTwoHausdorff (X × Y)) → (TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ ((TopologyByExample.CompactTests.KTwoHausdorff (X × Y)) → (TopologyByExample.CompactTests.KTwoHausdorff Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_right X Y _ _ _ h⟩
-- product-kc-square: A product of two nonempty spaces has a KC square iff both factors do
public theorem certae9efe65f4013b9c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.KCSquare (X × Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) :=
    TopologyByExample.CoreProductTransfers.kcSquare_prod_iff

public theorem cert6de4074942e529c1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.KCSquare X] [_inst3 : TopologyByExample.KCSquare Y] :
    TopologyByExample.KCSquare (X × Y) :=
    TopologyByExample.CoreProductTransfers.kcSquare_prod
-- product-lindelof-first-factor: If a product is Lindelöf and its second factor is nonempty, its first factor is Lindelöf
public theorem certa40e43e151b1b232 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((LindelofSpace (X × Y)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_prod_left (Y := Y)
-- product-linearly-orderable-compact-factors: Products of nonempty compact spaces reflect linear orderability
public theorem certd6253e4436abecea (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((CompactSpace X) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ ((CompactSpace Y) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder)) :=
    ⟨fun h1 h ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_left h, fun h2 h ↦ by let := h2; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_right h⟩
-- product-locally-pseudometrizable: Products of locally pseudometrizable spaces
public theorem certbd560da1e1c6de76 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.LocallyPseudoMetrizableSpace (X × Y)) ↔ (TopologyByExample.LocallyPseudoMetrizableSpace X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace Y) :=
    TopologyByExample.LocallyPseudoMetrizableSpace.prod_iff

public theorem cert58be265eecdaac9a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.LocallyPseudoMetrizableSpace X] [_inst3 : TopologyByExample.LocallyPseudoMetrizableSpace Y] :
    TopologyByExample.LocallyPseudoMetrizableSpace (X × Y) :=
    TopologyByExample.LocallyPseudoMetrizableSpace.prod
-- product-metacompact-second-factor: A metacompact product has a metacompact second factor if the first is nonempty
public theorem cert2a39757f64199b77 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace Y)) :=
    TopologyByExample.metacompactSpace_of_prod_right
-- product-nontrivial-at-least-four-points: A product of two spaces with at least two points each has at least four points
public theorem certaf2b0abbf1b2fa64 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((Subsingleton X) ∨ (Subsingleton Y) ∨ (4 ≤ Cardinal.mk (X × Y))) :=
    TopologyByExample.SmallCardinalities.four_prod
-- product-normal-first-factor: If a product is normal and its second factor is nonempty, its first factor is normal
public theorem certbbf41d2750f07416 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((NormalSpace (X × Y)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_left (Y := Y)
-- product-not-fixed-point-property-clauses: A product has the fixed-point property only if both factors do
public theorem certaba8f47c249f19cf (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty X)) ∧ ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_right hY h⟩
-- product-not-radial-non-countably-tight-convergent-sequence: Products of a non-countably-tight space with a T₁ space having a nontrivial convergent sequence are not radial
public theorem cert4a137d8cf5fbda15 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((T1Space Y) → (TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((T1Space X) → (TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
    ⟨fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 h3, fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 ((TopologyByExample.Homeomorph.radialSpace_iff (Homeomorph.prodComm X Y)).mp h3)⟩
-- product-not-tpd-not-embeddable-in-real-line: Product of two spaces with nonconstant paths does not embed in the real line
public theorem cert9ca3fbe8a6260b73 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.EmbeddableInRealLine (X × Y)) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace Y)) :=
    fun h ↦ (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_not_tpd hX hY h
-- product-p-space: Products of two P-spaces are P-spaces
public theorem certf99f7e87b6d9c513 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PSpace X] [_inst3 : TopologyByExample.PSpace Y] :
    TopologyByExample.PSpace (X × Y) :=
    TopologyByExample.PSpace.prod
-- product-paracompact-first-factor: A paracompact product has a paracompact first factor if the second is nonempty
public theorem certc968cb3f3f0e5abe (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    TopologyByExample.paracompactSpace_of_paracompactSpace_prod_left
-- product-path-connected: A product of two nonempty spaces is path connected iff both factors are
public theorem certe0968d1afda3424d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) :=
    TopologyByExample.pathPreconnectedSpace_prod_iff

public theorem certfd4f4e827bb6fc36 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PathPreconnectedSpace X] [_inst3 : TopologyByExample.PathPreconnectedSpace Y] :
    TopologyByExample.PathPreconnectedSpace (X × Y) :=
    inferInstance
-- product-proximal: Products of two proximal spaces are proximal
public theorem cert36ba359ace198523 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.ProximalSpace X) → (TopologyByExample.ProximalSpace Y) → (TopologyByExample.ProximalSpace (X × Y))) :=
    TopologyByExample.ProximalSpace.prod
-- product-pseudocompact-second-factor: If a product is pseudocompact and its first factor is nonempty, its second factor is pseudocompact
public theorem certf412588e2eb29c83 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace Y)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_right (X := X)
-- product-radial-factors: Products of nonempty spaces reflect radiality
public theorem cert9eaeff18cac3b983 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_right (X := X)⟩
-- product-realcompact: Products of two realcompact spaces are realcompact
public theorem certc412bace2c5307fc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.RealcompactSpace X] [_inst3 : TopologyByExample.RealcompactSpace Y] :
    TopologyByExample.RealcompactSpace (X × Y) :=
    inferInstance
-- product-second-countable: A product of two second countable spaces is second countable
public theorem cert44c1444f99ad61ff (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : SecondCountableTopology X] [_inst3 : SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
    inferInstance
-- product-semimetrizable-reflects: Products of nonempty spaces reflect semimetrizability
public theorem cert4482004e6a78da26 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.Develop.Semi (X × Y)) → (TopologyByExample.Develop.Semi X)) ∧ ((TopologyByExample.Develop.Semi (X × Y)) → (TopologyByExample.Develop.Semi Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.semi_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.semi_of_prod_right X Y _ _ _ h⟩
-- product-semimetrizable: A product of two semimetrizable spaces is semimetrizable
public theorem cert9cf4e19c6d1736ac (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.Develop.Semi X] [_inst3 : TopologyByExample.Develop.Semi Y] :
    TopologyByExample.Develop.Semi (X × Y) :=
    TopologyByExample.SatX1.semi_prod
-- product-semiregular-reflection: Semiregularity reflected by products
public theorem cert9873f56dcb8663a8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace X)) ∧ ((TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.semiregular (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.semiregular (X := X) (Y := Y)).2⟩
-- product-separable: A product of two separable spaces is separable
public theorem cert8b0da91508bff380 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
    inferInstance
-- product-sequential-factors: Product reflects sequentiality to nonempty factors
public theorem certf95587002da1b665 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((SequentialSpace (X × Y)) → (SequentialSpace X)) ∧ ((SequentialSpace (X × Y)) → (SequentialSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_left (Y := Y), fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_right (X := X)⟩
-- product-slh-discrete: Product of a discrete space with a strongly locally homogeneous space is strongly locally homogeneous
public theorem cert7e68493fcecde90a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.StronglyLocallyHomogeneousSpace Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.StronglyLocallyHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) :=
    ⟨fun hd hs ↦ by let _ := hd; let _ := hs; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_left, fun hs hd ↦ by let _ := hs; let _ := hd; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_right⟩
-- product-strongly-connected: A product of two nonempty spaces is strongly connected iff both factors are
public theorem certb2cbac6d2b3b5677 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y) :=
    TopologyByExample.stronglyConnectedSpace_prod_iff

public theorem cert04aa4762f9b8b877 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.StronglyConnectedSpace X] [_inst3 : TopologyByExample.StronglyConnectedSpace Y] :
    TopologyByExample.StronglyConnectedSpace (X × Y) :=
    inferInstance
-- product-submetrizable: Submetrizability and products
public theorem cert9f30e8ccd82b877a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.SubmetrizableSpace (X × Y)) ↔ (TopologyByExample.SubmetrizableSpace X) ∧ (TopologyByExample.SubmetrizableSpace Y) :=
    TopologyByExample.Factors.Product.submetric_iff

public theorem certfdccc518219eeee9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.SubmetrizableSpace X] [_inst3 : TopologyByExample.SubmetrizableSpace Y] :
    TopologyByExample.SubmetrizableSpace (X × Y) :=
    TopologyByExample.Factors.Product.submetric
-- product-t1: A product of two nonempty spaces is T₁ iff both factors are
public theorem certb45dab6916a67e61 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_prod_iff

public theorem cert0ee1a1fc0006da0d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : T1Space X] [_inst3 : T1Space Y] :
    T1Space (X × Y) :=
    inferInstance
-- product-t2: A product of two nonempty spaces is Hausdorff iff both factors are
public theorem cert0c62da02c5be5304 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_prod_iff

public theorem cert45523327c59e11c0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : T2Space X] [_inst3 : T2Space Y] :
    T2Space (X × Y) :=
    inferInstance
-- product-torsion-homeo-reflects: Product of nonempty spaces reflects torsion homeomorphism group
public theorem cert07f135d817816b2f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).2)⟩
-- product-totally-path-disconnected: A product of two nonempty spaces is totally path disconnected iff both factors are
public theorem certd0c6343eccd78b8d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_prod_iff

public theorem certf9fac449cf89364f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.TotallyPathDisconnectedSpace X] [_inst3 : TopologyByExample.TotallyPathDisconnectedSpace Y] :
    TopologyByExample.TotallyPathDisconnectedSpace (X × Y) :=
    inferInstance
-- product-totally-separated: A product of two nonempty spaces is totally separated iff both factors are
public theorem cert4c4cdc7787b1e715 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_prod_iff

public theorem cert7399025e1bc946b4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TotallySeparatedSpace X] [_inst3 : TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
    inferInstance
-- product-unique-sequential-limits: Unique sequential limits in products
public theorem cert9ef49349eb7c75c5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.UniqueSequentialLimitsSpace (X × Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
    TopologyByExample.Factors.Product.unique_iff

public theorem certcaf8ff2264bb2f1d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.UniqueSequentialLimitsSpace X] [_inst3 : TopologyByExample.UniqueSequentialLimitsSpace Y] :
    TopologyByExample.UniqueSequentialLimitsSpace (X × Y) :=
    TopologyByExample.Factors.Product.unique
-- product-weakly-infinite-dimensional-reflects: A nonempty product is weakly infinite-dimensional only if both factors are
public theorem certe8493ade0399d719 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.WeaklyInfiniteDimensionalSpace (X × Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X)) ∧ ((TopologyByExample.WeaklyInfiniteDimensionalSpace (X × Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_right hY h⟩
-- product-with-discrete-first-factor-completely-normal: A product with a nonempty discrete first factor is completely normal iff the second factor is
public theorem cert6b1677f16e5026b7 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((DiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-second-factor-paracompact: A product with a nonempty discrete second factor is paracompact iff the first factor is
public theorem cert71890e67cb62b82d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((DiscreteTopology Y) → (ParacompactSpace X) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-perfectly-normal: A product with a nonempty discrete second factor is perfectly normal iff the first factor is
public theorem certfc60ef32cf1f47c5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((DiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-semiregular: A product with a nonempty discrete second factor is semiregular iff the first factor is
public theorem cert1a8dce850f3af9b3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiregularSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.1⟩
-- proximal-symmetrizable-implies-well-based: A space that is proximal and symmetrizable is well-based
public theorem certcc3c04ac52c0a9de (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ProximalSpace X] [_inst2 : TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T391 _ _ inferInstance inferInstance hn)
-- proximal-t0-implies-strongly-kc: Proximal $T_0$ spaces are strongly KC
public theorem cert95280f36e0aa5cc9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ProximalSpace X] [_inst2 : T0Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.proximal_t0_stronglyKC
-- pseudocompact-open-orbits-implies-finitely-many-orbits: A space that is pseudocompact and has open homeomorphism orbits has finitely many homeomorphism orbits
public theorem cert8b16420eb68cc3b9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PseudocompactSpace X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s12_1 _ _ inferInstance inferInstance hn)
-- pseudometrizable-implies-locally-pseudometrizable: Pseudometrizable spaces are locally pseudometrizable
public theorem cert93ddebc183e3557b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable
-- pseudometrizable-implies-proximal: Pseudometrizable spaces are proximal
public theorem certe69a8fc1f964938e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable
-- pseudometrizable-implies-regular: Pseudometrizable spaces are regular
public theorem cert422beb8c32d29e13 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] :
    RegularSpace X :=
    inferInstance
-- pseudometrizable-k-menger-implies-hemicompact: A space that is pseudometrizable and k-Menger is hemicompact
public theorem cert54dfff020a04f478 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k11_1 _ _ inferInstance h2 hn)
-- pseudometrizable-strategically-k-menger-implies-locally-compact: A space that is pseudometrizable and strategically k-Menger is locally compact
public theorem certca433d4eac9a6200 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T854 _ _ hn inferInstance h2)
-- pseudometrizable-weakly-lindelof-implies-second-countable: A space that is pseudometrizable and weakly Lindelöf is second countable
public theorem cert469ce3a26f8c1b23 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] [_inst2 : TopologyByExample.WeaklyLindelofSpace X] :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T085 _ _ inferInstance hn inferInstance)
-- punctiform-semilocally-contractible-implies-alpha-3: A space that is punctiform and semilocally contractible is $\alpha_{3}$
public theorem cert139534c1eb6cc0e5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T065 _ _ hn inferInstance h2)
-- punctiform-semilocally-contractible-implies-coherent: A space that is punctiform and semilocally contractible is coherent
public theorem cert1be564e48538d5d2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T084 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-abelian-homeomorphism-group: A space that is punctiform and weakly contractible has an abelian homeomorphism group
public theorem certa845de4e512cef61 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T367 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-contractible-implies-regular-hausdorff: A space that is punctiform and weakly locally contractible is regular Hausdorff
public theorem cert3d4135c2f487b8f7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T643 _ _ inferInstance hn h2)
-- punctiform-weakly-locally-simply-connected-implies-alpha-4: A space that is punctiform and weakly locally simply connected is $\alpha_{4}$
public theorem certd188abab173ee1da (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T355 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-simply-connected-implies-countably-paracompact: A space that is punctiform and weakly locally simply connected is countably paracompact
public theorem certafbd385de8299ca5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T420 _ _ hn inferInstance h2)
-- radial-compact-t2-implies-sequentially-compact: Radial compact Hausdorff spaces are sequentially compact
public theorem cert63d75820846d4b08 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialSpace X] [_inst2 : CompactSpace X] [_inst3 : T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
-- radial-countable-tightness-implies-frechet-urysohn: Countably tight radial spaces are Fréchet–Urysohn
public theorem certf8989673172df7b7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialSpace X] [_inst2 : TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
-- radial-sequentially-discrete-implies-countable-dense-homogeneous: Radial sequentially discrete spaces are countable dense homogeneous
public theorem certe6d704a5bd731f17 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialSpace X] [_inst2 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous
-- rationally-acyclic-implies-not-euler-characteristic-zero: Rationally acyclic spaces do not have Euler characteristic zero
public theorem certe09f24c079a53fae (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
-- rationally-acyclic-implies-path-connected: Rationally acyclic spaces are path connected
public theorem certf9eba4a1ec66609e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.SatH.pathPreconnected_of_rationallyAcyclic
-- real-embedded-continuum-is-arc: A nondegenerate continuum embedded in the line is an arc
noncomputable example := @TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
assert_standard_axioms TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
-- real-intervals-imply-local-arc-connectedness: Real intervals give local arc connectedness in the order topology
noncomputable example := @TopologyByExample.locallyArcConnectedSpace_of_intervals
assert_standard_axioms TopologyByExample.locallyArcConnectedSpace_of_intervals
-- real-tvs-topology-implies-contractible: Spaces with a real TVS topology are contractible
public theorem cert739991c96e44b500 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealVectorTopologySpace X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_vector
-- realcompact-implies-dieudonne-complete: Realcompact spaces are Dieudonné complete
public theorem certdba4742a87f0ed72 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealcompactSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_realcompact
-- realcompact-products: Arbitrary products of realcompact spaces are realcompact
noncomputable example := @TopologyByExample.RealcompactSpace.pi
assert_standard_axioms TopologyByExample.RealcompactSpace.pi
-- realcompact-sequentially-compact-implies-omega-lindelof: A space that is realcompact and sequentially compact is ω-Lindelöf
public theorem cert4ddd6df09c992e5d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealcompactSpace X] [_inst2 : SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T156 _ _ hn inferInstance inferInstance)
-- rearrangement-number-ge-non-meager: The rearrangement number is at least the uniformity of the meagre ideal
noncomputable example := @TopologyByExample.RearrangementNumber.nonM_le_rr
assert_standard_axioms TopologyByExample.RearrangementNumber.nonM_le_rr
-- regular-hausdorff-countable-k-network-implies-aleph-zero-space: Every regular Hausdorff space with a countable $k$-network is an $\aleph_0$-space
public theorem cert914864a70c2eaac3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [_inst1 : TopologyByExample.CountableKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.intro h1
-- regular-k-omega-1-space-implies-hemicompact: Regular $k_{\omega,1}$-spaces are hemicompact
public theorem cert5880c6d7427e2496 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.SatA.regular_omega_hemicompact h2
-- regular-lindelof-implies-paracompact: Regular Lindelöf spaces are paracompact
public theorem cert114fe356512a2aa9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
-- regular-lindelof-implies-strongly-paracompact: Regular Lindelöf spaces are strongly paracompact
public theorem certd493590fbb6ddbc8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : LindelofSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof
-- regular-path-connected-locally-arc-connected-implies-arc-connected: Regular path connected locally arc connected spaces are arc connected
public theorem cert2273e1d12bf1d545 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.PathPreconnectedSpace X] [_inst3 : TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_regular_pathPreconnected_locallyArcConnected
-- regular-scattered-torsion-homeo-implies-finite: Regular scattered spaces with a torsion homeomorphism group are finite
public theorem cert9f15f2e28904df6c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] [_inst3 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.regular_scattered_torsion_finite
-- regular-sigma-locally-finite-base-implies-countably-paracompact: Regular spaces with a σ-locally finite base are countably paracompact
public theorem cert5eeb51a441128017 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
-- regular-t0-sigma-locally-finite-base-implies-metrizable: Nagata–Smirnov metrization theorem
public theorem certcd4968a1e3a865eb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : T0Space X] [_inst3 : TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase
-- regular-weakly-locally-compact-implies-baire: Weakly locally compact regular spaces are Baire spaces
public theorem certe53b2fddcb3db5e7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- retract-normal: A retract of a normal space is normal
noncomputable example := @TopologyByExample.normalSpace_of_leftInverse
assert_standard_axioms TopologyByExample.normalSpace_of_leftInverse
-- rigid-implies-finite-homeomorphism-group: Rigid spaces have a finite homeomorphism group
public theorem cert11d404cf81eae7da (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RigidSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup
-- rigid-not-hfpp-implies-subsingleton: Rigid spaces failing the homeomorphism fixed-point property have at most one point
public theorem cert44ef24277af0b2a4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.rigid_not_hfpp_subsingleton h2
-- rothberger-topological-manifold-with-boundary-implies-countable: A space that is Rothberger and a topological manifold with boundary is countable
public theorem cert34408a6b83cf7478 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T848 _ _ hn h1 h2)
-- same-closures-connected: A topology in which open sets have the same closures as in a connected topology is connected
noncomputable example := @TopologyByExample.preconnectedSpace_of_closure_eq
assert_standard_axioms TopologyByExample.preconnectedSpace_of_closure_eq
-- scattered-anticompact-implies-compact-open-homeo-group: Scattered anticompact spaces have a compact-open topological homeomorphism group
public theorem cert5b9b67e4b01ffa6f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
-- scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank: Scattered spaces with finitely many orbits have finite Cantor–Bendixson rank
public theorem cert4e077dafadfbbdd4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
-- scattered-open-orbits-implies-discrete: Scattered spaces with open homeomorphism orbits are discrete
public theorem cert5599846da7c34b7d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_scattered_openOrbits
-- scattered-second-countable-implies-sigma-compact: Second countable scattered spaces are σ-compact
public theorem cert2d83f0e8a3578c6c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact
-- scattered-t1-implies-totally-disconnected: Scattered T₁ spaces are totally disconnected
public theorem cert5d39fbe7fccd9f5e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- scattered-t1-rigid-implies-discrete: Scattered T1 rigid spaces are discrete
public theorem cert3114296138aa7697 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : T1Space X] [_inst3 : TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete
-- scattered-tightness-pi-character: Countable tightness gives countable $\pi$-character in scattered spaces
public theorem cert0d2ed3e3b91bddfa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered
-- scott-implies-basically-disconnected: Spaces with the Scott topology are basically disconnected
public theorem certc09ea894156287c7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_scott
-- scott-implies-open-components: Spaces with the Scott topology have open components
public theorem certe873949be4434f87 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.SatF.openComponents_of_scott
-- second-countable-homogeneous-totally-separated-torsion-implies-countable: Second-countable homogeneous totally separated spaces with a torsion homeomorphism group are countable
public theorem cert479b78c600153360 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : TopologyByExample.HomogeneousSpace X] [_inst3 : TotallySeparatedSpace X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.LongCycles.countable_of_torsion
-- second-countable-implies-k-lindelof: A space that is second countable is k-Lindelöf
public theorem cert8a96df4e8d009262 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)
-- second-countable-implies-sigma-locally-finite-base: Second countable spaces have a σ-locally finite base
public theorem cert492b4692569dead5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- second-countable-t0-cardinal-upper-bound: A cardinal upper bound from a countable base
noncomputable example := @TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
assert_standard_axioms TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
-- second-countable-t2-sigma-compact-implies-developable: Second-countable Hausdorff $\sigma$-compact spaces are developable
public theorem certfee966eb8bd94cb6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : T2Space X] [_inst3 : SigmaCompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.sigma
-- second-countable-urysohn-gdelta-diagonal: Second-countable Urysohn spaces have a $G_\delta$-diagonal
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.isGδ_diagonal_of_secondCountable_urysohn
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.isGδ_diagonal_of_secondCountable_urysohn
-- second-countable-weak-hausdorff-implies-r1: A space that is second countable and weak Hausdorff is R₁
public theorem certb0489fd5d80ab1e2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T332 _ _ hn inferInstance inferInstance)
-- selection-critical-cardinals: Eight critical cardinals for open-cover selections
noncomputable example := @TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
assert_standard_axioms TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
-- selection-principles: Single, finite and finite-union selections
noncomputable example := @TopologyByExample.SelectionPrinciples.SOne.sFinite
assert_standard_axioms TopologyByExample.SelectionPrinciples.SOne.sFinite
-- semi-hausdorff-implies-t1: Semi-Hausdorff spaces are T₁
public theorem certbd70ff709bf35564 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1
-- semilocally-contractible-sequentially-discrete-implies-bihomogeneous: A space that is semilocally contractible and sequentially discrete is bihomogeneous
public theorem cert7c2d486841496f3b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T438 _ _ hn h1 inferInstance)
-- semilocally-contractible-sequentially-discrete-implies-locally-relatively-compact: A space that is semilocally contractible and sequentially discrete is locally relatively compact
public theorem certf75e71755e71b409 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T333 _ _ hn h1 inferInstance)
-- semilocally-contractible-sigma-connected-implies-path-connected: A space that is semilocally contractible and σ-connected is path connected
public theorem certd221d47943c8ee0c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T388 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-disconnected-implies-regular-hausdorff: A space that is semilocally contractible and totally disconnected is regular Hausdorff
public theorem certa59a5b1fdb92eb6b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TotallyDisconnectedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T491 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-finitely-many-orbits: A space that is semilocally contractible and totally separated has finitely many homeomorphism orbits
public theorem cert6d85f527e8526993 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T384 _ _ hn h1 inferInstance)
-- separable-large-discrete-subspace-not-completely-normal: A separable space with a discrete subspace of cardinality at least the continuum is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
-- separable-regular-implies-weight-at-most-c: Separable regular spaces have weight at most $\mathfrak{c}$
public theorem certedba9016f20af925 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum
-- separable-t2-implies-cardinality-at-most-2-to-c: Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$
public theorem cert2dd70ee69b632356 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
-- sequential-implies-k2-space: Sequential spaces are compactly generated
public theorem cert29cc20cfaa718a53 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential
-- sequentially-compact-implies-countably-compact: Sequentially compact spaces are countably compact
public theorem cert16b4ecda6ccf0963 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
-- sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence: Infinite sequentially compact spaces have a nontrivial convergent sequence
public theorem cert1847c3d894d75cc7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SeqCompactSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2
-- sequentially-discrete-frechet-urysohn-implies-discrete: Sequentially discrete Fréchet–Urysohn spaces are discrete
public theorem certd09ad94aae3803ef (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] [_inst2 : FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
-- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence: Sequentially discrete spaces have no nontrivial convergent sequence
public theorem certa69bd642c37858cc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
-- sequentially-discrete-implies-unique-sequential-limits: Sequentially discrete spaces have unique sequential limits
public theorem cert07f47ab770878ae1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
-- sequentially-discrete-radial-implies-p-space: Radial sequentially discrete spaces are P-spaces
public theorem certc23bb9bca4e1332c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] [_inst2 : TopologyByExample.RadialSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace
-- sequentially-discrete-weakly-contractible-implies-countable-chain-condition: A space that is sequentially discrete and weakly contractible satisfies the countable chain condition
public theorem certb47709221d24cffd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T593 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-k2-space: A space that is sequentially discrete and weakly contractible is compactly generated
public theorem certeaa9e325294abbbd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactlyGeneratedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T529 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-rigid: A space that is sequentially discrete and weakly contractible is rigid
public theorem certea82918c30f97b35 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RigidSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T111 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-subparacompact: A space that is sequentially discrete and weakly contractible is subparacompact
public theorem certc95618ab700250f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T364 _ _ inferInstance hn h2)
-- sequentially-discrete-weakly-locally-contractible-implies-developable: A space that is sequentially discrete and weakly locally contractible is developable
public theorem cert2c6f0b27f08edf35 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T281 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-strongly-locally-homogeneous: A space that is sequentially discrete and weakly locally simply connected is strongly locally homogeneous
public theorem cert12765ca06c18987f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T278 _ _ inferInstance hn h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-well-filtered: A space that is sequentially discrete and weakly locally simply connected is well-filtered
public theorem cert64f619a1ecb1f3ab (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T195 _ _ inferInstance h2 hn)
-- shrinking-strongly-connected-implies-compact: Strongly connected shrinking spaces are compact
public theorem cert278ef071745edeb1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ShrinkingSpace X] [_inst2 : TopologyByExample.StronglyConnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SatM.compactSpace_of_shrinking_stronglyConnected
-- sigma-compact-implies-lindelof: σ-compact spaces are Lindelöf
public theorem cert37363487ddd73744 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
-- sigma-compact-implies-sigma-relatively-compact: σ-compact spaces are σ-relatively compact
public theorem cert62d03e62be4dfe76 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact
-- sigma-compact-kc-implies-metacompact: Every sigma-compact KC space is metacompact
public theorem certdbbf0668fd85f9e3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc
-- sigma-compact-kc-nowhere-locally-compact-implies-first-category: Meagreness of nowhere locally compact σ-compact KC spaces
public theorem certead5f08968f841c4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : TopologyByExample.KCSpace X] [_inst3 : TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
    not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere
-- sigma-compact-regular-t1-cds-implies-dim-at-most-one: Sigma-compact regular T1 spaces with a countable dispersion set have dimension at most one
public theorem cert099c9c96180dec65 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : RegularSpace X] [_inst3 : T1Space X] [_inst4 : TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
-- sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact: Sigma-compact second-countable Hausdorff Baire CDH spaces are locally compact
public theorem certf54e6a1f9b5ea5ac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : T2Space X] [_inst4 : BaireSpace X] [_inst5 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact
-- sigma-compact-second-countable-t2-cdh-implies-locally-compact: Sigma-compact second-countable Hausdorff CDH spaces are locally compact
public theorem cert84bea33635b74340 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : T2Space X] [_inst4 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable: Nowhere locally compact σ-compact Hausdorff Baire spaces admit no topological group structure
public theorem certb35c17b6c9dc6dcb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : BaireSpace X] [_inst3 : SigmaCompactSpace X] [_inst4 : TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_admitsTopologicalGroupStructure
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton: Nowhere locally compact σ-compact Hausdorff Baire spaces have at most one point
public theorem cert42774879914dede9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : BaireSpace X] [_inst3 : SigmaCompactSpace X] [_inst4 : TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_subsingleton
-- sigma-connected-implies-connected: σ-connected spaces are connected
public theorem certc7933c9286b839b8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected
-- sigma-connected-zero-dimensional-implies-omega-lindelof: A space that is σ-connected and zero-dimensional is ω-Lindelöf
public theorem cert58424ee2d571dbe2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialMore.SigmaConnected X] [_inst2 : ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T094 _ _ hn inferInstance inferInstance)
-- sigma-locally-compact-implies-weakly-locally-compact: σ-locally compact spaces are weakly locally compact
public theorem cert392731c4ae778bd9 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
-- sigma-locally-finite-base-ultraconnected-implies-second-countable: Ultraconnected spaces with a σ-locally finite base are second countable
public theorem cert41126bcb06918b80 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SigmaLocallyFiniteBase X] [_inst2 : TopologyByExample.UltraconnectedSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalBaseBounds.secondCountable
-- sigma-locally-finite-k-network-implies-sigma-locally-finite-network: A σ-locally finite $k$-network is a σ-locally finite network
public theorem certe21523ea59f0691b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network
-- sigma-space-implies-regular-hausdorff: σ-spaces are regular Hausdorff
public theorem certec6eac52b80284c5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1
-- sigma-space-implies-sigma-locally-finite-network: σ-spaces have a σ-locally finite network
public theorem cert36f3da47d23aae8a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1
-- sigma-space-spectral-implies-metrizable: A space that is a σ-space and spectral is metrizable
public theorem cert3af22dbecf7d3a84 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) [_inst1 : SpectralSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T023 _ _ hn h1 inferInstance)
-- simply-connected-implies-unique-path-class: Simply connected spaces have a unique path class for each pair of points
public theorem certf411df69be04f12b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace
-- sober-implies-t0: Sober spaces are T₀
public theorem certc1301d9002a4cb61 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
-- specializing-arc-endpoints: Specializing the endpoints of an arc
noncomputable example := @TopologyByExample.arcJoined_of_specializing_endpoints
assert_standard_axioms TopologyByExample.arcJoined_of_specializing_endpoints
-- star-convex-implies-arc-connected: Star-convex sets are arc connected
noncomputable example := @TopologyByExample.arcConnectedSpace_of_starConvex
assert_standard_axioms TopologyByExample.arcConnectedSpace_of_starConvex
-- stone-cech-closed-not-extremally-disconnected: A closed subspace of βℕ that is not extremally disconnected
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_closed_not_extremallyDisconnected
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_closed_not_extremallyDisconnected
-- strategically-menger-implies-menger: Strategically Menger spaces are Menger
public theorem cert8a19207c4d516992 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strongly-2-homogeneous-not-connected-implies-totally-separated: Disconnected strongly 2-homogeneous spaces are totally separated
public theorem cert4d7d66c068bbadf8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2
-- strongly-2-homogeneous-not-t1-implies-indiscrete: A space that is strongly 2-homogeneous and not T₁ is indiscrete
public theorem cert60f7068a9bd74146 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_2 _ _ inferInstance h2 hn)
-- strongly-2-homogeneous-uniquely-homogeneous-t0-implies-discrete: Strongly 2-homogeneous uniquely homogeneous T0 spaces are discrete
public theorem certe32c1f1e943488c2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyTwoHomogeneousSpace X] [_inst2 : TopologyByExample.UniquelyHomogeneousSpace X] [_inst3 : T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_uniquelyHomogeneous_t0_discrete
-- strongly-connected-implies-basically-disconnected: Strongly connected spaces are basically disconnected
public theorem cert9f9c7b63e91dba7c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected
-- strongly-connected-implies-connected: Strongly connected spaces are connected
public theorem cert80a881db3ed5aa4e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- strongly-connected-implies-pseudocompact: Strongly connected spaces are pseudocompact
public theorem certb733fddb30244399 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
-- strongly-connected-topological-manifold-with-boundary-implies-countable: A space that is strongly connected and a topological manifold with boundary is countable
public theorem cert73127a280b15d465 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T828 _ _ hn inferInstance h2)
-- strongly-connected-ultraparacompact-implies-not-closed-discrete-continuum: A space that is strongly connected and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
public theorem cert163f241e34b344f9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T063 _ _ hn inferInstance inferInstance)
-- strongly-locally-homogeneous-totally-separated-implies-zero-dimensional: Totally separated strongly locally homogeneous spaces are zero-dimensional
public theorem cert14d5fbf449b5560e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyLocallyHomogeneousSpace X] [_inst2 : TotallySeparatedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.HomeoGroups.slh_totallySeparated_zeroDimensional
-- submetrizable-countably-compact-implies-metrizable: Countably compact submetrizable spaces are metrizable
public theorem cert511a9943fae4287e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SubmetrizableSpace X] [_inst2 : CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
-- submetrizable-implies-functionally-hausdorff: Submetrizable spaces are functionally Hausdorff
public theorem certa6f10295ca696d39 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
-- subsingleton-admits-group-implies-hfpp: Topological groups with at most one point have the homeomorphism fixed-point property
public theorem certb7d14f2fedeadcc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.subsingleton_admitsGroup_hfpp
-- subsingleton-implies-compact-open-homeo-group: Spaces with at most one point have a compact-open topological homeomorphism group
public theorem cert6f9c2e64b6c967aa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup
-- subsingleton-implies-countable-homeomorphism-group: Spaces with at most one point have a countable homeomorphism group
public theorem certb6892d8d5f3c72e0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup
-- subsingleton-implies-discrete: Spaces with at most one point are discrete
public theorem cert53061db18d6d6ab4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
-- subsingleton-implies-finite-homeomorphism-group: Spaces with at most one point have a finite homeomorphism group
public theorem certef2b5b435875a1f0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_finiteHomeomorphismGroup
-- subsingleton-implies-finitely-many-orbits: Spaces with at most one point have finitely many homeomorphism orbits
public theorem cert527a00e7070f43ad (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace
-- subsingleton-implies-indiscrete: Spaces with at most one point are indiscrete
public theorem cert73ceeeff7ae571e9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance
-- subsingleton-implies-strongly-2-homogeneous: Spaces with at most one point are strongly 2-homogeneous
public theorem certcb2774b7d92f5a8b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace
-- subsingleton-simply-connected-implies-contractible: Simply connected subsingleton spaces are contractible
public theorem certb1724457a8f87c82 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : SimplyConnectedSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_simplyConnected_contractible
-- subspace-completely-normal: Subspaces of completely normal spaces are completely normal
noncomputable example := @Topology.IsInducing.completelyNormalSpace
assert_standard_axioms Topology.IsInducing.completelyNormalSpace
-- subspace-urysohn: Subspaces of Urysohn spaces are Urysohn
noncomputable example := @Topology.IsEmbedding.t25Space
assert_standard_axioms Topology.IsEmbedding.t25Space
-- sum-abelian-summand-compact-open: Sums distinguished by commutativity preserve compact-open group continuity
public theorem certf92e2abcd9e07635 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-hfpp-left: Sums distinguished by commutativity inherit the homeomorphism fixed-point property from the left
public theorem cert79e93c4c71794e30 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-not-homogeneous: Nonhomogeneity of sums distinguished by commutativity
public theorem certda9ff0943aa345d4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    fun hc ha h0 ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := ha; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn) h0
-- sum-abelian-summand-open-orbits-left: Sums distinguished by commutativity reflect open orbits to the left
public theorem cert16a77ee5989deb3e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).1)
-- sum-abelian-summand-open-orbits-right: Sums distinguished by commutativity reflect open orbits to the right
public theorem cert19ad6c5b11680891 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)
-- sum-anticompact: Anticompactness and disjoint sums
public theorem cert9cc9872fc23c3f8d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.AnticompactSpace (X ⊕ Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).anti_iff
-- sum-cardinality-at-most-2-to-c: A disjoint sum has cardinality at most $2^{\mathfrak{c}}$ iff both summands do
public theorem certe0b94106e1ac67f8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_sum_iff
-- sum-cardinality-at-most-c: A disjoint sum has cardinality at most the continuum iff both summands do
public theorem cert3041b04fe1504f2e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_sum_iff
-- sum-cardinality-c-left-smaller-other: A smaller summand preserves continuum cardinality in the sum (left)
public theorem certdb7f2551d0d08eca (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_left_less
-- sum-cardinality-c-right-smaller-other: A smaller summand preserves continuum cardinality in the sum (right)
public theorem cert375b938d5551eb10 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk Y = Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_right_less
-- sum-cardinality-c: Finite sums preserve continuum cardinality
public theorem certfa1ecd7a3a846f49 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) :
    Cardinal.mk (X ⊕ Y) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.sum h1 h2
-- sum-closed-discrete-continuum: Disjoint sums and closed discrete subsets of cardinality $\mathfrak{c}$
public theorem cert8c89b5761fffa9dc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    ⟨fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inl h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inr h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.1 h⟩
-- sum-compact-open-basis: A disjoint sum is prespectral iff both summands are
public theorem cert07f6ec503be7d981 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (PrespectralSpace (X ⊕ Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) :=
    TopologyByExample.prespectralSpace_sum_iff
-- sum-connected-td-symmetry: Symmetry properties of a disjoint sum of a nontrivial connected space and a totally disconnected space
public theorem cert1cfdcfc12305939f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected⟩
-- sum-contains-beta-nat: A disjoint sum contains a copy of βℕ iff at least one summand does
public theorem certf489f02e8f32b2e4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat (X ⊕ Y)) → (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.ContainsBetaNat Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.1 h⟩
-- sum-core-compact: A disjoint sum is core-compact iff both summands are
public theorem certdc760b6f5187e0bd (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CoreCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) :=
    TopologyByExample.coreCompactSpace_sum_iff
-- sum-countable-tightness: A disjoint sum has countable tightness iff both summands do
public theorem cert182c867bc0b27e3a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CountablyTightSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyTightSpace X) ∧ (TopologyByExample.CountablyTightSpace Y) :=
    TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff
-- sum-countably-paracompact: A disjoint sum is countably paracompact iff both summands are
public theorem cert901ac9edd1c47abe (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CountablyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyParacompactSpace X) ∧ (TopologyByExample.CountablyParacompactSpace Y) :=
    TopologyByExample.countablyParacompactSpace_sum_iff
-- sum-ctd-finitely-many-orbits-right: Invariant-summand sum reflects finitely many orbits to right summand (sum-ctd)
public theorem cert87383a11beb01138 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).2
-- sum-ctd-hfpp-left: Invariant-summand sum inherits HFPP from left summand (sum-ctd)
public theorem cert4448a94100bc4769 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-open-orbits-left: Invariant-summand sum reflects open orbits to left summand (sum-ctd)
public theorem cert7bcec96f48c68bd1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).1
-- sum-dn-abelian-homeo: Invariant-summand sum preserves abelian homeomorphism group (sum-dn)
public theorem cert3718e1855091ac14 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-not-homogeneous: Invariant-summand sum is not homogeneous (sum-dn)
public theorem certf1726fcc5cd6b005 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y)) :=
    fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno) hh
-- sum-dn-torsion-homeo: Invariant-summand sum preserves torsion homeomorphism group (sum-dn)
public theorem cert965d91e321ba71d8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dyadic: A disjoint sum is dyadic iff both summands are
public theorem cert5674947b3e19ef61 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.DyadicSpace (X ⊕ Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_sum_iff
-- sum-extremally-disconnected: A disjoint sum is extremally disconnected iff both summands are
public theorem cert8a3ad8dc72966f42 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
    TopologyByExample.extremallyDisconnected_sum_iff
-- sum-h-space: A disjoint sum admits an H-space structure iff at least one summand does
public theorem cert8258fe1f3b06f9b3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y)) → (TopologyByExample.AdmitsHSpaceStructure X) ∨ (TopologyByExample.AdmitsHSpaceStructure Y)) ∧ ((TopologyByExample.AdmitsHSpaceStructure X) → (TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y))) ∧ ((TopologyByExample.AdmitsHSpaceStructure Y) → (TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y))) :=
    ⟨TopologyByExample.sum_admitsHSpaceStructure_iff.mp, fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inl h), fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inr h)⟩
-- sum-has-isolated-point-clauses: A disjoint sum has an isolated point iff at least one summand does
public theorem certd3bf54cad81e0079 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
    ⟨fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inl h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inr h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.1 h⟩
-- sum-k-omega-1-space-reflects: A summand of a $k_{\omega,1}$-space sum is a $k_{\omega,1}$-space
public theorem cert4e124aefd10077ce (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.CompactTests.KOmega false (X ⊕ Y)) → (TopologyByExample.CompactTests.KOmega false X)) ∧ ((TopologyByExample.CompactTests.KOmega false (X ⊕ Y)) → (TopologyByExample.CompactTests.KOmega false Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.kOmega_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.kOmega_right_of_sum X Y _ _ h⟩
-- sum-kc-space: A disjoint sum is KC iff both summands are
public theorem cert2865c0f5efd229b6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.KCSpace (X ⊕ Y)) ↔ (TopologyByExample.KCSpace X) ∧ (TopologyByExample.KCSpace Y) :=
    TopologyByExample.kcSpace_sum_iff
-- sum-lc-nlc-not-homogeneous: Disjoint sum of nonempty locally compact and nowhere locally compact spaces is not homogeneous
public theorem cert465274c7d49b906e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
-- sum-lc-nlc-symmetry: Symmetry properties of a disjoint sum of a locally compact and a nowhere locally compact space
public theorem certaee05960fe4fecf6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_locallyCompact_nowhereLocallyCompact.2 ⟨h3, h4⟩⟩
-- sum-locally-compact: A disjoint sum is locally compact iff both summands are
public theorem cert3fbe03bc5c4a8711 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (LocallyCompactSpace (X ⊕ Y)) ↔ (LocallyCompactSpace X) ∧ (LocallyCompactSpace Y) :=
    TopologyByExample.locallyCompactSpace_sum_iff
-- sum-nd-hfpp-left: Invariant-summand sum inherits HFPP from left summand (sum-nd)
public theorem cert774dc1851bd06391 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-not-homogeneous: Invariant-summand sum is not homogeneous (sum-nd)
public theorem certab3c8a69b86a13bc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno) hh
-- sum-nd-open-orbits-right: Invariant-summand sum reflects open orbits to right summand (sum-nd)
public theorem cert9ff65738525c9e3c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).2)
-- sum-nlc-lc-symmetry: Symmetry properties of a disjoint sum of a nowhere locally compact and a locally compact space
public theorem cert5de7b52be87d72eb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_nowhereLocallyCompact_locallyCompact.2 ⟨h3, h4⟩⟩
-- sum-not-path-connected: A disjoint sum of two nonempty spaces is not path connected
public theorem cert2b72ebcf40f0cd3a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.PathPreconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_pathPreconnectedSpace_sum
-- sum-open-orbits: A disjoint sum has open orbits if and only if both summands do
public theorem certc6c409f4c6ae35f3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) ↔ (TopologyByExample.OpenOrbitsSpace X) ∧ (TopologyByExample.OpenOrbitsSpace Y) :=
    TopologyByExample.OpenProblemTheorems.openOrbitsSpace_sum_iff
-- sum-p-space: Disjoint sums of two P-spaces are P-spaces
public theorem certad41222b1d7df3bf (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PSpace X] [_inst3 : TopologyByExample.PSpace Y] :
    TopologyByExample.PSpace (X ⊕ Y) :=
    TopologyByExample.PSpace.sum
-- sum-paracompact: A disjoint sum is paracompact iff both summands are
public theorem cert2c84923c348b2465 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (ParacompactSpace (X ⊕ Y)) ↔ (ParacompactSpace X) ∧ (ParacompactSpace Y) :=
    TopologyByExample.paracompactSpace_sum_iff
-- sum-pseudocompact: A disjoint sum is pseudocompact iff both summands are
public theorem certbc427e83d7ecd7f6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.PseudocompactSpace (X ⊕ Y)) ↔ (TopologyByExample.PseudocompactSpace X) ∧ (TopologyByExample.PseudocompactSpace Y) :=
    TopologyByExample.pseudocompactSpace_sum_iff
-- sum-punctiform: A disjoint sum is punctiform iff both summands are
public theorem cert96b9ee995a505089 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.PunctiformSpace (X ⊕ Y)) ↔ (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.PunctiformSpace Y) :=
    TopologyByExample.PolishSpaces.sum_punctiform_iff
-- sum-r0: A disjoint sum is R₀ iff both summands are
public theorem certf91a807e52c2226d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (R0Space (X ⊕ Y)) ↔ (R0Space X) ∧ (R0Space Y) :=
    TopologyByExample.r0Space_sum_iff
-- sum-scattered: A disjoint sum is scattered iff both summands are
public theorem cert82c583ea289b860b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.scatteredSpace_sum_iff
-- sum-semiregular: A disjoint sum is semiregular iff both summands are
public theorem cert3cefdd42ce96ad51 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.SemiregularSpace (X ⊕ Y)) ↔ (TopologyByExample.SemiregularSpace X) ∧ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.semiregularSpace_sum_iff
-- sum-sequential: Disjoint union is sequential iff both summands are
public theorem cert3fa7522fac8c02bc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (SequentialSpace (X ⊕ Y)) ↔ (SequentialSpace X) ∧ (SequentialSpace Y) :=
    TopologyByExample.CompactHausdorff.sum_sequential_iff
-- sum-sequentially-discrete: Sequential discreteness in disjoint sums
public theorem cert796419155f9d206e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.SequentiallyDiscreteSpace (X ⊕ Y)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.SequentiallyDiscreteSpace Y) :=
    TopologyByExample.sequentiallyDiscreteSpace_sum_iff
-- sum-sigma-locally-finite-k-network-reflects: A summand of a sum with a $\sigma$-locally finite $k$-network has one
public theorem cert4f53d611ad1a752f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.SigmaLocallyFiniteKNetwork (X ⊕ Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ ((TopologyByExample.SigmaLocallyFiniteKNetwork (X ⊕ Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_right_of_sum X Y _ _ h⟩
-- sum-totally-path-disconnected: A disjoint sum is totally path disconnected iff both summands are
public theorem cert44f8ad5255b186cb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_sum_iff
-- sum-urysohn: A disjoint sum is Urysohn iff both summands are
public theorem cert26c52d20c77266f1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (T25Space (X ⊕ Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
    TopologyByExample.t25Space_sum_iff
-- sum-weakly-infinite-dimensional: A disjoint sum is weakly infinite-dimensional iff both summands are
public theorem cert54944bbce1679e54 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.WeaklyInfiniteDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) :=
    TopologyByExample.PolishSpaces.sum_weaklyInfiniteDimensional_iff
-- sum-weakly-locally-compact: A disjoint sum is weakly locally compact iff both summands are
public theorem cert8d6621102a066e6f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (WeaklyLocallyCompactSpace (X ⊕ Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.weaklyLocallyCompactSpace_sum_iff
-- symmetrizable-implies-weakly-first-countable: Symmetrizable spaces are weakly first countable
public theorem cert68a6832d923a99af (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm
-- t1-dispersion-point-implies-totally-path-disconnected: T₁ spaces with a dispersion point are totally path disconnected
public theorem certe3e6344eec18664b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
-- t1-implies-r0: T₁ spaces are R₀
public theorem certeb5184339cbb2b83 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space
-- t1-markov-rothberger-implies-countable: A space that is T₁ and Markov Rothberger is countable
public theorem cert49f30b9b27f60e00 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)
-- t1-nonempty-implies-has-closed-point: Every nonempty T₁ space has a closed point
public theorem cert947325772d2882f4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space
-- t1-well-filtered-coherent-first-countable-implies-kc: First-countable well-filtered coherent T₁ spaces are KC
public theorem cert32234014989d9260 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.WellFilteredSpace X] [_inst3 : TopologyByExample.CoherentSpace X] [_inst4 : FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.HarvestedImplications.kc_of_t1_wellFiltered_coherent_firstCountable
-- t2-hereditarily-lindelof-implies-gdelta-points: Points of a hereditarily Lindelöf Hausdorff space are $G_\delta$
public theorem cert9a181f83b0c08d2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof
-- t2-implies-closed-retracts: Hausdorff spaces have closed retracts
public theorem certd6df041a43fc08cf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2
-- t2-implies-r1: Hausdorff spaces are R₁
public theorem cert724dfc17c59b8710 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] :
    R1Space X :=
    inferInstance
-- t2-sequential-implies-strongly-kc: Hausdorff sequential spaces are strongly KC
public theorem certb356bfdde510d357 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : SequentialSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.t2_sequential_stronglyKC
-- t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional: Weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional
public theorem certebdc165fb3f80bf8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : TotallyDisconnectedSpace X] [_inst3 : WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- topological-manifold-with-boundary-implies-second-countable: Topological manifolds with boundary are second countable
public theorem cert56166d50a8ba939b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1
-- topological-manifold-with-boundary-totally-disconnected-implies-discrete: A space that is a topological manifold with boundary and totally disconnected is discrete
public theorem cert9f89ef22dc1a275a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [_inst1 : TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn)
-- totally-disconnected-implies-sober: Every totally disconnected space is sober
public theorem cert9a0170ebdb45e3eb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected
-- totally-disconnected-uniquely-homogeneous-implies-strategically-k-menger: A space that is totally disconnected and uniquely homogeneous is strategically k-Menger
public theorem cert3266fc349d9c0f5a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] [_inst2 : TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T858 _ _ hn inferInstance inferInstance)
-- totally-disconnected-weakly-contractible-implies-alpha-1: A space that is totally disconnected and weakly contractible is $\alpha_{1}$
public theorem certd4a5ed0edc6d7ae3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T191 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-realcompact: A space that is totally disconnected and weakly contractible is realcompact
public theorem certb5d82c2ef2056798 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T626 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-second-category: A space that is totally disconnected and weakly contractible is of second category
public theorem cert53e5f8a398834885 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T734 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-weakly-lindelof: A space that is totally disconnected and weakly contractible is weakly Lindelöf
public theorem certfc1324755d8d9dd7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T380 _ _ inferInstance h2 hn)
-- totally-disconnected-weakly-locally-contractible-implies-alpha-1: A space that is totally disconnected and weakly locally contractible is $\alpha_{1}$
public theorem cert82b32f3f10720836 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T067 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-meta-lindelof: A space that is totally disconnected and weakly locally contractible is meta-Lindelöf
public theorem cert41f990fce2be56ff (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T081 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-submetacompact: A space that is totally disconnected and weakly locally contractible is submetacompact
public theorem certbc9481d40738e9cf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T079 _ _ hn inferInstance h2)
-- totally-path-disconnected-implies-abelian-fundamental-group: Totally path disconnected spaces have abelian fundamental groups
public theorem certa167da6768dee032 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace
-- totally-path-disconnected-implies-torsion-free-fundamental-group: Totally path disconnected spaces have torsion-free fundamental groups
public theorem cert1f37a8b06d98552f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace
-- totally-path-disconnected-implies-torsion-free-homology: Totally path disconnected spaces have torsion-free homology
public theorem cert5337ab5bcb1611ce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace
-- totally-path-disconnected-locally-path-connected-implies-discrete: Totally path disconnected, locally path connected spaces are discrete
public theorem cert9a1fd54d84bc4421 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] [_inst2 : LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology
-- totally-path-disconnected-open-path-components-implies-discrete: Totally path disconnected spaces with open path components are discrete
public theorem cert270f6bf7bdb558a4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    DiscreteTopology X :=
    TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2
-- totally-path-disconnected-ultraparacompact-implies-k2-hausdorff: A space that is totally path disconnected and ultraparacompact is $k_2$-Hausdorff
public theorem cert3f99aae7212bd40b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T274 _ _ hn inferInstance inferInstance)
-- totally-path-disconnected-weakly-contractible-implies-unique-sequential-limits: A space that is totally path disconnected and weakly contractible has unique sequential limits
public theorem cert1c321eef5814da6c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T587 _ _ inferInstance hn h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-countably-paracompact: A space that is totally path disconnected and weakly locally contractible is countably paracompact
public theorem cert96cca062054622b9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T579 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-k2-hausdorff: A space that is totally path disconnected and weakly locally contractible is $k_2$-Hausdorff
public theorem cert6889e36bfaf9e2af (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T439 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-kc-space: A space that is totally path disconnected and weakly locally contractible is KC
public theorem cert72af3adb4c51a8e1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T444 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-not-contains-beta-nat: A space that is totally path disconnected and weakly locally contractible does not contain a copy of $\beta\mathbb{N}$
public theorem certcb33832d3f96ecd5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T526 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-quasi-sober: A space that is totally path disconnected and weakly locally contractible is quasi-sober
public theorem certe34c28ab3ff705fd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T370 _ _ hn inferInstance h2)
-- totally-separated-implies-t2: Totally separated spaces are Hausdorff
public theorem cert8d14c0528f3ab390 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
-- totally-separated-weakly-contractible-implies-finitely-many-orbits: A space that is totally separated and weakly contractible has finitely many homeomorphism orbits
public theorem cert1a82c1c3b7a9cbe2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T695 _ _ hn inferInstance h2)
-- tower-number-at-most-continuum: The tower number is at most the continuum
noncomputable example := @TopologyByExample.towerNumber_le_continuum
assert_standard_axioms TopologyByExample.towerNumber_le_continuum
-- truncated-bounded-metric: Truncation gives an equivalent bounded metric
noncomputable example := @TopologyByExample.BoundedMetrics.cappedMetric_spec
assert_standard_axioms TopologyByExample.BoundedMetrics.cappedMetric_spec
-- ultraconnected-implies-dim-at-most-one: Ultraconnected spaces have dimension at most one
public theorem cert4ccb2161e7f54f59 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_ultraconnected
-- ultraconnected-implies-normal: Ultraconnected spaces are normal
public theorem cert36ce39dd53abaef4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance
-- ultraconnected-implies-strongly-collectionwise-normal: Ultraconnected spaces are strongly collectionwise normal
public theorem cert38522226f415c843 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected
-- ultrametrizable-implies-ultranormal: Ultrametrizable spaces are ultranormal
public theorem certe984eaf66dfdbd3d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultranormal_of_ultrametrizable
-- ultranormal-implies-normal: Ultranormal spaces are normal
public theorem cert149428de64caa409 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal
-- ultranormal-implies-weakly-infinite-dimensional: Ultranormal spaces are weakly infinite-dimensional
public theorem certd3f6578d2f5deaf0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltranormalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.SatV3.weaklyInfiniteDimensional_of_ultranormal
-- uniform-cone-arc-connected: Uniform-height cones over Hausdorff spaces are arc connected
public theorem certeb1445819716fa75 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.arcConnectedSpace
-- uniform-cone-corson-compact: Uniform-height cones and Corson compactness
public theorem cert96276c67cfa374ee (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.CorsonCompactSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_corsonCompact_iff
-- uniform-cone-countable-tightness-reflection: Countable tightness of a uniform-height cone passes to the base
public theorem cert7d8e161cefd680f9 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.SatV3.countablyTightSpace_of_uniformCone
-- uniform-cone-countable-tightness: Uniform-height cones over compact Hausdorff spaces and countable tightness
public theorem cert56d32f3cb53cf37e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X))) ∧ ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mpr h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mp h3⟩
-- uniform-cone-countably-metacompact: Uniform-height cones and countable metacompactness
public theorem cert732e55f3cccfef11 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace, fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace_of⟩
-- uniform-cone-dyadic: Uniform-height cones over dyadic compacta are dyadic
public theorem certf43926a60c7ebd45 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] :
    TopologyByExample.DyadicSpace (TopologyByExample.UniformCone X) :=
    TopologyByExample.CompactHausdorff.uniformCone_dyadic
-- uniform-cone-first-countable: Uniform-height cones and first countability
public theorem cert4772f4f373b3c870 (X : Type u) [_inst0 : TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.UniformCone X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.UniformCone.firstCountableTopology_iff
-- uniform-cone-hereditarily-lindelof: Uniform-height cones and hereditary Lindelöfness
public theorem certb959a97baf620456 (X : Type u) [_inst0 : TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.UniformCone X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.SatW1.uniformCone_hereditarilyLindelofSpace_iff
-- uniform-cone-lindelof: Uniform-height cones and the Lindelöf property
public theorem cert336c7fbdc6ecb2d6 (X : Type u) [_inst0 : TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.UniformCone X)) ↔ (LindelofSpace X) :=
    TopologyByExample.UniformCone.lindelofSpace_iff
-- uniform-cone-locally-path-connected-reflection: Local path connectedness of a uniform-height cone passes to its original space
public theorem cert380feabaff8b3e6d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyPathConnectedSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.locallyPathConnectedSpace_of
-- uniform-cone-not-completely-normal: Uniform-height cones over non-perfectly-normal spaces are not completely normal
public theorem cert28a7a81192281604 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (PerfectlyNormalSpace X)) :=
    fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnp hq
-- uniform-cone-not-linearly-orderable: Uniform-height cones over infinite spaces are not linearly orderable
public theorem cert7d0a86a1fc620929 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∃ o : LinearOrder (TopologyByExample.UniformCone X), @OrderTopology (TopologyByExample.UniformCone X) _ o.toPreorder) → (Finite X)) :=
    fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_linearlyOrderable_of_not_finite hnp hq
-- uniform-cone-not-zero-dimensional: Uniform-height cones over nonempty spaces are not zero-dimensional
public theorem cert34256ef19e43cafa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional
-- uniform-cone-second-countable: Uniform-height cones preserve second countability
public theorem cert640304658cd4b942 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.UniformCone X) :=
    TopologyByExample.UniformCone.secondCountableTopology
-- uniform-cone-separable: Uniform-height cones and separability
public theorem cert3aca84cacb149c37 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.UniformCone.separableSpace_iff
-- uniform-cone-sequentially-compact: Uniform-height cones and sequential compactness
public theorem cert60cab0102c5ebd27 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.UniformCone X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.UniformCone.seqCompactSpace_iff
-- uniform-cone-sigma-compact: Uniform-height cones and σ-compactness
public theorem certe410e6d7d3ebed8a (X : Type u) [_inst0 : TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.UniformCone X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.UniformCone.sigmaCompactSpace_iff
-- uniform-cone-t0: Uniform-height cones and T₀
public theorem certe11f4dbd57753576 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T0Space X) → (T0Space (TopologyByExample.UniformCone X))) ∧ ((T0Space (TopologyByExample.UniformCone X)) → (T0Space X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.t0Space, fun _ ↦ TopologyByExample.UniformCone.t0Space_of⟩
-- uniform-cone-t2: Uniform-height cones preserve the Hausdorff property
public theorem certc47b9e2420b6ccea (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] :
    T2Space (TopologyByExample.UniformCone X) :=
    inferInstance
-- uniform-cone-urysohn: Uniform-height cones and the Urysohn property
public theorem cert05dfb8c6a9023841 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T25Space X) → (T25Space (TopologyByExample.UniformCone X))) ∧ ((T25Space (TopologyByExample.UniformCone X)) → (T25Space X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.t25Space, fun _ ↦ TopologyByExample.UniformCone.t25Space_of⟩
-- unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected: Spaces with unique sequential limits and fewer than continuum many points are totally path disconnected
public theorem certf8591cd792544cc5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) [_inst1 : TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum h1
-- uniquely-homogeneous-implies-homogeneous: Uniquely homogeneous spaces are homogeneous
public theorem cert3e82223ad8548ed8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous
-- urysohns-lemma: Urysohn's lemma
noncomputable example := @exists_continuous_zero_one_of_isClosed
assert_standard_axioms exists_continuous_zero_one_of_isClosed
-- w-space-hemicompact-implies-weakly-locally-compact: Hemicompact $W$-spaces are weakly locally compact
public theorem cert98b97456d149decb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WSpace X] [_inst2 : TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.wSpace_hemicompact_weaklyLocallyCompact
-- w-space-implies-alpha-1: Every $W$-space is $\alpha_1$
public theorem certb459e507e1686662 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.WSpace.alpha
-- weakly-contractible-implies-not-empty-space-property: A space that is weakly contractible is nonempty
public theorem certc63cc3427627b726 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)
-- weakly-contractible-zero-dimensional-implies-homogeneous: A space that is weakly contractible and zero-dimensional is homogeneous
public theorem cert2401cbbd0d179352 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-p-space: A space that is weakly contractible and zero-dimensional is a P-space
public theorem cert58a98f96ec505484 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.PSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T486 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-weakly-first-countable: A space that is weakly contractible and zero-dimensional is weakly first countable
public theorem certcf88b201b39ec0fc (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.RadialMore.Weak X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T254 _ _ h1 hn inferInstance)
-- weakly-lindelof-sigma-locally-finite-base-implies-second-countable: A weakly Lindelöf space with a σ-locally finite base is second countable
public theorem cert62cbe06dd6251fe6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WeaklyLindelofSpace X] [_inst2 : TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.WeaklyLindelofSpace.second_countable
-- weakly-locally-compact-nowhere-locally-compact-implies-subsingleton: Weak local compactness and nowhere local compactness
public theorem cert0bf29f0d718741d2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompact_nowhere
-- weakly-locally-compact-product-cofinitely-compact: A weakly locally compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
-- weakly-locally-compact-t2-gdelta-points-implies-first-countable: Locally compact Hausdorff spaces with $G_\delta$ points are first countable
public theorem cert5e3ba7905ab97836 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3
-- weakly-locally-contractible-implies-weakly-locally-simply-connected: Weakly locally contractible spaces are weakly locally simply connected
public theorem certc85519f94c3a80af (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_weak h1
-- wedge-acyclic-reflects: A closed-point wedge reflects acyclicity to its summands
public theorem certa2d032bc8fa8d751 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AcyclicSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AcyclicSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_left_of_wedge h, fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_right_of_wedge h⟩
-- wedge-baire: Closed-point wedge sum preserves being a Baire space
public theorem cert81cce3891ec753f4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((BaireSpace X) → (BaireSpace Y) → (BaireSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    TopologyByExample.wedge_baireSpace
-- wedge-corson-compact: Closed-point wedges and Corson compactness
public theorem cert6f261eeabee27b79 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.CorsonCompactSpace Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).2⟩
-- wedge-countable-extent: Closed-point wedge sum preserves countable extent
public theorem certee9cbc9aec28b4b8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.wedge_countableExtent
-- wedge-countable-tightness: Closed-point wedges and countable tightness
public theorem cert4a6c2b1af2b76c3d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).2⟩
-- wedge-countable: Countability and closed-point wedges
public theorem certff7427daee7bfb68 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable X) → (Countable Y) → (Countable (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).2⟩
-- wedge-d-space: A closed-point wedge is a $d$-space iff both summands are
public theorem cert5033b293636098c9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace X) → (TopologyByExample.DSpace Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.dSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).2⟩
-- wedge-dispersion-t1-t1: Closed-point wedges of T₁ and T₁ dispersion-point spaces have a dispersion point
public theorem certf49ec0023d7b5790 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (T1Space Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_t1_t1
-- wedge-dispersion-ultra-ultra: Closed-point wedges of ultraconnected and ultraconnected dispersion-point spaces have a dispersion point
public theorem certe7d663493eeceb78 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_ultraconnected_ultraconnected
-- wedge-embeddable-in-real-line-reflects: Closed-point wedges reflect embeddability in the real line
public theorem certa774f4502af9db1a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EmbeddableInRealLine X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EmbeddableInRealLine Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_right (X := X)⟩
-- wedge-frechet-urysohn: Closed-point wedges and the Fréchet–Urysohn property
public theorem cert4fa14bad86583ac0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace X) → (FrechetUrysohnSpace Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).2⟩
-- wedge-functionally-hausdorff: Closed-point wedges and functionally Hausdorff
public theorem certa991d2692492f0fc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FunctionallyHausdorffSpace Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FunctionallyHausdorffSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FunctionallyHausdorffSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).2⟩
-- wedge-has-closed-point: Closed-point wedges have a closed point
public theorem cert511a194df2e2e159 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    TopologyByExample.ClosedPointWedge.hasClosedPoint
-- wedge-hereditarily-separable: Closed-point wedges and hereditary separability
public theorem cert582ccc9aa8413c07 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).2⟩
-- wedge-no-closed-point: The wedge when a summand has no closed point
public theorem cert17e415acd1418727 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) ∨ (Subsingleton (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint Y) ∨ (Subsingleton (TopologyByExample.ClosedPointWedge X Y))) :=
    ⟨or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.1)), or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.2))⟩
-- wedge-no-isolated-point: Closed-point wedges of crowded spaces have no isolated points
public theorem cert2d8c70d6f64ec8fb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
    fun hX hY h ↦ by let := hX; let := hY; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun h1 ↦ Classical.byContradiction fun h2 ↦ TopologyByExample.PolishSpaces.wedge_not_hasIsolatedPoint h1 h2 h
-- wedge-normal: Closed-point wedges and normal
public theorem cert4aaf8b16e2af1a90 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace X) → (NormalSpace Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).2⟩
-- wedge-not-biconnected-left: Wedging a connected space without a dispersion point with a connected nontrivial space is not biconnected
public theorem cert230720647f5d7ed6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasDispersionPoint X)) :=
    fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_left hnd hb
-- wedge-not-homogeneous-lc-nlc: Closed-point wedges mixing locally compact and nowhere locally compact summands are not homogeneous
public theorem cert1aed4f0ae253d1d6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; let := hnlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
-- wedge-not-nlc-lc-crowded: Closed-point wedges with a crowded locally compact Hausdorff summand are not nowhere locally compact
public theorem cert50fa28cc8f4dea75 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left (Y := Y) hno hnlc
-- wedge-nowhere-locally-compact: Closed-point wedges of nowhere locally compact spaces
public theorem cert1ba8abff88fec7d4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_nowhereLocallyCompact
-- wedge-punctiform: Closed-point wedges and punctiformity
public theorem cert460b495a35636d21 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace X) → (TopologyByExample.PunctiformSpace Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PunctiformSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_punctiform_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).2⟩
-- wedge-sigma-compact: Closed-point wedges and σ-compactness
public theorem cert3e4993495978bfca (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace X) → (SigmaCompactSpace Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).2⟩
-- wedge-sober: A closed-point wedge is sober iff both summands are
public theorem certb771ed6c764363e8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace X) → (TopologyByExample.SoberSpace Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.SoberSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.SoberSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.soberSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).2⟩
-- wedge-strongly-connected: Closed-point wedges and strongly connected
public theorem certe63e27e1d1613fec (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.StronglyConnectedSpace Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).2⟩
-- wedge-t0: Closed-point wedges and T₀
public theorem cert2c7a6b52c2fe61a5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space X) → (T0Space Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t0Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).2⟩
-- wedge-t2: Closed-point wedges and Hausdorff
public theorem cert377b10b0ea18329b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (T2Space Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t2Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).2⟩
-- wedge-totally-disconnected: Closed-point wedges and totally disconnected
public theorem certe696ee831589728d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).2⟩
-- wedge-weakly-infinite-dimensional: Closed-point wedges and weak infinite-dimensionality
public theorem cert341262c4c17b998d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).2⟩
-- wedge-zero-dimensional: Closed-point wedges and zero-dimensional
public theorem certb88c1228e54721e5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace X) → (ZeroDimensionalSpace Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).2⟩
-- weight-at-most-c-implies-density-at-most-c: A space that has weight at most $\mathfrak{c}$ has density at most continuum
public theorem certdac2fb3ee205d432 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WeightAtMostContinuum X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_1 _ _ inferInstance hn)
-- well-order-not-perfectly-normal: A well order in which countable sets are bounded is not perfectly normal
noncomputable example := @TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
assert_standard_axioms TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
-- zero-dimensional-implies-countable-dimensional: Zero-dimensional spaces are countable-dimensional
public theorem cert02f6aebb14909835 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional
-- zero-dimensional-polish-torsion-homeo-implies-finite: Zero-dimensional Polish spaces with a torsion homeomorphism group are finite
public theorem certc07c63ab9739a35c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : ZeroDimensionalSpace X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_torsion_finite
-- zero-dimensional-t0-implies-totally-separated: Zero-dimensional T₀ spaces are totally separated
public theorem cert6c67dfe6990e947c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] [_inst2 : T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Theorems03
