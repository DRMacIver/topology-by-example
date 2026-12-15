/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardCountDuplicate
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardNovakPowers
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardStoneWilansky
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Cardinals.StandardWedge
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CoreOnePointTransfers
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CoarseSeparation
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CorkscrewDispersionTreeIrregularLatticeRudin
public import TopologyByExample.Spaces.CountableCofinalityTopology
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CountableSubsetsOmegaOne
public import TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne
public import TopologyByExample.Spaces.DeletedOrdinalCompactification
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionTailRudinDowker
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.Gustin
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MinimalHausdorffIdentification
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Spaces.NonUrysohnMinimal
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.OmegaOnePointMillerSet
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenNatSierpinskiCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RefinedErdosInfinity
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UncountablePetalBouquet
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWOrderedRegions
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarmonicSequenceIllustrations
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamZfcHarvest
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalMoreThin
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MichaelLocal
public import TopologyByExample.Theorems.MiscMoreEmbedding
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalPerfectNormality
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
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialCountablyMetacompact
public import TopologyByExample.Theorems.RadialMetricArcs
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.RealSubspaceEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.SecondLimitOrdinal
public import TopologyByExample.Theorems.SeparableCompression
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
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SplittingNumber
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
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
public import TopologyByExample.Theorems.TightMorePowers
public import TopologyByExample.Theorems.TodorcevicPart02
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 10)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces10

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- countable-ordinal-spaces: Countable ordinal spaces
noncomputable example (α : Ordinal.{0}) : TopologicalSpace (Set.Iio α) := inferInstance
-- Family value countable-ordinal-spaces/compact: compact = true when successor
example (α : Ordinal.{0}) (h_successor : ¬Order.IsSuccLimit α) :
    CompactSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.compactSpace h_successor
-- Family value countable-ordinal-spaces/countable: countable = true when countable
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) :
    Countable (Set.Iio α) :=
    inferInstance
-- Family value countable-ordinal-spaces/linearly-orderable: linearly-orderable = true
example (α : Ordinal.{0}) :
    ∃ o : LinearOrder (Set.Iio α), @OrderTopology (Set.Iio α) _ o.toPreorder :=
    TopologyByExample.OrdinalSpace.linearlyOrderable
-- Family value countable-ordinal-spaces/nonempty: nonempty = true when above-omega
example (α : Ordinal.{0}) (h_above_omega : Ordinal.omega0 < α) :
    Nonempty (Set.Iio α) :=
    ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- Family value countable-ordinal-spaces/not-compact: compact = false when limit
example (α : Ordinal.{0}) (h_limit : (Order.IsSuccLimit α)) :
    ¬(CompactSpace (Set.Iio α)) :=
    TopologyByExample.OrdinalSpace.not_compactSpace h_limit
-- Family value countable-ordinal-spaces/not-discrete: discrete = false when above-omega
example (α : Ordinal.{0}) (h_above_omega : Ordinal.omega0 < α) :
    ¬(DiscreteTopology (Set.Iio α)) :=
    TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- Family value countable-ordinal-spaces/ordinal-space: ordinal-space = true
example (α : Ordinal.{0}) :
    TopologyByExample.OrdinalTopologySpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.ordinalTopology
-- Family value countable-ordinal-spaces/scattered: scattered = true
example (α : Ordinal.{0}) :
    TopologyByExample.ScatteredSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.scatteredSpace
-- Family value countable-ordinal-spaces/weakly-locally-compact: weakly-locally-compact = true
example (α : Ordinal.{0}) :
    WeaklyLocallyCompactSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- beta-half-line-identified-pair
noncomputable example : TopologicalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := inferInstance
-- beta-half-line-identified-pair: compact = true
public theorem certf5e7e233a38b5c9b : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
-- beta-half-line-identified-pair: connected = true
public theorem cert45b8d504eb3287e9 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
-- beta-half-line-identified-pair: contains-beta-nat = true
public theorem certd8c6a36c3010ab9a : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
-- beta-half-line-identified-pair: countable-chain-condition = false
public theorem cert6a60bf95202ad44a : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
-- beta-half-line-identified-pair: f-space = false
public theorem cert19f2728ff152d15a : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
-- beta-half-line-identified-pair: has-countable-dispersion-set = false
public theorem cert6c0119ee2685c672 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_hasCountableDispersionSet
-- beta-half-line-identified-pair: has-nontrivial-convergent-sequence = false
public theorem cert019696f48f1c20ec : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
-- beta-half-line-identified-pair: locally-connected = false
public theorem cert16dfde17fe570525 : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_locallyConnectedSpace
-- beta-half-line-identified-pair: t2 = true
public theorem cert722a03162af1f5d8 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
-- beta-half-line-identified-pair: weight-at-most-c = true
public theorem cert9dfac611cbb6d3b5 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
-- Condition nonempty of beta-half-line-identified-pair
public theorem cert2c46575556a8eb01 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
-- Condition nontrivial of beta-half-line-identified-pair
public theorem certadcef058954b3799 : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
-- bridge-tree-deleted-plank
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedPlank := inferInstance
-- bridge-tree-deleted-plank: baire = false
public theorem certb88a62503f06dba4 : ¬(BaireSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_baireSpace
-- bridge-tree-deleted-plank: biconnected = true
public theorem cert0f943b9cfcfc4438 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.biconnectedSpace
-- bridge-tree-deleted-plank: cardinality-c = true
public theorem certbb09ccd739c67f4c : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedPlank = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedPlank.treeCard
-- bridge-tree-deleted-plank: closed-discrete-continuum = true
public theorem certf5b3b0478964ee9e : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedPlank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-plank: completely-regular = true
public theorem cert411d43ae41413804 : CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.completelyRegularSpace
-- bridge-tree-deleted-plank: countable-chain-condition = false
public theorem certd11dff137c6993df : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-plank: countable-tightness = false
public theorem certeaf78fbe286fd4b0 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_tightness
-- bridge-tree-deleted-plank: countably-metacompact = true
public theorem cert46ac0573f34f6de8 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.countablyMetacompactSpace
-- bridge-tree-deleted-plank: countably-paracompact = false
public theorem certfd896ec9e470aa53 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_countablyParacompactSpace
-- bridge-tree-deleted-plank: first-countable = false
public theorem certb71c9313b05a051c : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_firstCountableTopology
-- bridge-tree-deleted-plank: has-countable-dispersion-set = true
public theorem cert2d22b62ee2f20977 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-deleted-plank: has-dispersion-point = false
public theorem cert24f8c027393417f5 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_hasDispersionPoint
-- bridge-tree-deleted-plank: has-nontrivial-convergent-sequence = true
public theorem certf169b0127211cfd8 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-plank: homeomorphism-fixed-point-property = true
public theorem certdd6200575aee9990 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-deleted-plank: homogeneous = false
public theorem certc1d8935317f18db0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_homogeneousSpace
-- bridge-tree-deleted-plank: metacompact = false
public theorem cert137aa8424679ea97 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_metacompactSpace
-- bridge-tree-deleted-plank: normal = false
public theorem cert0b99d86a58fede5b : ¬(NormalSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_normalSpace
-- bridge-tree-deleted-plank: pseudocompact = false
public theorem cert993fdf9b46fa213f : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_pseudocompactSpace
-- bridge-tree-deleted-plank: radial = false
public theorem cert8c8124657dbda6e9 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-plank: second-category = false
public theorem cert4da23cd5f2861727 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedPlank)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-plank: separable = false
public theorem cert1cda65fb71659a07 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_separableSpace
-- bridge-tree-deleted-plank: sequentially-discrete = false
public theorem cert06d4097b78e37c84 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-plank: t2 = true
public theorem cert1133e900852c5351 : T2Space TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.t2Space
-- Condition nonempty of bridge-tree-deleted-plank
public theorem cert4ef621409423affa : Nonempty TopologyByExample.BridgeProfiles.DeletedPlank :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-plank
public theorem cert3c09eae9c4e6b538 : Nontrivial TopologyByExample.BridgeProfiles.DeletedPlank :=
    inferInstance
-- bridge-tree-point
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Point := inferInstance
-- bridge-tree-point: baire = false
public theorem cert6b154e08a867adaa : ¬(BaireSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_baireSpace
-- bridge-tree-point: biconnected = true
public theorem cert17612de152f7b8ec : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.biconnectedSpace
-- bridge-tree-point: cardinality-c = true
public theorem cert3081bd1bc3765c5d : Cardinal.mk TopologyByExample.BridgeProfiles.Point = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Point.treeCard
-- bridge-tree-point: closed-discrete-continuum = true
public theorem certe99dbea9d1888987 : ∃ s : Set TopologyByExample.BridgeProfiles.Point, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-point: countable-chain-condition = false
public theorem cert503f5466b0c23e4c : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Point), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-point: countable-tightness = true
public theorem cert3527f555f7486422 : TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.tight_of_first
-- bridge-tree-point: first-countable = false
public theorem certab5d5406a6ef89f4 : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_firstCountableTopology
-- bridge-tree-point: has-countable-dispersion-set = true
public theorem cert734c3a9172e6f1b8 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-point: has-dispersion-point = false
public theorem certe351f301b8de6567 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_hasDispersionPoint
-- bridge-tree-point: has-nontrivial-convergent-sequence = true
public theorem cert4b954d9e2a0a3070 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-point: homeomorphism-fixed-point-property = true
public theorem cert9a54660c10b6aeec : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-point: homogeneous = false
public theorem cert3ea58ea374190636 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_homogeneousSpace
-- bridge-tree-point: lindelof = false
public theorem cert00d4fea1a3e4c5f7 : ¬(LindelofSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_lindelofSpace
-- bridge-tree-point: metrizable = false
public theorem cert56a7efcd32c0fdbe : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_metrizableSpace
-- bridge-tree-point: paracompact = true
public theorem cert13a7e56deac7346e : ParacompactSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.paracompactSpace
-- bridge-tree-point: perfectly-normal = true
public theorem certa4e88d258a386c0d : PerfectlyNormalSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.perfectlyNormalSpace
-- bridge-tree-point: second-category = false
public theorem cert05fe723a3ee0f62c : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Point)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-point: separable = false
public theorem cert02c7560389fde696 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_separableSpace
-- bridge-tree-point: sequential = false
public theorem cert3795f2208556ac3c : ¬(SequentialSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-point: sequentially-discrete = false
public theorem cert7973e76c01c2331e : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_sequentiallyDiscreteSpace
-- bridge-tree-point: t2 = true
public theorem cert843620516b62ff3b : T2Space TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.t2Space
-- Condition nonempty of bridge-tree-point
public theorem certfe2e9e4ea839714a : Nonempty TopologyByExample.BridgeProfiles.Point :=
    inferInstance
-- Condition nontrivial of bridge-tree-point
public theorem cert4635c5515e02a0c8 : Nontrivial TopologyByExample.BridgeProfiles.Point :=
    inferInstance
-- circle-cross-sphere
noncomputable example : TopologicalSpace (Circle × TopologyByExample.EuclSphere 2) := inferInstance
-- circle-cross-sphere: euler-characteristic-zero = true
public theorem certd2d05470be1bc2e3 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.CircleSphereStick.eulerProduct
-- circle-cross-sphere: torsion-free-homology = true
public theorem cert05b5f8f84d32cc5b : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.CircleSphereStick.torsionFreeProduct
-- circle-cross-three-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTube3 := inferInstance
-- circle-cross-three-sphere-oscillating-wedge: aspherical = false
public theorem cert0cab5ac88ed1cb1f : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.asph
-- circle-cross-three-sphere-oscillating-wedge: compact = true
public theorem cert2dc169dab694be8a : CompactSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.compact
-- circle-cross-three-sphere-oscillating-wedge: connected = true
public theorem cert03946227de1fd209 : PreconnectedSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.connected
-- circle-cross-three-sphere-oscillating-wedge: cw-complex = true
public theorem certd05674fbd95dac22 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.cw
-- circle-cross-three-sphere-oscillating-wedge: euler-characteristic-zero = true
public theorem cert75c7e727c5a082bb : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.euler
-- circle-cross-three-sphere-oscillating-wedge: finite-fundamental-group = false
public theorem certc3dc4b15a0a2cce0 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.finite
-- circle-cross-three-sphere-oscillating-wedge: finitely-many-orbits = false
public theorem certa8f2b65ff6313a24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.orbits
-- circle-cross-three-sphere-oscillating-wedge: fixed-point-property = false
public theorem cert1796289e906edbc0 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.fpp
-- circle-cross-three-sphere-oscillating-wedge: h-space = true
public theorem cert719fb5cdccecb1a4 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hspace
-- circle-cross-three-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert19ea219dd00d1efe : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hfpp
-- circle-cross-three-sphere-oscillating-wedge: torsion-free-fundamental-group = true
public theorem cert4da875a6605e804b : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.torsion
-- circle-cross-three-sphere-oscillating-wedge: torsion-free-homology = true
public theorem cert6f4de3e0a96e3d0e : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hom
-- Condition nonempty of circle-cross-three-sphere-oscillating-wedge
public theorem certf807eb74d0c87fc5 : Nonempty TopologyByExample.Wild.WTube3 :=
    inferInstance
-- circle-rp3-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) := inferInstance
-- circle-rp3-cylinder: homogeneous = false
public theorem certff3c31939840ea83 : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectiveThreeSpaceCircle
-- closed-annulus
noncomputable example : TopologicalSpace (Circle × unitInterval) := inferInstance
-- closed-annulus: dim-at-most-one = false
public theorem cert8aae5a113013a881 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) :=
    TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
-- closed-annulus: finitely-many-orbits = true
public theorem cert6ea81bf4f99de87b : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) :=
    TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
-- closed-annulus: homogeneous = false
public theorem cert2edf4f808d3e2f59 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) :=
    TopologyByExample.circle_prod_unitInterval_not_homogeneous
-- closed-interval-two-points
noncomputable example : TopologicalSpace TopologyByExample.IntervalTwoPoints.Space := inferInstance
-- closed-interval-two-points: countable-dense-homogeneous = false
public theorem cert245020277fb9057e : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
    TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
-- Result closed-interval-two-points/no-ambient-homeomorphism: Homeomorphic subspaces need not be ambiently homeomorphic
noncomputable example := @TopologyByExample.BookEmbeddings.no_ambient_homeomorph
assert_standard_axioms TopologyByExample.BookEmbeddings.no_ambient_homeomorph
-- Result closed-interval-two-points/two-arrangements: Two real arrangements of an interval and two isolated points
noncomputable example := @TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
assert_standard_axioms TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
-- cofinite-nat-chain
noncomputable example : TopologicalSpace TopologyByExample.CofiniteNatChain := inferInstance
-- cofinite-nat-chain: coherent = true
public theorem cert9865a332ba727485 : TopologyByExample.CoherentSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_coherentSpace
-- cofinite-nat-chain: compact = false
public theorem cert535d9c53f9bb38aa : ¬(CompactSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.CofiniteNatChain.not_compactSpace
-- cofinite-nat-chain: countable = true
public theorem cert47a8431f64a69adb : Countable TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.countable
-- cofinite-nat-chain: locally-compact = true
public theorem cert474737e4c9b20778 : LocallyCompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyCompactSpace
-- cofinite-nat-chain: locally-connected = true
public theorem cert098c95f5ea02f5d1 : LocallyConnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.locallyConnectedSpace
-- cofinite-nat-chain: locally-relatively-compact = true
public theorem cert48c425a2c5273179 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
-- cofinite-nat-chain: paracompact = true
public theorem cert4b06be7bad4d3293 : ParacompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.paracompactSpace
-- cofinite-nat-chain: second-countable = true
public theorem certb4d918ba0f436b3e : SecondCountableTopology TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteNatChain_secondCountableTopology
-- cofinite-nat-chain: semiregular = false
public theorem certb6d0cf41430cd4c2 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.MainClosures.cofiniteChain_not_semiregularSpace
-- cofinite-nat-chain: strongly-connected = true
public theorem cert254d1148840d0c6d : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.stronglyConnectedSpace
-- cofinite-nat-chain: totally-path-disconnected = true
public theorem cert96b9eb256333684b : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.totallyPathDisconnectedSpace
-- cofinite-nat-chain: unique-sequential-limits = false
public theorem certd1e90a0eeb98860c : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.MultipleLimits.chain ℕ
-- Condition nonempty of cofinite-nat-chain
public theorem cert8cd24dd694e8b491 : Nonempty TopologyByExample.CofiniteNatChain :=
    inferInstance
-- Condition nontrivial of cofinite-nat-chain
public theorem cert5142dc7078cdb183 : Nontrivial TopologyByExample.CofiniteNatChain :=
    inferInstance
-- cofinite-point-duplicate-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) := inferInstance
-- cofinite-point-duplicate-countable-branch-space: second-countable = false
public theorem cert06655d1943e71116 : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_weight))
-- cofinite-point-duplicate-countable-branch-space: countable-pi-weight = true
public theorem cert77fec9289ed71c4b : TopologyByExample.CountablePiWeight (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_piWeight)
-- Condition nonempty of cofinite-point-duplicate-countable-branch-space
public theorem cert74b9dae8740b1fcd : Nonempty (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    inferInstance
-- Condition nontrivial of cofinite-point-duplicate-countable-branch-space
public theorem cert61344d26575e9533 : Nontrivial (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    TopologyByExample.CountableCoreExample.duplicate_extension_nontrivial
-- cofinite-refinement-gap-grid
noncomputable example : TopologicalSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := inferInstance
-- cofinite-refinement-gap-grid: abelian-homeomorphism-group = true
public theorem cert599e008d32f9bdee : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.refined_abelian
-- cofinite-refinement-gap-grid: compact-open-homeo-group = false
public theorem certcd57c8f7887c72c6 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) :=
    TopologyByExample.Spaces.GapGrid.refined_not_cog
-- cofinite-refinement-gap-grid: hyperconnected = true
public theorem cert9539b7333aa612f6 : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.refined_hyperconnected
-- Condition nonempty of cofinite-refinement-gap-grid
public theorem certa7d54db5e0de5cbd : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    ⟨⟨⟨0, 0⟩⟩⟩
-- compact-uncountable-star
noncomputable example : TopologicalSpace TopologyByExample.CompactUncountableStar := inferInstance
-- compact-uncountable-star: arc-connected = true
public theorem cert4e7c718aa5f7b26d : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.arcConnectedSpace
-- compact-uncountable-star: cardinality-at-most-c = true
public theorem cert974d5d9c8a5d9a32 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
-- compact-uncountable-star: compact = true
public theorem certc274ca29c2ca5045 : CompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.compactSpace
-- compact-uncountable-star: completely-normal = true
public theorem certc8ad0767668332cf : CompletelyNormalSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.completelyNormalSpace
-- compact-uncountable-star: countable-chain-condition = false
public theorem cert026b02478eab3822 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
-- compact-uncountable-star: eberlein-compact = true
public theorem cert0fbe49e20099fd2e : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
-- compact-uncountable-star: first-countable = false
public theorem certfb0ab0b4ad879b19 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
-- compact-uncountable-star: has-countable-dispersion-set = false
public theorem cert57b7cb79d2deba75 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactUncountableStar_not_hasCountableDispersionSet
-- compact-uncountable-star: hereditarily-paracompact = true
public theorem certff2fca2fc59390af : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
-- compact-uncountable-star: locally-arc-connected = true
public theorem certf5b55288b93476be : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
-- compact-uncountable-star: perfectly-normal = false
public theorem cert2f8111635b9d07ca : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
-- compact-uncountable-star: t2 = true
public theorem cert1cb7780b1b571426 : T2Space TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.t2Space
-- Condition nonempty of compact-uncountable-star
public theorem cert6fbb6b9a848c1be6 : Nonempty TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.nonempty
-- Condition nontrivial of compact-uncountable-star
public theorem certe47419621c34abe8 : Nontrivial TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.nontrivial
-- cone-mrowka-qset
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- cone-mrowka-qset: arc-connected = true
public theorem cert11d0da0aea494d73 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.arcConnectedSpace
-- cone-mrowka-qset: cardinality-at-most-c = true
public theorem cert43dbe96d5c3f164c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ConeMrowkaQSet.cardinalityAtMostContinuum
-- cone-mrowka-qset: compact = true
public theorem cert3ddd47674f7ccc94 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.compactSpace
-- cone-mrowka-qset: completely-normal = true
public theorem certf825a027f23241cc (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.completelyNormalSpace
-- cone-mrowka-qset: connected = true
public theorem certe7510980ad9d048c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : PreconnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.preconnectedSpace
-- cone-mrowka-qset: first-countable = false
public theorem cert3d8ad04c8bf2d12e (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(FirstCountableTopology (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_firstCountableTopology
-- cone-mrowka-qset: frechet-urysohn = true
public theorem certa2f7e319d82bff6b (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FrechetUrysohnSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.frechetUrysohnSpace
-- cone-mrowka-qset: has-countable-dispersion-set = false
public theorem cert30f33c6b44be47cf (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.not_hasCountableDispersionSet
-- cone-mrowka-qset: hereditarily-paracompact = false
public theorem certe8b19f851600062b (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_hereditarilyParacompactSpace
-- cone-mrowka-qset: hereditarily-separable = false
public theorem certbbdd55ba4cffd906 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_hereditarilySeparableSpace
-- cone-mrowka-qset: locally-connected = false
public theorem cert287548bcaa9f2c72 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(LocallyConnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.not_locallyConnectedSpace
-- cone-mrowka-qset: separable = true
public theorem cert9df7c6d2c5e7bd3c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.separableSpace
-- cone-mrowka-qset: t2 = true
public theorem cert7b8deb5703d73f8d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.t2Space
-- cone-mrowka-qset: weight-at-most-c = true
public theorem cert18159975abaeff7f (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.weightAtMostContinuum
-- Condition nonempty of cone-mrowka-qset
public theorem certa6757195c94cf638 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.nonempty
-- Condition nontrivial of cone-mrowka-qset
public theorem cert5eda00ac21a4c13a (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.nontrivial
-- continuum-cube
noncomputable example : TopologicalSpace TopologyByExample.ContinuumCube := inferInstance
-- continuum-cube: alpha-4 = false
public theorem cert743109e663d09e3c : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube) :=
    TopologyByExample.Alpha.continuumCube
-- continuum-cube: arc-connected = true
public theorem cert3d113e3b08efcfc0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.arcConnectedSpace
-- continuum-cube: cardinality-2-to-c = true
public theorem certc88e9a1bf30f3b2f : Cardinal.mk TopologyByExample.ContinuumCube = 2 ^ Cardinal.continuum :=
    TopologyByExample.ContinuumCube.cardinality
-- continuum-cube: cardinality-c = false
public theorem cert1bf7ff1f1e384b52 : ¬(Cardinal.mk TopologyByExample.ContinuumCube = Cardinal.continuum) :=
    TopologyByExample.ContinuumCube.not_cardinalityContinuum
-- continuum-cube: compact = true
public theorem cert4b642dd87091dde1 : CompactSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.compactSpace
-- continuum-cube: completely-normal = false
public theorem cert3b0c23d681a08665 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_completelyNormalSpace
-- continuum-cube: contains-beta-nat = true
public theorem cert2868e5f58517907f : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube :=
    TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
-- continuum-cube: contractible = true
public theorem cert824b9df01452b6e5 : ContractibleSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.HomotopyMore.cube
-- continuum-cube: countable-spread = false
public theorem cert8d2d90b0445c55c0 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_countableSpread
-- continuum-cube: dyadic = true
public theorem cert93505da7eed068df : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.CompactHausdorff.continuumCube_dyadic
-- continuum-cube: fixed-point-property = true
public theorem certae9dc4a84d7c5bf7 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.fixedPointProperty
-- continuum-cube: has-countable-dispersion-set = false
public theorem cert461c1545c232a789 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ContinuumCube) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.continuumCube_not_hasCountableDispersionSet
-- continuum-cube: hereditarily-realcompact = false
public theorem certd639e90ea1467b78 : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_hereditarilyRealcompact
-- continuum-cube: homogeneous = true
public theorem cert1ddb3e5e92a5be34 : TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.homogeneous
-- continuum-cube: locally-arc-connected = true
public theorem cert28c8ad7b874dfdd7 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.locallyArcConnectedSpace
-- continuum-cube: separable = true
public theorem certe88122e66059b4f7 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.separableSpace
-- continuum-cube: sequentially-compact = false
public theorem cert17f9506268240025 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_seqCompactSpace
-- continuum-cube: strongly-kc = false
public theorem certb81f41d7d7b31e98 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_stronglyKC
-- continuum-cube: t2 = true
public theorem certc24abaa501eb0171 : T2Space TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.t2Space
-- continuum-cube: countable-pi-character = false
public theorem certc52cde1ebc8ad16f : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ContinuumCube) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_piCharacter))
-- continuum-cube: gdelta-points = false
public theorem cert62086dbe2eeeb2d2 : ¬(∀ x : TopologyByExample.ContinuumCube, IsGδ ({x} : Set TopologyByExample.ContinuumCube)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- continuum-cube: countable-tightness = false
public theorem cert9e0ea3896fbb805f : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_tightness))
-- Result continuum-cube/cardinality: The continuum cube has cardinality two to the continuum
noncomputable example := @TopologyByExample.ContinuumCube.cardinality
assert_standard_axioms TopologyByExample.ContinuumCube.cardinality
-- Result continuum-cube/sorgenfrey-plane-embeds: The Sorgenfrey plane embeds in the continuum cube
noncomputable example := @TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
assert_standard_axioms TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
-- Condition nonempty of continuum-cube
public theorem cert659167583b36e18a : Nonempty TopologyByExample.ContinuumCube :=
    inferInstance
-- Condition nontrivial of continuum-cube
public theorem cert9ddae9794bdef89a : Nontrivial TopologyByExample.ContinuumCube :=
    inferInstance
-- corkscrew-dispersion-tree-irregular-lattice-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM := inferInstance
-- corkscrew-dispersion-tree-irregular-lattice-rudin: cardinality-less-than-c = false
public theorem cert7925e59589d567a4 : ¬(Cardinal.mk TopologyByExample.S1ClusterCUrysohnNonRegNonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_cardinality_less_than_continuum
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countable-chain-condition = false
public theorem certc04486845aa20400 : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_ccc
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countable-tightness = false
public theorem cert5415d87183f51c70 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_countablyTightSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countably-metacompact = false
public theorem cert68415a8b76f817a7 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: has-dispersion-point = true
public theorem cert72ea21bad6a60209 : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-irregular-lattice-rudin: lindelof = false
public theorem certd3454fb1d112ef6f : ¬(LindelofSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_lindelofSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: regular = false
public theorem cert090b315a0e101573 : ¬(RegularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_regularSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: second-category = false
public theorem cert1f0a40aa8ab9b687 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM)) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_secondCategory
-- corkscrew-dispersion-tree-irregular-lattice-rudin: semiregular = true
public theorem certcc6fe247b3a25406 : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.semiregularSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: sequentially-discrete = false
public theorem certea0d3b2d7d9b3faa : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: strongly-connected = true
public theorem certd4996d76dbc9689d : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: subsingleton = false
public theorem certfe43ce1aac2ee6b6 : ¬(Subsingleton TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_subsingleton
-- corkscrew-dispersion-tree-irregular-lattice-rudin: urysohn = true
public theorem cert17eb48f423903ae9 : T25Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.t25Space
-- Condition nonempty of corkscrew-dispersion-tree-irregular-lattice-rudin
public theorem cert46ee120d6c1c4bde : Nonempty TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-irregular-lattice-rudin
public theorem cert6fff9e5fcb9eadf6 : Nontrivial TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.nontrivial
-- countable-cofinality-ordinals-omega1-omega
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
-- countable-cofinality-ordinals-omega1-omega: cardinality-at-most-2-to-c = true
public theorem cert0015390a17768fcf : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.countableCofinalityOrdinals_cardLeTwoPowC
-- Case 1 of countable-cofinality-ordinals-omega1-omega/cardinality-c: ch → cardinality-c = true
public theorem certe36ebc53a4a1f215 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 2 of countable-cofinality-ordinals-omega1-omega/cardinality-c: ~ch → cardinality-c = false
public theorem certd2c4ecbf772c06db : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 1 of countable-cofinality-ordinals-omega1-omega/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certcc8391abd2dcffc1 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 2 of countable-cofinality-ordinals-omega1-omega/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert45c45a08cdb7a406 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- countable-cofinality-ordinals-omega1-omega: completely-normal = true
public theorem cert7752294100b3b85d : CompletelyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: countable-chain-condition = false
public theorem cert199ff464ba07d00f : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.countableCofinalityOrdinals_not_ccc
-- countable-cofinality-ordinals-omega1-omega: first-countable = true
public theorem cert6ce58349473a70cb : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
-- countable-cofinality-ordinals-omega1-omega: perfectly-normal = false
public theorem cert4a8d2e220147f447 : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.not_perfectlyNormalSpace
-- countable-cofinality-ordinals-omega1-omega: scattered = true
public theorem cert87bd463d5994ba82 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
-- countable-cofinality-ordinals-omega1-omega: sequentially-compact = true
public theorem cert6b7b68998255963c : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: t2 = true
public theorem cert786a2dafef8566fe : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: weakly-locally-compact = false
public theorem cert985827261a37793e : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
-- countable-cofinality-ordinals-omega1-omega: zero-dimensional = true
public theorem cert75a750294838eb86 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.countableCofinality_zeroDimensional
-- Condition nonempty of countable-cofinality-ordinals-omega1-omega
public theorem cert1d3441ef16526bbf : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-dimensional-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.CountableErdosStar.Space := inferInstance
-- countable-dimensional-erdos-star: completely-metrizable = true
public theorem certabecfd98681c53f6 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.isCompletelyMetrizableSpace
-- countable-dimensional-erdos-star: countable-dimensional = true
public theorem certe927e8326a864d8a : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.countableDimensional
-- countable-dimensional-erdos-star: finite-dimensional = false
public theorem cert1b5207106a18664b : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) :=
    TopologyByExample.CountableErdosStar.not_finiteDimensional
-- countable-dimensional-erdos-star: fixed-point-property = true
public theorem certe7ca7c54ab09f7e4 : TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.fixedPointProperty
-- countable-dimensional-erdos-star: has-dispersion-point = true
public theorem cert2bd67a5900bd2235 : TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.hasDispersionPoint
-- countable-dimensional-erdos-star: rigid = false
public theorem cert95785163eaecd4e4 : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space) :=
    TopologyByExample.CountableErdosStar.not_rigid
-- countable-dimensional-erdos-star: separable = true
public theorem cert781d67af3261d5ca : TopologicalSpace.SeparableSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.separableSpace
-- Condition nonempty of countable-dimensional-erdos-star
public theorem certb22e375c900e7bcb : Nonempty TopologyByExample.CountableErdosStar.Space :=
    ⟨TopologyByExample.CountableErdosStar.tip⟩
-- countable-limit-ordinal
noncomputable example : TopologicalSpace (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) := inferInstance
-- member countable-limit-ordinal of countable-ordinal-spaces: hypothesis countable, above-omega, limit; witness α := (Ordinal.omega0 * 2 : Ordinal.{0})
example : Countable (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.countable_Iio_omega0_mul_two
example : Ordinal.omega0 < ((Ordinal.omega0 * 2 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.omega0_lt_omega0_mul_two
example : (Order.IsSuccLimit ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.isSuccLimit_omega0_mul_two
-- countable-limit-ordinal: countable = true, from countable-ordinal-spaces/countable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    Countable (Set.Iio α) := by
  exact inferInstance
-- countable-limit-ordinal: linearly-orderable = true, from countable-ordinal-spaces/linearly-orderable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ∃ o : LinearOrder (Set.Iio α), @OrderTopology (Set.Iio α) _ o.toPreorder := by
  exact TopologyByExample.OrdinalSpace.linearlyOrderable
-- countable-limit-ordinal: nonempty = true, from countable-ordinal-spaces/nonempty, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    Nonempty (Set.Iio α) := by
  exact ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- countable-limit-ordinal: compact = false, from countable-ordinal-spaces/not-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ¬(CompactSpace (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_compactSpace h_limit
-- countable-limit-ordinal: discrete = false, from countable-ordinal-spaces/not-discrete, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ¬(DiscreteTopology (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- countable-limit-ordinal: ordinal-space = true, from countable-ordinal-spaces/ordinal-space, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    TopologyByExample.OrdinalTopologySpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.ordinalTopology
-- countable-limit-ordinal: scattered = true, from countable-ordinal-spaces/scattered, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    TopologyByExample.ScatteredSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.scatteredSpace
-- countable-limit-ordinal: weakly-locally-compact = true, from countable-ordinal-spaces/weakly-locally-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    WeaklyLocallyCompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- countable-limit-ordinal: almost-discrete = true
public theorem cert3e3de23c2edbb2c1 : TopologyByExample.AlmostDiscreteSpace (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.almost_limit
-- Result countable-limit-ordinal/alternating-enumeration: A cluster point that is not a limit of the enumeration
noncomputable example := @TopologyByExample.BookIllustrations.alternating_sequence
assert_standard_axioms TopologyByExample.BookIllustrations.alternating_sequence
-- countable-subsets-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CountableSubsetsOmegaOne := inferInstance
-- countable-subsets-omega-one: countably-metacompact = true
public theorem cert59f30cea1bc271c0 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableSubsetsOmegaOne :=
    TopologyByExample.CountableSubsetsOmegaOne.instCountablyMetacompactSpace
-- countable-subsets-omega-one: t1 = true
public theorem certd499b6c455312a6a : T1Space TopologyByExample.CountableSubsetsOmegaOne :=
    inferInstance
-- countable-subsets-omega-one: zero-dimensional = true
public theorem cert95828e3d3684350d : ZeroDimensionalSpace TopologyByExample.CountableSubsetsOmegaOne :=
    inferInstance
-- countable-successor-ordinal
noncomputable example : TopologicalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := inferInstance
-- member countable-successor-ordinal of countable-ordinal-spaces: hypothesis countable, above-omega, successor; witness α := (Ordinal.omega0 + 1 : Ordinal.{0})
example : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
example : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
example : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
-- countable-successor-ordinal: compact = true, from countable-ordinal-spaces/compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    CompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.compactSpace h_successor
-- countable-successor-ordinal: countable = true, from countable-ordinal-spaces/countable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Countable (Set.Iio α) := by
  exact inferInstance
-- countable-successor-ordinal: linearly-orderable = true, from countable-ordinal-spaces/linearly-orderable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ∃ o : LinearOrder (Set.Iio α), @OrderTopology (Set.Iio α) _ o.toPreorder := by
  exact TopologyByExample.OrdinalSpace.linearlyOrderable
-- countable-successor-ordinal: nonempty = true, from countable-ordinal-spaces/nonempty, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Nonempty (Set.Iio α) := by
  exact ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- countable-successor-ordinal: discrete = false, from countable-ordinal-spaces/not-discrete, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ¬(DiscreteTopology (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- countable-successor-ordinal: ordinal-space = true, from countable-ordinal-spaces/ordinal-space, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    TopologyByExample.OrdinalTopologySpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.ordinalTopology
-- countable-successor-ordinal: scattered = true, from countable-ordinal-spaces/scattered, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    TopologyByExample.ScatteredSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.scatteredSpace
-- countable-successor-ordinal: weakly-locally-compact = true, from countable-ordinal-spaces/weakly-locally-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    WeaklyLocallyCompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- countable-successor-ordinal: almost-discrete = true
public theorem certfd80e95be5669155 : TopologyByExample.AlmostDiscreteSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.almost_succ
-- countable-successor-ordinal: embeddable-in-real-line = true
public theorem cert1a13fba3d8d63b3e : TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.PolishSpaces.countableSuccessorOrdinal_embeddableInRealLine
-- Result countable-successor-ordinal/bijections-from-discrete-spaces: Every discrete-domain bijection onto the convergent sequence is continuous
noncomputable example := @TopologyByExample.BookConvergentSequence.bijection_from_discrete
assert_standard_axioms TopologyByExample.BookConvergentSequence.bijection_from_discrete
-- Result countable-successor-ordinal/continuous-bijection: A continuous bijection from a discrete space
noncomputable example := @TopologyByExample.BookIllustrations.harmonic_bijection
assert_standard_axioms TopologyByExample.BookIllustrations.harmonic_bijection
-- Result countable-successor-ordinal/even-reciprocals: An open subset whose closure is not open
noncomputable example := @TopologyByExample.BookIllustrations.even_reciprocals
assert_standard_axioms TopologyByExample.BookIllustrations.even_reciprocals
-- Result countable-successor-ordinal/irrational-cuts: Irrational cuts of the convergent sequence
noncomputable example := @TopologyByExample.BookConvergentSequence.irrational_cut_clopen
assert_standard_axioms TopologyByExample.BookConvergentSequence.irrational_cut_clopen
-- countable-wedge-omega-one-plus-one
noncomputable example : TopologicalSpace TopologyByExample.CountableWedgeOmegaOne := inferInstance
-- countable-wedge-omega-one-plus-one: countable-tightness = false
public theorem cert23a2f45d7e4e061e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_countablyTightSpace
-- countable-wedge-omega-one-plus-one: k-omega-3-space = true
public theorem certea072c79ae7579af : TopologyByExample.CompactTests.KOmega true TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.kOmegaThree
-- countable-wedge-omega-one-plus-one: pseudocompact = false
public theorem cert05ee3a9efbea8b86 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_pseudocompactSpace
-- countable-wedge-omega-one-plus-one: scattered = true
public theorem certf05677835679f003 : TopologyByExample.ScatteredSpace TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.scatteredSpace
-- countable-wedge-omega-one-plus-one: separable = false
public theorem cert835d0fb7bf52b0c7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_separableSpace
-- countable-wedge-omega-one-plus-one: strongly-kc = false
public theorem cert6a10b98c1ff7d08e : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_stronglyKCSpace
-- countable-wedge-omega-one-plus-one: weakly-locally-compact = false
public theorem cert828fe3c0e0d9a7c9 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_weaklyLocallyCompactSpace
-- countable-wedge-omega-one-plus-one: well-based = true
public theorem cert1d80b1474c91045d : TopologyByExample.RadialMore.WellBased TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.wellBased
-- countable-wedge-omega-one-plus-one: zero-dimensional = true
public theorem cert7f4cd4e39c45306b : ZeroDimensionalSpace TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.zeroDimensionalSpace
-- countable-wedge-omega-one-plus-one: cardinality-aleph-one = true
public theorem certf511e797b7e692cf : Cardinal.mk TopologyByExample.CountableWedgeOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_countableWedge
-- countable-wedge-omega-one-plus-one: weight-at-most-c = true
public theorem cert7d2b68a680a1fb17 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_countableWedge.trans Cardinal.aleph_one_le_continuum)
-- countable-wedge-omega-one-plus-one: countable-pi-character = false
public theorem cert9c49c1d708b94e6d : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CountableWedgeOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_countableWedge))
-- Condition nonempty of countable-wedge-omega-one-plus-one
public theorem cert6764417d6081aa72 : Nonempty TopologyByExample.CountableWedgeOmegaOne :=
    inferInstance
-- Condition nontrivial of countable-wedge-omega-one-plus-one
public theorem cert9549aecf995597e4 : Nontrivial TopologyByExample.CountableWedgeOmegaOne :=
    inferInstance
-- deleted-ordinal-square
noncomputable example : TopologicalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
-- deleted-ordinal-square: cardinality-at-most-2-to-c = true
public theorem certa5bc41b6ea8e41a3 : Cardinal.mk TopologyByExample.DeletedOrdinalSquare ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityAtMostTwoToContinuum
-- deleted-ordinal-square: cardinality-at-most-c = true
public theorem certcead623932969cdd : Cardinal.mk TopologyByExample.DeletedOrdinalSquare ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DeletedOrdinalSquare.cardinality
-- Case 1 of deleted-ordinal-square/cardinality-c: ch → cardinality-c = true
public theorem cert5f57211a260398f2 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.continuum) :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityContinuum_of_ch
-- Case 2 of deleted-ordinal-square/cardinality-c: ~ch → cardinality-c = false
public theorem cert784c18370fb8c6b0 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.continuum)) :=
    TopologyByExample.DeletedOrdinalSquare.not_cardinalityContinuum_of_not_ch
-- Case 1 of deleted-ordinal-square/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certa7e9066ff720a056 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedOrdinalSquare < Cardinal.continuum)) :=
    TopologyByExample.DeletedOrdinalSquare.not_cardinalityLessThanContinuum_of_ch
-- Case 2 of deleted-ordinal-square/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certa74f205fbe4a54cb : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedOrdinalSquare < Cardinal.continuum) :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityLessThanContinuum_of_not_ch
-- deleted-ordinal-square: countable-chain-condition = false
public theorem cert5416cdcd50155342 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
-- deleted-ordinal-square: countable-tightness = false
public theorem cert55385dcbaa926bfe : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.TailCleanupMainClosures.deletedOrdinalSquare_not_countablyTightSpace
-- deleted-ordinal-square: finite-cantor-bendixson-rank = false
public theorem certec5243791b7fb077 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_finiteRank
-- deleted-ordinal-square: first-countable = false
public theorem cert191934544be05683 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
-- deleted-ordinal-square: normal = false
public theorem cert608b53d4441d21ee : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_normalSpace
-- deleted-ordinal-square: omega-bounded = true
public theorem cert34016b1e85985191 : ∀ s : Set TopologyByExample.DeletedOrdinalSquare, s.Countable → IsCompact (closure s) :=
    TopologyByExample.DeletedOrdinalSquare.omegaBounded
-- deleted-ordinal-square: scattered = true
public theorem cert9d1a4291519cf1f1 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare :=
    TopologyByExample.DeletedOrdinalSquare.scatteredSpace
-- deleted-ordinal-square: sequentially-compact = true
public theorem cert93d16d2cf1c70e19 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: t2 = true
public theorem cert524fe0f92c26276b : T2Space TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: weakly-locally-compact = true
public theorem cert85d05d50383e6ada : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: zero-dimensional = true
public theorem certd212b4cb2a8d2ba8 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: cardinality-aleph-one = true
public theorem certb78b13fdc4e4758a : Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.aleph 1 :=
    TopologyByExample.DeletedOrdinalSquare.cardinality
-- deleted-ordinal-square: weight-at-most-c = true
public theorem cert6a870d439a69c13d : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedOrdinalSquare :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_deletedOrdinalSquare.trans Cardinal.aleph_one_le_continuum)
-- deleted-ordinal-square: countable-pi-character = false
public theorem certd13691a0fe0b72e7 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedOrdinalSquare) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_deletedOrdinalSquare))
-- Result deleted-ordinal-square/cardinality: The cardinality is the first uncountable cardinal
noncomputable example := @TopologyByExample.DeletedOrdinalSquare.cardinality
assert_standard_axioms TopologyByExample.DeletedOrdinalSquare.cardinality
-- Result deleted-ordinal-square/stone-cech: The whole ordinal square is the Stone–Čech compactification
noncomputable example := @TopologyByExample.DeletedOrdinalSquare.existsUnique_homeomorph_stoneCech
assert_standard_axioms TopologyByExample.DeletedOrdinalSquare.existsUnique_homeomorph_stoneCech
-- Result deleted-ordinal-square/tail-constancy: Continuous metric-valued maps are constant near the missing corner
noncomputable example := @TopologyByExample.DeletedOrdinalSquare.exists_forall_tail_eq
assert_standard_axioms TopologyByExample.DeletedOrdinalSquare.exists_forall_tail_eq
-- Condition nonempty of deleted-ordinal-square
public theorem cert452b6cb5002f8e11 : Nonempty TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- Condition nontrivial of deleted-ordinal-square
public theorem cert9b62bf5918e74078 : Nontrivial TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- dieudonne-plank-aleph-one
noncomputable example : TopologicalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank := inferInstance
-- dieudonne-plank-aleph-one: alpha-1 = true
public theorem cert62cf4a9949fa8d0c : TopologyByExample.Alpha.Space .one TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.Alpha.dieudonne
-- dieudonne-plank-aleph-one: cardinality-aleph-one = true
public theorem cert97c99fd376606d65 : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.aleph 1 :=
    TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- dieudonne-plank-aleph-one: cardinality-at-most-c = true
public theorem cert029ae8588026e76e : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- dieudonne-plank-aleph-one: completely-normal = false
public theorem certb679f7413f6a3dba : ¬(CompletelyNormalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank) :=
    TopologyByExample.DieudonnePlankCardinality.alephOne_not_completelyNormal
-- dieudonne-plank-aleph-one: pseudoradial = true
public theorem cert960b6a4adfc5a93c : TopologyByExample.RadialMore.Pseudo TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.RadialMore.dieudonne
-- dieudonne-plank-aleph-one: weight-at-most-c = true
public theorem cert35767e5946dbb4ea : TopologyByExample.WeightAtMostContinuum TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_dieudonneOne.trans Cardinal.aleph_one_le_continuum)
-- dieudonne-plank-aleph-one: countable-pi-character = false
public theorem cert9230e383207f2725 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DieudonnePlankCardinality.AlephOnePlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_dieudonneOne))
-- Result dieudonne-plank-aleph-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
assert_standard_axioms TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- discrete-reals-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := inferInstance
-- dispersion-tail-rudin-dowker
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailRudinDowker := inferInstance
-- Case 1 of dispersion-tail-rudin-dowker/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem certe713274436f5ca3f : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_power
-- Case 2 of dispersion-tail-rudin-dowker/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem cert4fae7e3ea6bdc0b6 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.DispersionCardinality.rudin_not_power
-- Case 1 of dispersion-tail-rudin-dowker/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem certe6edc0658d8f9f4f : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_continuum
-- Case 2 of dispersion-tail-rudin-dowker/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert26471e1dc9c0b2f1 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum)) :=
    TopologyByExample.DispersionCardinality.rudin_not_continuum
-- dispersion-tail-rudin-dowker: cardinality-less-than-c = false
public theorem certf558e25bda99515c : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker < Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_not_lt_continuum
-- dispersion-tail-rudin-dowker: coherent = false
public theorem cert6e67f8651eaf788b : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_coherentSpace
-- dispersion-tail-rudin-dowker: countable-chain-condition = false
public theorem certdafe106db2f28d61 : ¬(∀ S : Set (Set TopologyByExample.DispersionTailRudinDowker), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_ccc
-- dispersion-tail-rudin-dowker: countable-tightness = false
public theorem cert71087f72e70b8cba : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_countablyTightSpace
-- dispersion-tail-rudin-dowker: countably-metacompact = false
public theorem cert2f92baa2ce03beb7 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_countablyMetacompactSpace
-- dispersion-tail-rudin-dowker: has-closed-point = true
public theorem cert7b88a81e34e8d837 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.hasClosedPoint
-- dispersion-tail-rudin-dowker: has-dispersion-point = true
public theorem certc40b1ede1e4b2392 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.hasDispersionPoint
-- dispersion-tail-rudin-dowker: limit-point-compact = false
public theorem cert8e1ce5be795429e2 : ¬(∀ s : Set TopologyByExample.DispersionTailRudinDowker, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_limitPointCompactSpace
-- dispersion-tail-rudin-dowker: lindelof = false
public theorem certcca80f3ef9bc26c1 : ¬(LindelofSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_lindelofSpace
-- dispersion-tail-rudin-dowker: path-connected = false
public theorem cert3732b5b4d5918862 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_pathPreconnectedSpace
-- dispersion-tail-rudin-dowker: scattered = false
public theorem cert782a5557f90a2cb0 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_scatteredSpace
-- dispersion-tail-rudin-dowker: second-category = true
public theorem cert1e6a1e069648a143 : ¬ IsMeagre (Set.univ : Set TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_secondCategory
-- dispersion-tail-rudin-dowker: semiregular = false
public theorem cert7627aa1af6d4a468 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_semiregularSpace
-- dispersion-tail-rudin-dowker: strongly-connected = true
public theorem cert04c07d5bdfb95fe3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.stronglyConnectedSpace
-- dispersion-tail-rudin-dowker: t1 = false
public theorem certd4b7bc5a74c03ee8 : ¬(T1Space TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_t1Space
-- dispersion-tail-rudin-dowker: weakly-locally-compact = false
public theorem cert2c84ecb89b54b72f : ¬(WeaklyLocallyCompactSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_weaklyLocallyCompactSpace
-- Result dispersion-tail-rudin-dowker/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.rudin_card
assert_standard_axioms TopologyByExample.DispersionCardinality.rudin_card
-- Condition nonempty of dispersion-tail-rudin-dowker
public theorem certfe32a35916d17132 : Nonempty TopologyByExample.DispersionTailRudinDowker :=
    inferInstance
-- Condition nontrivial of dispersion-tail-rudin-dowker
public theorem cert39d4569ce3012476 : Nontrivial TopologyByExample.DispersionTailRudinDowker :=
    inferInstance
-- double-tight-novak
noncomputable example : TopologicalSpace TopologyByExample.DoubleTightNovak.Space := inferInstance
-- double-tight-novak: anticompact = true
public theorem cert10e514b77b919a4a : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.anticompactSpace
-- double-tight-novak: cardinality-at-most-2-to-c = true
public theorem certe92bb915aa18f34d : Cardinal.mk TopologyByExample.DoubleTightNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MainClosures.doubleTightNovak_cardinal_le
-- double-tight-novak: cardinality-c = false
public theorem certfaee3f8693af6102 : ¬(Cardinal.mk TopologyByExample.DoubleTightNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_cardinal_eq_continuum
-- double-tight-novak: cardinality-less-than-c = false
public theorem cert35b3f666dc0af802 : ¬(Cardinal.mk TopologyByExample.DoubleTightNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_cardinal_lt_continuum
-- double-tight-novak: countable-tightness = true
public theorem cert6a18352d9fbc9145 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.countablyTightSpace
-- double-tight-novak: countably-compact = true
public theorem cert35af6805c7c222f6 : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.countablyCompactSpace
-- double-tight-novak: extremally-disconnected = true
public theorem cert8ff2f857cc7e7d3d : ExtremallyDisconnected TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_extremallyDisconnected
-- double-tight-novak: finite = false
public theorem cert383100dafd263dc2 : ¬(Finite TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.DoubleTightNovak.not_finite
-- double-tight-novak: second-category = true
public theorem certa39bb138768edd6a : ¬ IsMeagre (Set.univ : Set TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_isMeagre_univ
-- double-tight-novak: separable = true
public theorem cert0ad57b1ebd877651 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_separableSpace
-- double-tight-novak: t1 = true
public theorem certcad32bb619e3ca7b : T1Space TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.t1Space
-- double-tight-novak: t2 = false
public theorem cert16c84e8b18fd8a01 : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.DoubleTightNovak.not_t2Space
-- double-tight-novak: totally-disconnected = true
public theorem cert536a4c428bb71f1c : TotallyDisconnectedSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_totallyDisconnectedSpace
-- double-tight-novak: cardinality-2-to-c = true
public theorem certa9822196d5481a70 : Cardinal.mk TopologyByExample.DoubleTightNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.doubleTightNovak_size
-- double-tight-novak: countable-spread = false
public theorem cert978f8db96559f120 : ¬(TopologyByExample.CountableSpread TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.doubleTightNovak_spread))
-- double-tight-novak: weight-at-most-c = false
public theorem cert020be895b1990cf2 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree.trans (TopologyByExample.Cardinals.lindelofDegree_le_weight _))))
-- double-tight-novak: lindelof = false
public theorem certafe96144c1c88af9 : ¬(LindelofSpace TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree))
-- double-tight-novak: countable-pi-weight = true
public theorem cert1f04b4ce9dfdaa55 : TopologyByExample.CountablePiWeight TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.doubleTightNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- double-tight-novak: first-countable = false
public theorem cert1f1681b607f999f8 : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleTightNovak_character))
-- efimov-non-tight-ord-ad-prod-conn
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-prod-conn: compact = true
public theorem cert04c96c4144b866ec (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.compactSpace
-- efimov-non-tight-ord-ad-prod-conn: completely-normal = false
public theorem cert122093484f35f458 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-prod-conn: connected = false
public theorem cert813a0d84cfdf58bd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_preconnectedSpace
-- efimov-non-tight-ord-ad-prod-conn: contains-beta-nat = false
public theorem certf8c79607e0285417 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_containsBetaNat
-- efimov-non-tight-ord-ad-prod-conn: countable-chain-condition = false
public theorem certf7c872f3483fce3d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_ccc
-- efimov-non-tight-ord-ad-prod-conn: countable-tightness = false
public theorem certdc8399daadddde96 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_countablyTightSpace
-- efimov-non-tight-ord-ad-prod-conn: has-nontrivial-convergent-sequence = false
public theorem cert81d813ebea3d7c68 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-prod-conn: t2 = true
public theorem cert61375cd26ba9bd9d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.t2Space
-- efimov-non-tight-ord-ad-prod-conn: weight-at-most-c = false
public theorem cert2b71921be1224df0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_weightAtMostContinuum
-- efimov-non-tight-ord-ad-prod-conn: zero-dimensional = false
public theorem cert08e736ba300d2d74 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-ad-prod-conn
public theorem cert63932d6fb8270a56 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-prod-conn
public theorem cert980d1f9d21891e19 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.nontrivial
-- efimov-non-tight-ord-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-cone: cardinality-at-most-c = false
public theorem certe5634533c55dbe31 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightOrdCone.not_cardinalityAtMostContinuum
-- efimov-non-tight-ord-cone: compact = true
public theorem cert0c06b583a8328d76 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.compactSpace
-- efimov-non-tight-ord-cone: completely-normal = false
public theorem certccdebea3789f4544 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_completelyNormalSpace
-- efimov-non-tight-ord-cone: connected = true
public theorem cert7ff2f109599c5ec1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.preconnectedSpace
-- efimov-non-tight-ord-cone: contains-beta-nat = false
public theorem cert5481ef9c32131de9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_containsBetaNat
-- efimov-non-tight-ord-cone: countable-chain-condition = false
public theorem certa1c1cb8d2e506df0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdCone.not_ccc
-- efimov-non-tight-ord-cone: countable-tightness = false
public theorem certe7bd61aaa17d25fc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_countablyTightSpace
-- efimov-non-tight-ord-cone: has-countable-dispersion-set = false
public theorem certd698ebcfa2d556a7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.efimovNonTightOrdCone_not_hasCountableDispersionSet required_pos_diamond
-- efimov-non-tight-ord-cone: has-nontrivial-convergent-sequence = false
public theorem cert1b199c593927261d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-cone: t2 = true
public theorem certd28118d239326a43 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.t2Space
-- efimov-non-tight-ord-cone: weight-at-most-c = true
public theorem certdba598e797445e7b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-ord-cone
public theorem cert02a9cf2987fe017c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.nonempty
-- Condition nontrivial of efimov-non-tight-ord-cone
public theorem cert8876d7a532fd055c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.nontrivial
-- empty-space
noncomputable example : TopologicalSpace Empty := inferInstance
-- empty-space: admits-topological-group-structure = false
public theorem certc2dbf27bf0bc251e : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) :=
    TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
-- empty-space: bihomogeneous = true
public theorem cert07345effeaae6263 : TopologyByExample.BihomogeneousSpace Empty :=
    TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
-- empty-space: contractible = false
public theorem cert6e486c3edad9de62 : ¬(ContractibleSpace Empty) :=
    TopologyByExample.PolishSpaces.empty_not_contractible
-- empty-space: cw-complex = true
public theorem cert24cd58094cfbab66 : TopologyByExample.CWComplexSpace Empty :=
    TopologyByExample.empty_cwComplexSpace
-- empty-space: embeddable-in-real-line = true
public theorem cert6461bd3422cc4624 : TopologyByExample.EmbeddableInRealLine Empty :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
-- empty-space: empty-space-property = true
public theorem cert146205af8a2f5976 : IsEmpty Empty :=
    inferInstance
-- empty-space: fixed-point-property = false
public theorem certb9e1672fd24db7bb : ¬(TopologyByExample.FixedPointProperty Empty) :=
    TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
-- empty-space: has-dispersion-point = false
public theorem cert3378b1a689eb9ef2 : ¬(TopologyByExample.HasDispersionPoint Empty) :=
    TopologyByExample.not_hasDispersionPoint_of_isEmpty
-- empty-space: homogeneous = true
public theorem certdef682b886091371 : TopologyByExample.HomogeneousSpace Empty :=
    TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
-- empty-space: nowhere-locally-compact = true
public theorem cert8fe4ac6ef971fbe7 : TopologyByExample.NowhereLocallyCompactSpace Empty :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
-- empty-space: punctiform = true
public theorem cert5bc39fabd501057d : TopologyByExample.PunctiformSpace Empty :=
    TopologyByExample.PolishSpaces.punctiform_of_isEmpty
-- empty-space: rigid = true
public theorem certb8d351eedb8d0ebd : TopologyByExample.RigidSpace Empty :=
    TopologyByExample.PolishSpaces.rigid_of_isEmpty
-- empty-space: second-category = false
public theorem cert9ae64e69dcde1cfc : ¬(¬ IsMeagre (Set.univ : Set Empty)) :=
    TopologyByExample.EmptySpace.not_not_isMeagre_univ
-- empty-space: subsingleton = true
public theorem cert1d183da812bf56c7 : Subsingleton Empty :=
    inferInstance
-- fedorchuk-77-zd
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-zd: cardinality-at-most-c = true
public theorem cert88ce8d8ce894fef2 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77Zd.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: compact = true
public theorem cert4feb6cda7ddb1ead (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: contains-beta-nat = false
public theorem cert3581cecbbcda9aa6 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: countable-chain-condition = false
public theorem cert787d92cdfc7f6b06 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Fedorchuk77Zd.not_ccc required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: countable-tightness = false
public theorem cert7c45f41143904cbd (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: has-nontrivial-convergent-sequence = false
public theorem certf574aabde5c391f9 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: t2 = true
public theorem cert61e1b8c35b8c94bf (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: weight-at-most-c = true
public theorem certfa2d68e566cc0ad7 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: zero-dimensional = true
public theorem cert295dc757fb0752c1 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.zeroDimensionalSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-zd
public theorem certeef6a81ce70f45c9 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-zd
public theorem cert5fd1f418346387b5 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-cone-beta-nat
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-beta-nat: compact = true
public theorem cert8a4c78055a03b1ea (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.compactSpace
-- fedorchuk-cone-beta-nat: connected = true
public theorem certb28a362a6fbbcc4e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.preconnectedSpace
-- fedorchuk-cone-beta-nat: contains-beta-nat = true
public theorem cert8009552140e903cf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.containsBetaNat
-- fedorchuk-cone-beta-nat: countable-chain-condition = true
public theorem cert2adc6ad1ae578fd8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeBetaNat.ccc
-- fedorchuk-cone-beta-nat: f-space = false
public theorem certa2ef3b1cf8dfe335 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeBetaNat.not_fSpace
-- fedorchuk-cone-beta-nat: has-nontrivial-convergent-sequence = false
public theorem cert145c7be1fb36cad1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeBetaNat.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-beta-nat: separable = true
public theorem cert3a3cf8b7369d7fab (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.separableSpace
-- fedorchuk-cone-beta-nat: t2 = true
public theorem cert1d85870d67384ac4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.t2Space
-- fedorchuk-cone-beta-nat: weight-at-most-c = true
public theorem certc903aeec865a1bc6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-beta-nat
public theorem certf0783172f5ec3bb5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.nonempty
-- Condition nontrivial of fedorchuk-cone-beta-nat
public theorem certb3ddfeb19e2ab649 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.nontrivial
-- fedorchuk-cone-measure-algebra-two-to-c
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-measure-algebra-two-to-c: compact = true
public theorem certe42daea20a64f585 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.compactSpace
-- fedorchuk-cone-measure-algebra-two-to-c: connected = true
public theorem cert3e1c823d9739fab2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.preconnectedSpace
-- fedorchuk-cone-measure-algebra-two-to-c: contains-beta-nat = true
public theorem cert567ef70efedaeaf7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.containsBetaNat
-- fedorchuk-cone-measure-algebra-two-to-c: countable-chain-condition = true
public theorem certf2a8df93cbdbb648 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.ccc
-- fedorchuk-cone-measure-algebra-two-to-c: f-space = false
public theorem cert7a1764ef654077b7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_fSpace
-- fedorchuk-cone-measure-algebra-two-to-c: has-nontrivial-convergent-sequence = false
public theorem cert0d451c1d26add8c3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-measure-algebra-two-to-c: separable = false
public theorem certb626ef1b318267aa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_separableSpace
-- fedorchuk-cone-measure-algebra-two-to-c: t2 = true
public theorem cert3e7edeed2301603e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.t2Space
-- fedorchuk-cone-measure-algebra-two-to-c: weight-at-most-c = false
public theorem certd93443630345355a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-measure-algebra-two-to-c
public theorem cert12994184a5d981c3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nonempty
-- Condition nontrivial of fedorchuk-cone-measure-algebra-two-to-c
public theorem cert9b7be9963f9852ad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nontrivial
-- figure-eight-cross-sphere
noncomputable example : TopologicalSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) := inferInstance
-- figure-eight-cross-sphere: euler-characteristic-zero = false
public theorem certd2e26ff4ccdf60b9 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.euler
-- figure-eight-cross-sphere: homogeneous = false
public theorem cert258072cd1923aec6 : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.nonhomogeneous
-- figure-eight-cross-sphere: torsion-free-homology = true
public theorem certee970b5ad04a44f6 : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.GraphProducts.Sphere.homology
-- figure-eight-cross-sphere: trivial-first-homology = false
public theorem certe135e1feed99b970 : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.firstHomology
-- figure-eight-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := inferInstance
-- figure-eight-cross-sphere-stick: abelian-fundamental-group = false
public theorem certadb78ec4cddd9989 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.nonabelian
-- figure-eight-cross-sphere-stick: aspherical = false
public theorem certb658f99ca8da699b : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.asph
-- figure-eight-cross-sphere-stick: compact = true
public theorem cert42971e733116a687 : CompactSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.compact
-- figure-eight-cross-sphere-stick: connected = true
public theorem cert758a79362361d0c3 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.connected
-- figure-eight-cross-sphere-stick: cw-complex = true
public theorem cert919018285de800ef : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.cw
-- figure-eight-cross-sphere-stick: euler-characteristic-zero = false
public theorem cert88251ec4ee46f0d7 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.euler
-- figure-eight-cross-sphere-stick: finitely-many-orbits = true
public theorem certba7995ed4212213c : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.orbits
-- figure-eight-cross-sphere-stick: fixed-point-property = false
public theorem cert01d5f35ae6941d33 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.noFpp
-- figure-eight-cross-sphere-stick: homeomorphism-fixed-point-property = true
public theorem cert5208ae93d7936a0f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.hfpp
-- figure-eight-cross-sphere-stick: homogeneous = false
public theorem cert506365c154264ab8 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.nonhomogeneous
-- figure-eight-cross-sphere-stick: torsion-free-fundamental-group = true
public theorem certe752904f28ce26c6 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.torsion
-- figure-eight-cross-sphere-stick: torsion-free-homology = true
public theorem certaa5b92d308a5bd48 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.homology
-- figure-eight-cross-sphere-stick: trivial-first-homology = false
public theorem cert028cccd56d9f1bd4 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.first
-- Condition nonempty of figure-eight-cross-sphere-stick
public theorem cert65c920d3b673cff5 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    inferInstance
-- figure-eight-cross-three-sphere
noncomputable example : TopologicalSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) := inferInstance
-- figure-eight-cross-three-sphere: euler-characteristic-zero = true
public theorem cert898802169c1a66ee : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) :=
    TopologyByExample.GraphProducts.ThreeSphere.euler
-- figure-eight-cross-three-sphere: homogeneous = false
public theorem cert1e7882bfcf877d3d : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.GraphProducts.ThreeSphere.nonhomogeneous
-- figure-eight-cross-three-sphere: torsion-free-homology = true
public theorem certc60357fec9b6e725 : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) :=
    TopologyByExample.GraphProducts.ThreeSphere.homology
-- figure-eight-cross-three-sphere: trivial-first-homology = false
public theorem cert5e47ac99b7da8dcb : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.GraphProducts.ThreeSphere.firstHomology
-- gustin-sequence-space
noncomputable example : TopologicalSpace TopologyByExample.Gustin := inferInstance
-- gustin-sequence-space: biconnected = false
public theorem certa0d9b65d9b152729 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_biconnected
-- gustin-sequence-space: connected = true
public theorem cert0423c3aa7ff57843 : PreconnectedSpace TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: countable = true
public theorem cert612b30321f63126d : Countable TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: first-countable = true
public theorem cert5fec424453bc2595 : FirstCountableTopology TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: has-cut-point = false
public theorem cert9d051ef81ebfbf97 : ¬(TopologyByExample.HasCutPoint TopologyByExample.Gustin) :=
    TopologyByExample.CutMore.gustin
-- gustin-sequence-space: has-isolated-point = false
public theorem certc11fdd44e790b5c2 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_hasIsolatedPoint
-- gustin-sequence-space: locally-connected = false
public theorem cert866b6dd31d7b2044 : ¬(LocallyConnectedSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_locallyConnected
-- gustin-sequence-space: locally-metrizable = true
public theorem cert12a9583e18a96269 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Gustin :=
    TopologyByExample.LocalMore.gustin
-- gustin-sequence-space: semiregular = false
public theorem certfda121271c2f627a : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_semiregular
-- gustin-sequence-space: t2 = true
public theorem cert46c2c49f60097def : T2Space TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: urysohn = false
public theorem cert3c3debbdcf123714 : ¬(T25Space TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_t25
-- Result gustin-sequence-space/closures-meet: The closures of nonempty open sets meet
noncomputable example := @TopologyByExample.Gustin.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.Gustin.closure_inter_closure_nonempty
-- Condition nonempty of gustin-sequence-space
public theorem cert3ebc92070c859ec9 : Nonempty TopologyByExample.Gustin :=
    inferInstance
-- Condition nontrivial of gustin-sequence-space
public theorem certc21a2731085d04fe : Nontrivial TopologyByExample.Gustin :=
    inferInstance
-- helly-space
noncomputable example : TopologicalSpace TopologyByExample.Helly.Space := inferInstance
-- helly-space: arc-connected = true
public theorem cert2f6be0e8527f3ec6 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space :=
    TopologyByExample.Helly.arcConnectedSpace
-- helly-space: cardinality-c = true
public theorem certce19acb66a0cc6c2 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum :=
    TopologyByExample.Helly.cardinalityContinuum
-- helly-space: compact = true
public theorem cert91265f7861d3c997 : CompactSpace TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: completely-normal = false
public theorem cert0ba7386f7d1766a8 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) :=
    TopologyByExample.Helly.not_completelyNormalSpace
-- helly-space: contractible = true
public theorem cert372a23dc33565d74 : ContractibleSpace TopologyByExample.Helly.Space :=
    TopologyByExample.HomotopyMore.helly
-- helly-space: first-countable = true
public theorem cert41b8773dd34d1dac : FirstCountableTopology TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: has-countable-dispersion-set = false
public theorem cert5e39c25ece71ece0 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Helly.Space) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.helly_not_hasCountableDispersionSet
-- helly-space: hereditarily-separable = false
public theorem cert37a1c6b60e33fb03 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) :=
    TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
-- helly-space: locally-arc-connected = true
public theorem certb2ae3d2212999748 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space :=
    TopologyByExample.Helly.locallyArcConnectedSpace
-- helly-space: separable = true
public theorem certec3cf84137b5c177 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: t2 = true
public theorem certdf86bce639541402 : T2Space TopologyByExample.Helly.Space :=
    inferInstance
-- Result helly-space/discrete-jumps: A discrete subspace of single-jump functions
noncomputable example := @TopologyByExample.Helly.discrete_jumps
assert_standard_axioms TopologyByExample.Helly.discrete_jumps
-- Condition nonempty of helly-space
public theorem certfcd82c2650c6480b : Nonempty TopologyByExample.Helly.Space :=
    inferInstance
-- Condition nontrivial of helly-space
public theorem cert726c584ddeeaa215 : Nontrivial TopologyByExample.Helly.Space :=
    inferInstance
-- hewitt-telophase
noncomputable example : TopologicalSpace TopologyByExample.HewittTelophase := inferInstance
-- hewitt-telophase: arc-connected = false
public theorem cert60740f15e6bc99a1 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_arcConnectedSpace
-- hewitt-telophase: cardinality-c = true
public theorem certbe0376a42885c24f : Cardinal.mk TopologyByExample.HewittTelophase = Cardinal.continuum :=
    TopologyByExample.HewittTelophase.cardinality_continuum
-- hewitt-telophase: coherent = false
public theorem cert2f6445f8b2bca544 : ¬(TopologyByExample.CoherentSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_coherentSpace
-- hewitt-telophase: countable-chain-condition = false
public theorem cert1fbd9b9da45f417d : ¬(∀ S : Set (Set TopologyByExample.HewittTelophase), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittTelophase.not_ccc
-- hewitt-telophase: countably-metacompact = true
public theorem cert442a00f250210623 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.countablyMetacompactSpace
-- hewitt-telophase: countably-paracompact = false
public theorem cert38497a585c08e8fd : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_countablyParacompactSpace
-- hewitt-telophase: frechet-urysohn = false
public theorem certa0603bed53d74116 : ¬(FrechetUrysohnSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_frechetUrysohnSpace
-- hewitt-telophase: has-countable-dispersion-set = false
public theorem cert7e82e5e82bf1a075 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_hasCountableDispersionSet
-- hewitt-telophase: locally-arc-connected = true
public theorem cert50da6e77244da3a4 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.locallyArcConnectedSpace
-- hewitt-telophase: metacompact = false
public theorem certd16ee032880ffbee : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_metacompactSpace
-- hewitt-telophase: paracompact = false
public theorem certe229d0d6760a0022 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
-- hewitt-telophase: second-category = false
public theorem cert8515a5dceca2ca39 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittTelophase)) :=
    fun h => h TopologyByExample.HewittTelophase.isMeagre_univ
-- hewitt-telophase: semiregular = false
public theorem certbed5b2b96f9f03c6 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_semiregularSpace
-- hewitt-telophase: sequential = true
public theorem cert82fde2ea5c9b8f17 : SequentialSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.sequentialSpace
-- hewitt-telophase: strongly-connected = true
public theorem cert438d5c8ec3eab263 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.stronglyConnectedSpace
-- hewitt-telophase: t1 = true
public theorem cert0da0d0565d8ec3b5 : T1Space TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.t1Space
-- hewitt-telophase: unique-sequential-limits = false
public theorem certcc624299ee0b8452 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.EmbeddedDoubleLimits.telophase
-- hewitt-telophase: weakly-locally-compact = false
public theorem cert39413f370fb1b57e : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_weaklyLocallyCompactSpace
-- Condition nonempty of hewitt-telophase
public theorem cert37c2e5919872d2e2 : Nonempty TopologyByExample.HewittTelophase :=
    inferInstance
-- Condition nontrivial of hewitt-telophase
public theorem cert09b320172551f56d : Nontrivial TopologyByExample.HewittTelophase :=
    inferInstance
-- indiscrete-three-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) := inferInstance
-- indiscrete-three-open-extension: biconnected = false
public theorem certdd80e789b9807755 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤))) :=
    TopologyByExample.not_biconnectedSpace_openExtension_indiscreteThree
-- indiscrete-three-open-extension: at-least-four-points = true
public theorem cert91676d9b75f02fd0 : 4 ≤ Cardinal.mk (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) :=
    by rw [TopologyByExample.Cardinals.Sizes.indiscreteThreeOpenExtension]
-- measure-algebra-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.MeasureAlgebraTwoToC.Space := inferInstance
-- measure-algebra-two-to-c: cardinality-at-most-2-to-c = false
public theorem certf1995ee37c7b42ff : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
-- measure-algebra-two-to-c: compact = true
public theorem certa142b9496c8ddd31 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.compactSpace
-- measure-algebra-two-to-c: countable-chain-condition = true
public theorem cert65e996e94f963d1b : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
-- measure-algebra-two-to-c: extremally-disconnected = true
public theorem certe5a6649c375e9a9d : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
-- measure-algebra-two-to-c: finite = false
public theorem certb523b48b9bd42ac7 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_finite
-- measure-algebra-two-to-c: separable = false
public theorem cert22c641f7727cf590 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
-- measure-algebra-two-to-c: t2 = true
public theorem certe3f30f4a2050e4c5 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.t2Space
-- measure-algebra-two-to-c: weight-at-most-c = false
public theorem certb58e0a1c7beff6e7 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
-- Condition nonempty of measure-algebra-two-to-c
public theorem certf22613b89f7fa318 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.nonempty
-- Condition nontrivial of measure-algebra-two-to-c
public theorem cert6be4227f3dbf3cdd : Nontrivial TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.nontrivial
-- michael-line
noncomputable example : TopologicalSpace TopologyByExample.MichaelLine := inferInstance
-- michael-line: baire = true
public theorem certf4498978e4aed434 : BaireSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instBaireSpace
-- michael-line: cardinality-c = true
public theorem cert8e7a93a6831ed2c0 : Cardinal.mk TopologyByExample.MichaelLine = Cardinal.continuum :=
    Cardinal.mk_real
-- michael-line: closed-discrete-continuum = true
public theorem cert344e237bdd394153 : ∃ s : Set TopologyByExample.MichaelLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.michael
-- michael-line: compact-open-homeo-group = false
public theorem certbe90275670e0c99c : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) :=
    TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
-- michael-line: completely-normal = true
public theorem certeb2910f029e85ee3 : CompletelyNormalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instCompletelyNormalSpace
-- michael-line: countable-extent = false
public theorem certbd023338d6eaf976 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MichaelLine.not_countableExtent
-- michael-line: cozero-complemented = false
public theorem certdff5be7505e9e9a5 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.CozeroMore.michael
-- michael-line: first-countable = true
public theorem cert64598e4116039a08 : FirstCountableTopology TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instFirstCountableTopology
-- michael-line: go-space = true
public theorem certff510cafcdeb29d6 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.generalizedOrdered
-- michael-line: has-isolated-point = true
public theorem certcaf54bfa31317673 : TopologyByExample.HasIsolatedPoint TopologyByExample.MichaelLine :=
    TopologyByExample.IsolatedMore.michael
-- michael-line: locally-countable = false
public theorem cert7fe26807369b4548 : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_locallyCountable
-- michael-line: locally-pseudometrizable = false
public theorem cert12252e98272c0b4c : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_locallyPseudoMetrizable
-- michael-line: paracompact = true
public theorem cert2a7b9250ec2b7957 : ParacompactSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instParacompactSpace
-- michael-line: perfectly-normal = false
public theorem cert1e59382512a360b0 : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_perfectlyNormalSpace
-- michael-line: proximal = false
public theorem cert0e8a4f4003dae9ed : ¬(TopologyByExample.ProximalSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.ProximalSpace.not_michael
-- michael-line: scattered = false
public theorem cert923dd5d1bf399433 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_scatteredSpace
-- michael-line: separable-compression = true
public theorem cert98ff8996c8ab5a4d : TopologyByExample.SeparableCompression TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.separableCompression
-- michael-line: strongly-choquet = true
public theorem certd60012ec90596401 : TopologyByExample.StronglyChoquetSpace TopologyByExample.MichaelLine :=
    TopologyByExample.StronglyChoquetSpace.michael
-- michael-line: totally-separated = true
public theorem certb418c73b8d80e3b2 : TotallySeparatedSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instTotallySeparatedSpace
-- michael-line: ultraparacompact = true
public theorem cert1f1b6bfe2b9bb346 : TopologyByExample.UltraparacompactSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.ultraparacompact
-- michael-line: weakly-locally-compact = false
public theorem cert6fd0a73a8743d3fd : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
-- michael-line: zero-dimensional = true
public theorem certac10bbe2976ab7ba : ZeroDimensionalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instZeroDimensionalSpace
-- michael-line: countable-chain-condition = false
public theorem cert1941efd5b1cb7b44 : ¬(∀ S : Set (Set TopologyByExample.MichaelLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_michaelLine))
-- Result michael-line/hereditarily-paracompact: Every subspace is paracompact
noncomputable example := @TopologyByExample.MichaelLine.paracompactSpace_subtype
assert_standard_axioms TopologyByExample.MichaelLine.paracompactSpace_subtype
-- Result michael-line/rationals-closed-not-g-delta: The rationals are closed but not a $G_\delta$ set
noncomputable example := @TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
assert_standard_axioms TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
-- Condition nonempty of michael-line
public theorem cert565acc42e0aea859 : Nonempty TopologyByExample.MichaelLine :=
    inferInstance
-- miller-arens-square-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) := inferInstance
-- miller-arens-square-attachment: biconnected = true
public theorem certa34da357bab43dce (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.biconnectedSpace required_pos_ch
-- miller-arens-square-attachment: countably-metacompact = true
public theorem cert25e64b38219a7975 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.countablyMetacompactSpace required_pos_ch
-- miller-arens-square-attachment: has-countable-dispersion-set = true
public theorem certc54da46831992d23 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_hasCountableDispersionSet required_pos_ch
-- miller-arens-square-attachment: has-dispersion-point = false
public theorem cert4af049a43ea6dbbe (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_hasDispersionPoint required_pos_ch
-- miller-arens-square-attachment: pseudocompact = false
public theorem certfad0a4ba3ea0e65c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_not_pseudocompactSpace required_pos_ch
-- miller-arens-square-attachment: second-countable = true
public theorem cert82952efa80a9e089 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_secondCountableTopology required_pos_ch
-- miller-arens-square-attachment: semiregular = true
public theorem cert20ea63eec45dbf28 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_semiregularSpace required_pos_ch
-- miller-arens-square-attachment: sigma-compact = false
public theorem cert28d19655e8cab3e7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_not_sigmaCompactSpace required_pos_ch
-- miller-arens-square-attachment: strongly-connected = false
public theorem certd584520d965eb1fc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_stronglyConnectedSpace required_pos_ch
-- miller-arens-square-attachment: t2 = true
public theorem cert3ef0cb4068815cb8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.t2Space required_pos_ch
-- miller-arens-square-attachment: urysohn = false
public theorem cert43ce505d7ed8a4c3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_t25Space required_pos_ch
-- Condition nonempty of miller-arens-square-attachment
public theorem certd92845cb49de1f8a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.nonempty required_pos_ch
-- Condition nontrivial of miller-arens-square-attachment
public theorem cert8dfa3baf07c39f2e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.nontrivial required_pos_ch
-- miller-stone-cech-naturals-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) := inferInstance
-- miller-stone-cech-naturals-attachment: biconnected = true
public theorem cert60223511541663c3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.biconnectedSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: cardinality-c = false
public theorem certce42a1ec185a265b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_cardinal_eq_continuum required_pos_ch
-- miller-stone-cech-naturals-attachment: completely-normal = false
public theorem cert5b5b00a88d9abf85 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.not_completelyNormalSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: countable-tightness = false
public theorem cert71ac5f73eea23cf0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_countablyTightSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: has-countable-dispersion-set = true
public theorem cert02c91256e2726453 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_hasCountableDispersionSet required_pos_ch
-- miller-stone-cech-naturals-attachment: has-dispersion-point = false
public theorem cert1628bdb502a7754c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.not_hasDispersionPoint required_pos_ch
-- miller-stone-cech-naturals-attachment: paracompact = true
public theorem cert80e2fe0f588a2395 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.paracompactSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: separable = true
public theorem certcbac443aadde80c9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_separableSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: sequentially-discrete = false
public theorem cert8414e44f59bb73f6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: t2 = true
public theorem cert3fb3b6da10203b8d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.t2Space required_pos_ch
-- Condition nonempty of miller-stone-cech-naturals-attachment
public theorem certbc12a997e585ae10 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nonempty required_pos_ch
-- Condition nontrivial of miller-stone-cech-naturals-attachment
public theorem certfc4e9985a933c011 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nontrivial required_pos_ch
-- nested-angles
noncomputable example : TopologicalSpace TopologyByExample.NestedAngles := inferInstance
-- nested-angles: completely-metrizable = true
public theorem cert7c61953a17d7b642 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.isCompletelyMetrizableSpace
-- nested-angles: connected = true
public theorem cert6909a0dcbbceefc3 : PreconnectedSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.preconnectedSpace
-- nested-angles: cut-point-space = false
public theorem certc5586a3e57ed5917 : ¬(TopologyByExample.CutPointSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.CutMore.anglesEnd
-- nested-angles: embeddable-in-euclidean-space = true
public theorem certd7734acacc1e2846 : TopologyByExample.EuclideanEmbeddable TopologyByExample.NestedAngles :=
    TopologyByExample.EuclideanEmbeddable.planar
-- nested-angles: fixed-point-property = false
public theorem cert6317dad29a879723 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_fixedPointProperty
-- nested-angles: has-countable-dispersion-set = true
public theorem cert133854f214cd1975 : TopologyByExample.HasCountableDispersionSet TopologyByExample.NestedAngles :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.nestedAngles_hasCountableDispersionSet
-- nested-angles: has-cut-point = true
public theorem cert0d05d53c826e9a06 : TopologyByExample.HasCutPoint TopologyByExample.NestedAngles :=
    TopologyByExample.CutMore.angles
-- nested-angles: locally-connected = false
public theorem certf1e5e6d553a2ac83 : ¬(LocallyConnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_locallyConnectedSpace
-- nested-angles: path-connected = false
public theorem cert09a12f680034f76f : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_pathPreconnectedSpace
-- nested-angles: sigma-compact = true
public theorem cert2a1e79c98348b31a : SigmaCompactSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.sigmaCompactSpace
-- nested-angles: sigma-connected = true
public theorem cert59bc626621eb7875 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.NestedAngles :=
    TopologyByExample.RadialMore.nested
-- nested-angles: totally-path-disconnected = false
public theorem cert756acbb70a12c497 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_totallyPathDisconnectedSpace
-- nested-angles: weakly-locally-compact = false
public theorem cert70ff1fd506eaa0c5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_weaklyLocallyCompactSpace
-- Result nested-angles/apex-no-compact-neighbourhood: The vertex of the angles has no compact neighbourhood
noncomputable example := @TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
assert_standard_axioms TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
-- Result nested-angles/g-delta: The nested angles form a $G_\delta$ subset of the plane
noncomputable example := @TopologyByExample.NestedAngles.isGδ_nestedAngles
assert_standard_axioms TopologyByExample.NestedAngles.isGδ_nestedAngles
-- Condition nonempty of nested-angles
public theorem certaa74a48c2e047e97 : Nonempty TopologyByExample.NestedAngles :=
    inferInstance
-- nested-rectangles
noncomputable example : TopologicalSpace TopologyByExample.NestedRectangles := inferInstance
-- nested-rectangles: cardinality-c = true
public theorem cert0dade12139328972 : Cardinal.mk TopologyByExample.NestedRectangles = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.nestedRectangles
-- nested-rectangles: compact = false
public theorem cert53b08b5e781653bf : ¬(CompactSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_compactSpace
-- nested-rectangles: completely-metrizable = true
public theorem cert3f048e179b2417bc : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace
-- nested-rectangles: connected-quasicomponents = false
public theorem cert187947c6cba92ed6 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_connectedQuasicomponents
-- nested-rectangles: connected = false
public theorem cert1c20a58f6506a96a : ¬(PreconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_preconnectedSpace
-- nested-rectangles: embeddable-in-euclidean-space = true
public theorem cert84a85578a2447c89 : TopologyByExample.EuclideanEmbeddable TopologyByExample.NestedRectangles :=
    TopologyByExample.EuclideanEmbeddable.planar
-- nested-rectangles: embeddable-in-real-line = false
public theorem cert485298f7c4cb7b5b : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.noRealLine
-- nested-rectangles: has-countable-dispersion-set = true
public theorem cert1b04ca3abf5cb1e5 : TopologyByExample.HasCountableDispersionSet TopologyByExample.NestedRectangles :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.nestedRectangles_hasCountableDispersionSet
-- nested-rectangles: has-isolated-point = false
public theorem cert8110741fd169cb22 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NestedRectangles) :=
    TopologyByExample.IsolatedMore.nested
-- nested-rectangles: homogeneous = false
public theorem certcfd64e040ca8660d : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_homogeneous
-- nested-rectangles: locally-connected = false
public theorem cert9da979adea1fe4bd : ¬(LocallyConnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_locallyConnectedSpace
-- nested-rectangles: locally-orderable = false
public theorem certe6322cdda9c50bbe : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.LocalMore.nested
-- nested-rectangles: semilocally-simply-connected = true
public theorem cert0fa8e663ff605a29 : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.NestedRectangles) :=
    TopologyByExample.HomotopyMore.nested
-- nested-rectangles: sigma-compact = true
public theorem cert3ec9b4ed17201a1a : SigmaCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.sigmaCompactSpace
-- nested-rectangles: totally-path-disconnected = false
public theorem cert7706a894c27d96bc : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_totallyPathDisconnectedSpace
-- nested-rectangles: weakly-locally-compact = true
public theorem cert25fb00a493ff37d2 : WeaklyLocallyCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.weaklyLocallyCompactSpace
-- Result nested-rectangles/closed: The nested rectangles form a closed subset of the plane
noncomputable example := @TopologyByExample.NestedRectangles.isClosed_nestedRectangles
assert_standard_axioms TopologyByExample.NestedRectangles.isClosed_nestedRectangles
-- Condition nonempty of nested-rectangles
public theorem cert4107daeff041d548 : Nonempty TopologyByExample.NestedRectangles :=
    inferInstance
-- non-urysohn-space
noncomputable example : TopologicalSpace TopologyByExample.NonUrysohn := inferInstance
-- non-urysohn-space: countably-compact = false
public theorem cert2775f16d0cf87483 : ¬(CountablyCompactSpace TopologyByExample.NonUrysohn) :=
    TopologyByExample.NonUrysohn.not_countablyCompactSpace
-- non-urysohn-space: pseudocompact = true
public theorem cert0f1a60381db5c899 : TopologyByExample.PseudocompactSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instPseudocompactSpace
-- non-urysohn-space: scattered = true
public theorem certbb17c2d2c7f9f5ba : TopologyByExample.ScatteredSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instScatteredSpace
-- non-urysohn-space: second-countable = true
public theorem certedfed7cec1c91757 : SecondCountableTopology TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: semiregular = true
public theorem certb63a32f40ff12130 : TopologyByExample.SemiregularSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instSemiregularSpace
-- non-urysohn-space: t2 = true
public theorem cert0a803cecc194bc77 : T2Space TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: urysohn = false
public theorem certa2d231371ecbe1e1 : ¬(T25Space TopologyByExample.NonUrysohn) :=
    TopologyByExample.NonUrysohn.not_t25Space
-- Result non-urysohn-space/pole-closures-meet: The closures of neighbourhoods of the two poles meet
noncomputable example := @TopologyByExample.NonUrysohn.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.NonUrysohn.closure_inter_closure_nonempty
-- Result non-urysohn-space/maps-to-urysohn-identify-poles: Continuous maps to Urysohn spaces identify the poles
noncomputable example := @TopologyByExample.NonUrysohn.eq_of_continuous
assert_standard_axioms TopologyByExample.NonUrysohn.eq_of_continuous
-- Result non-urysohn-space/neighbourhoods-meet-finitely-many-c: Every point has a neighbourhood containing only finitely many points $c_n$
noncomputable example := @TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem
assert_standard_axioms TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem
-- Result non-urysohn-space/ordered-presentation: An ordered-column presentation
noncomputable example := @TopologyByExample.MinimalHausdorff.homeomorph
assert_standard_axioms TopologyByExample.MinimalHausdorff.homeomorph
-- Result non-urysohn-space/minimal-hausdorff: Minimality of the Hausdorff topology
noncomputable example := @TopologyByExample.NonUrysohn.minimal_hausdorff
assert_standard_axioms TopologyByExample.NonUrysohn.minimal_hausdorff
-- Condition nonempty of non-urysohn-space
public theorem cert49f4d8558c4037ba : Nonempty TopologyByExample.NonUrysohn :=
    ⟨TopologyByExample.NonUrysohn.pole false⟩
-- novak-cofinite-extension-square
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) := inferInstance
-- novak-cofinite-extension-square: baire = true
public theorem cert6a1550ac9d662bd7 : BaireSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.baireSpace_square
-- novak-cofinite-extension-square: countably-metacompact = false
public theorem certb652c27e8bd8d278 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_countablyMetacompactSpace_square
-- novak-cofinite-extension-square: cardinality-2-to-c = true
public theorem cert8873454fddd15e5a : Cardinal.mk (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofiniteSquare_size
-- novak-cofinite-extension-square: weight-at-most-c = true
public theorem cert25e52aa17bd9b68e : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofiniteSquare_weight)
-- novak-cofinite-extension-square: countable-spread = false
public theorem certb7c22a53a0271c60 : ¬(TopologyByExample.CountableSpread (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_spread))
-- novak-cofinite-extension-square: countable-tightness = false
public theorem certd178247138725c55 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_tightness))
-- novak-cofinite-extension-square: gdelta-points = false
public theorem cert9bbb09284aa6846e : ¬(∀ x : (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space), IsGδ ({x} : Set (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-cofinite-extension-square: lindelof = false
public theorem cert917c75a4e10a3c0a : ¬(LindelofSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_lindelofDegree))
-- novak-cofinite-extension-square: countable-pi-character = false
public theorem cert14cdaaf987cc60b6 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_piCharacter))
-- Condition nonempty of novak-cofinite-extension-square
public theorem certd276f3edf8254189 : Nonempty (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    inferInstance
-- omega-one-point-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.OmegaOnePointMillerSet := inferInstance
-- omega-one-point-miller-set: baire = true
public theorem cert5ea78616024b618a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.baireSpace required_pos_ch
-- omega-one-point-miller-set: biconnected = true
public theorem certd5e5c2b47b350c62 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.biconnectedSpace required_pos_ch
-- omega-one-point-miller-set: countable-dense-homogeneous = false
public theorem cert19d867a3904c8acf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_countableDenseHomogeneousSpace required_pos_ch
-- omega-one-point-miller-set: first-countable = true
public theorem certf8fe7110be3bdb40 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.firstCountableTopology required_pos_ch
-- omega-one-point-miller-set: has-countable-dispersion-set = true
public theorem cert84c209d8114faff7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.hasCountableDispersionSet required_pos_ch
-- omega-one-point-miller-set: has-dispersion-point = false
public theorem certe285ec3a21d65508 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_hasDispersionPoint required_pos_ch
-- omega-one-point-miller-set: homogeneous = false
public theorem cert0f935001fcbd6092 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_homogeneousSpace required_pos_ch
-- omega-one-point-miller-set: lindelof = false
public theorem cert6a9b0194d6e5ea72 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_lindelofSpace required_pos_ch
-- omega-one-point-miller-set: locally-connected = false
public theorem certb4e053fb8c972c62 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_locallyConnectedSpace required_pos_ch
-- omega-one-point-miller-set: paracompact = false
public theorem cert74f61bc54e1f476f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_paracompactSpace required_pos_ch
-- omega-one-point-miller-set: separable = true
public theorem certee3db46f443b3a52 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.separableSpace required_pos_ch
-- omega-one-point-miller-set: t1 = true
public theorem cert483cf5e626c84855 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.t1Space required_pos_ch
-- omega-one-point-miller-set: t2 = false
public theorem certfac68f09bc29bc91 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_t2Space required_pos_ch
-- Condition nonempty of omega-one-point-miller-set
public theorem cert4b970242c3bd9e89 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.nonempty required_pos_ch
-- Condition nontrivial of omega-one-point-miller-set
public theorem cert333db5c70302d1a6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.nontrivial required_pos_ch
-- omega-one-tail-long-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailLongCircle := inferInstance
-- omega-one-tail-long-circle: arc-connected = true
public theorem cert87c34cfe55efb888 : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.arcConnectedSpace
-- omega-one-tail-long-circle: biconnected = false
public theorem certed3a65417ffb2868 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_biconnectedSpace
-- omega-one-tail-long-circle: cardinality-c = true
public theorem certfd00482b1b0be30f : Cardinal.mk TopologyByExample.OmegaOneTailLongCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.card_c
-- omega-one-tail-long-circle: coherent = true
public theorem cert403e6e277d1ed3f5 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.coherent
-- omega-one-tail-long-circle: compact = false
public theorem certbaf467dae7247910 : ¬(CompactSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_compactSpace
-- omega-one-tail-long-circle: completely-normal = true
public theorem certe501eaf6cc5c6f77 : CompletelyNormalSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.completelyNormalSpace
-- omega-one-tail-long-circle: contractible = true
public theorem certc734cdffb75fdf26 : ContractibleSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-long-circle: countable-chain-condition = false
public theorem cert95fc94694e2f35fc : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailLongCircle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.not_ccc
-- omega-one-tail-long-circle: countable-tightness = false
public theorem cert79e33fbe40589fbb : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.not_countablyTight
-- omega-one-tail-long-circle: countably-compact = true
public theorem certe472bc6d25ca2645 : CountablyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.countablyCompactSpace
-- omega-one-tail-long-circle: finitely-many-orbits = false
public theorem certb34a8b3d8726ffb0 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-long-circle: h-space = true
public theorem cert5f40c59c677b7ece : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-long-circle: has-countable-dispersion-set = false
public theorem cert3c6d2d4b574394d7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-long-circle: homeomorphism-fixed-point-property = true
public theorem certb3f9f7fdf5f9bdbe : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-long-circle: locally-compact = true
public theorem cert938de3e0a21f1e0c : LocallyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.locallyCompact
-- omega-one-tail-long-circle: locally-connected = true
public theorem cert2106f09a9737527d : LocallyConnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.locallyConnectedSpace
-- omega-one-tail-long-circle: locally-path-connected = false
public theorem certa3b12e35e3b6ca0e : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_locallyPathConnectedSpace
-- omega-one-tail-long-circle: locally-relatively-compact = false
public theorem cert34d5d5546d432ed9 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-long-circle: omega-bounded = false
public theorem cert08a3ebdb0ddd0436 : ¬(∀ s : Set TopologyByExample.OmegaOneTailLongCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-long-circle: second-category = true
public theorem cert829b03ce2ee2e33d : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.secondCategory
-- omega-one-tail-long-circle: semiregular = false
public theorem cert8466bbea4bc54a1e : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-long-circle: sequentially-compact = true
public theorem cert676962a51b9e4a4d : SeqCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-long-circle: t0 = true
public theorem cert391fb42bf199b581 : T0Space TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.t0Space
-- omega-one-tail-long-circle: ultraconnected = true
public theorem cert6b70ae94b6f12947 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.ultraconnectedSpace
-- omega-one-tail-long-circle: weakly-locally-compact = true
public theorem cert22f056f8b1dd60d7 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-long-circle: weight-at-most-c = true
public theorem cert317c77daca2083d5 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_longCircle.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-long-circle: countable-pi-character = true
public theorem certade5c38157eb1205 : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.piCharacter_tail_longCircle (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-long-circle
public theorem cert22826fef77a1ef33 : Nonempty TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.nonempty
-- Condition nontrivial of omega-one-tail-long-circle
public theorem cert8ea80572278d2a74 : Nontrivial TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.nontrivial
-- one-point-space
noncomputable example : TopologicalSpace Unit := inferInstance
-- one-point-space: admits-topological-group-structure = true
public theorem certd124a1dfd52f6a89 : TopologyByExample.AdmitsTopologicalGroupStructure Unit :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
-- one-point-space: contractible = true
public theorem cert8c50fa65c3eb39d5 : ContractibleSpace Unit :=
    TopologyByExample.PolishSpaces.unit_contractible
-- one-point-space: cw-complex = true
public theorem cert75ceda3dd6a8874e : TopologyByExample.CWComplexSpace Unit :=
    TopologyByExample.CWManifolds.unit_cwComplexSpace
-- one-point-space: embeddable-in-real-line = true
public theorem cert629f564bdf39406d : TopologyByExample.EmbeddableInRealLine Unit :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
-- one-point-space: fixed-point-property = true
public theorem cert035f39bc01549046 : TopologyByExample.FixedPointProperty Unit :=
    TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
-- one-point-space: locally-n-euclidean = true
public theorem cert0e7e484be12e41cb : TopologyByExample.LocalModels.Fixed false Unit :=
    TopologyByExample.LocalModels.point
-- one-point-space: rigid = true
public theorem certf9fce2a1147ac51b : TopologyByExample.RigidSpace Unit :=
    TopologyByExample.PolishSpaces.rigid_of_subsingleton
-- one-point-space: subsingleton = true
public theorem cert595bc0259eae046f : Subsingleton Unit :=
    inferInstance
-- one-point-space: topological-manifold-with-boundary = true
public theorem cert99b44728ef626af7 : TopologyByExample.LocalModels.Manifold true Unit :=
    TopologyByExample.ForbiddenTriples.point_manifold
-- Condition nonempty of one-point-space
public theorem cert77c9f34da2c301ae : Nonempty Unit :=
    inferInstance
-- opc-wilansky-coherence-space
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) := inferInstance
-- opc-wilansky-coherence-space: coherent = false
public theorem cert517179e63b0c72d8 : ¬(TopologyByExample.CoherentSpace (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace)) :=
    TopologyByExample.CoreOnePointTransfers.not_coherentSpace_onePoint_wilanskyCoherence
-- Condition nonempty of opc-wilansky-coherence-space
public theorem cert12129960865ba917 : Nonempty (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    inferInstance
-- open-nat-indiscrete-loop-cube
noncomputable example : TopologicalSpace TopologyByExample.OpenNatIndiscreteLoopCube := inferInstance
-- open-nat-indiscrete-loop-cube: arc-connected = true
public theorem certc660c53f8c6a99af : TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.arcConnectedSpace
-- open-nat-indiscrete-loop-cube: cardinality-at-most-2-to-c = true
public theorem certd5d2328e0bcc1272 : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.mk_le_two_pow_continuum
-- open-nat-indiscrete-loop-cube: cardinality-c = false
public theorem certd9225d7fa1c1eaac : ¬(Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube = Cardinal.continuum) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.mk_ne_continuum
-- open-nat-indiscrete-loop-cube: coherent = true
public theorem certdf0fa698782ba051 : TopologyByExample.CoherentSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.coherentSpace
-- open-nat-indiscrete-loop-cube: completely-normal = false
public theorem cert1dc9ef32ec889f2c : ¬(CompletelyNormalSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_completelyNormalSpace
-- open-nat-indiscrete-loop-cube: contractible = true
public theorem cert52019e3c20fe4d58 : ContractibleSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-indiscrete-loop-cube: countable-tightness = false
public theorem cert7803f78e1672a7cf : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_countablyTightSpace
-- open-nat-indiscrete-loop-cube: countably-metacompact = false
public theorem certad4588bf4acef7fd : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_countablyMetacompactSpace
-- open-nat-indiscrete-loop-cube: h-space = true
public theorem certcbd9f9c10b707c52 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-indiscrete-loop-cube: has-countable-dispersion-set = false
public theorem cert64670a918a6cf972 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_hasCountableDispersionSet
-- open-nat-indiscrete-loop-cube: hyperconnected = false
public theorem cert5b8702bbfc26df46 : ¬(PreirreducibleSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_preirreducibleSpace
-- open-nat-indiscrete-loop-cube: locally-arc-connected = false
public theorem cert57d7a355d5e6e287 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_locallyArcConnectedSpace
-- open-nat-indiscrete-loop-cube: locally-compact = true
public theorem cert6307baaa1b0d1f27 : LocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.locallyCompactSpace
-- open-nat-indiscrete-loop-cube: locally-path-connected = true
public theorem certd96f06a345d302a9 : LocallyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.locallyPathConnectedSpace
-- open-nat-indiscrete-loop-cube: locally-relatively-compact = false
public theorem certd712a86bfd123b4f : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_locallyRelativelyCompactSpace
-- open-nat-indiscrete-loop-cube: second-category = true
public theorem cert65a491f93d5b8423 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_isMeagre_univ
-- open-nat-indiscrete-loop-cube: semiregular = false
public theorem cert902d473c2bb63695 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_semiregularSpace
-- open-nat-indiscrete-loop-cube: separable = true
public theorem cert2362a941267c2f7a : TopologicalSpace.SeparableSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.separableSpace
-- open-nat-indiscrete-loop-cube: sigma-compact = true
public theorem certaffa403a6c842515 : SigmaCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.sigmaCompactSpace
-- open-nat-indiscrete-loop-cube: t0 = false
public theorem cert30995656fc1e195c : ¬(T0Space TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_t0Space
-- open-nat-indiscrete-loop-cube: ultraconnected = true
public theorem cert2a287796f28b832e : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.ultraconnectedSpace
-- open-nat-indiscrete-loop-cube: weakly-locally-compact = true
public theorem cert4bf10d23d0f9d5d7 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- open-nat-indiscrete-loop-cube: countable-pi-character = false
public theorem certe44caf2cda66d5d5 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenNatIndiscreteLoopCube) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LoopCube.piCharacter_le))
-- open-nat-indiscrete-loop-cube: countable-spread = false
public theorem cert9e2e45cb6a4537cc : ¬(TopologyByExample.CountableSpread TopologyByExample.OpenNatIndiscreteLoopCube) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LoopCube.spread_le))
-- open-nat-indiscrete-loop-cube: cardinality-2-to-c = true
public theorem certc9b870ae6622c596 : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.LoopCube.size
-- open-nat-indiscrete-loop-cube: weight-at-most-c = true
public theorem cert95fd437844d87f6d : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.LoopCube.weight_le)
-- Condition nonempty of open-nat-indiscrete-loop-cube
public theorem certdc8a89baccdc254b : Nonempty TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.nonempty
-- Condition nontrivial of open-nat-indiscrete-loop-cube
public theorem certb0bdf9b3ab60dd01 : Nontrivial TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.nontrivial
-- open-nat-sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.OpenNatSierpinskiCircle := inferInstance
-- open-nat-sierpinski-circle: arc-connected = true
public theorem certac47156e7a849155 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.arcConnectedSpace
-- open-nat-sierpinski-circle: coherent = true
public theorem certabfb5ecea874e9b4 : TopologyByExample.CoherentSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.coherentSpace
-- open-nat-sierpinski-circle: completely-normal = true
public theorem cert0374fa34ab21104e : CompletelyNormalSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.completelyNormalSpace
-- open-nat-sierpinski-circle: contractible = true
public theorem cert23124e0c6a8d02e3 : ContractibleSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-sierpinski-circle: countably-metacompact = false
public theorem cert8918b6bea4f8b4dc : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.OpenNatSierpinskiCircle.not_countablyMetacompactSpace
-- open-nat-sierpinski-circle: extremally-disconnected = false
public theorem certd4d832df412551f7 : ¬(ExtremallyDisconnected TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_extremallyDisconnected
-- open-nat-sierpinski-circle: h-space = true
public theorem certc528db17c96a6188 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-sierpinski-circle: has-countable-dispersion-set = true
public theorem cert70ec81138b9e3eaf : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.hasCountableDispersionSet
-- open-nat-sierpinski-circle: locally-arc-connected = false
public theorem cert2cf16a353e2edf9c : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.OpenNatSierpinskiCircle.not_locallyArcConnectedSpace
-- open-nat-sierpinski-circle: locally-compact = true
public theorem certaf89d46d980e6fdf : LocallyCompactSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.locallyCompactSpace
-- open-nat-sierpinski-circle: locally-path-connected = true
public theorem cert7e0209071e7270b9 : LocallyPathConnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.locallyPathConnectedSpace
-- open-nat-sierpinski-circle: locally-relatively-compact = false
public theorem cert346124fb28d86b9f : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_locallyRelativelyCompactSpace
-- open-nat-sierpinski-circle: second-category = true
public theorem certf2285faf4137ccd5 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_isMeagre_univ
-- open-nat-sierpinski-circle: second-countable = true
public theorem cert4f09b0644917da0e : SecondCountableTopology TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.secondCountableTopology
-- open-nat-sierpinski-circle: semiregular = false
public theorem certb3afccf7e48a4ebf : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_semiregularSpace
-- open-nat-sierpinski-circle: t0 = true
public theorem cert32948c7fd5a373bd : T0Space TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.t0Space
-- open-nat-sierpinski-circle: ultraconnected = true
public theorem cert356a4d5762933075 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.ultraconnectedSpace
-- open-nat-sierpinski-circle: weakly-locally-compact = true
public theorem cert3f3e37343d6590a8 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-sierpinski-circle
public theorem certb5ff76e8a3df90b1 : Nonempty TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.nonempty
-- Condition nontrivial of open-nat-sierpinski-circle
public theorem cert7893c8197f5fac16 : Nontrivial TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.nontrivial
-- radial-metric
noncomputable example : TopologicalSpace TopologyByExample.RadialMetric := inferInstance
-- radial-metric: cardinality-c = true
public theorem cert3de1ede8d698f755 : Cardinal.mk TopologyByExample.RadialMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-metric: closed-discrete-continuum = true
public theorem certe74f3477ba728ae5 : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
-- radial-metric: completely-metrizable = true
public theorem certd6a1ae375fab8fa0 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: contractible = true
public theorem certa9813506851bf6ad : ContractibleSpace TopologyByExample.RadialMetric :=
    TopologyByExample.HomotopyMore.radialMetric
-- radial-metric: cut-point-space = true
public theorem certb89dba5ffc4c87cd : TopologyByExample.CutPointSpace TopologyByExample.RadialMetric :=
    TopologyByExample.CutMore.metric
-- radial-metric: fixed-point-property = false
public theorem cert15795c30f230ba83 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_fixedPointProperty
-- radial-metric: has-countable-dispersion-set = false
public theorem cert74d824870bd6d2c7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialMetric) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.radialMetric_not_hasCountableDispersionSet
-- radial-metric: locally-arc-connected = true
public theorem cert2240b270a394176f : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialMetric :=
    TopologyByExample.RadialMetric.locallyArcConnectedSpace
-- radial-metric: nowhere-locally-compact = false
public theorem certd6b8b9f0f48706fb : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_nowhere
-- radial-metric: path-connected = true
public theorem cert36ebbe38f3258864 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: separable-compression = true
public theorem cert80aefd1843c8c575 : TopologyByExample.SeparableCompression TopologyByExample.RadialMetric :=
    TopologyByExample.SeparableCompression.radial
-- radial-metric: weakly-locally-compact = false
public theorem cert430af8572acb7b53 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
-- Result radial-metric/lines-euclidean: Each line through the origin carries the Euclidean metric
noncomputable example := @TopologyByExample.RadialMetric.isometry_line
assert_standard_axioms TopologyByExample.RadialMetric.isometry_line
-- Condition nonempty of radial-metric
public theorem cert36d303e90dd8b25f : Nonempty TopologyByExample.RadialMetric :=
    inferInstance
-- radial-plane
noncomputable example : TopologicalSpace TopologyByExample.RadialPlane := inferInstance
-- radial-plane: arc-connected = true
public theorem certbf91a2bd31d24304 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.ArcExampleCoverage.radialPlane_arc
-- radial-plane: baire = true
public theorem certc9646b00b70731e1 : BaireSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.baireSpace
-- radial-plane: cardinality-c = true
public theorem cert1582f677cf88167d : Cardinal.mk TopologyByExample.RadialPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- radial-plane: closed-discrete-continuum = true
public theorem cert95f50258a58e3715 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
-- radial-plane: countably-metacompact = false
public theorem cert922f1ed559e14a0c : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_countablyMetacompactSpace
-- radial-plane: fixed-point-property = false
public theorem certb25bb0980daa6fb3 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_fixedPointProperty
-- radial-plane: frechet-urysohn = false
public theorem cert65e0ae046d6ff535 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_frechetUrysohnSpace
-- radial-plane: has-countable-dispersion-set = false
public theorem certc81c50c30cbb4a52 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialPlane) :=
    TopologyByExample.TailCleanupMainClosures.radialPlane_not_hasCountableDispersionSet
-- radial-plane: has-cut-point = false
public theorem cert17089cacc7459ce1 : ¬(TopologyByExample.HasCutPoint TopologyByExample.RadialPlane) :=
    TopologyByExample.CutMore.radialPlane
-- radial-plane: homogeneous = true
public theorem certe945155a63623554 : TopologyByExample.HomogeneousSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.homogeneous
-- radial-plane: locally-arc-connected = true
public theorem certee71a5a6d2bc98b2 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.locallyArcConnectedSpace
-- radial-plane: pseudocompact = false
public theorem certa778bef3eba35411 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_pseudocompactSpace
-- radial-plane: semiregular = false
public theorem cert5c96a2da6e40588a : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_semiregularSpace
-- radial-plane: separable = true
public theorem certcac3e716e1edba76 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.separableSpace
-- radial-plane: sequential = true
public theorem cert8a4f26554b45c85c : SequentialSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.sequential
-- radial-plane: submetrizable = true
public theorem cert113a3df707ebd2c3 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.submetrizableSpace
-- Result radial-plane/lines-continuous: Every line is continuous
noncomputable example := @TopologyByExample.RadialPlane.continuous_line
assert_standard_axioms TopologyByExample.RadialPlane.continuous_line
-- Result radial-plane/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.RadialPlane.continuous_toPlane
assert_standard_axioms TopologyByExample.RadialPlane.continuous_toPlane
-- Result radial-plane/finite-on-lines-closed-discrete: A set meeting every line in finitely many points is closed and discrete
noncomputable example := @TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line
assert_standard_axioms TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line
-- Result radial-plane/circle-closed-discrete: The unit circle is closed, discrete, of cardinality at least continuum
noncomputable example := @TopologyByExample.RadialPlane.isClosed_isDiscrete_mk_circle
assert_standard_axioms TopologyByExample.RadialPlane.isClosed_isDiscrete_mk_circle
-- Condition nonempty of radial-plane
public theorem certaf83b8e77dce3fb4 : Nonempty TopologyByExample.RadialPlane :=
    inferInstance
-- rationals
noncomputable example : TopologicalSpace ℚ := inferInstance
-- rationals: admits-topological-group-structure = true
public theorem cert7538a2161b098d9b : TopologyByExample.AdmitsTopologicalGroupStructure ℚ :=
    TopologyByExample.HomeoGroups.rat_admitsGroup
-- rationals: compact-open-homeo-group = false
public theorem cert3c7e18c48f5365e9 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
-- rationals: countable-homeomorphism-group = false
public theorem certf263e31a66023a3b : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_countableHomeo
-- rationals: countable = true
public theorem certe479f2ac8a811312 : Countable ℚ :=
    inferInstance
-- rationals: has-isolated-point = false
public theorem certff4eaac3f483a71e : ¬(TopologyByExample.HasIsolatedPoint ℚ) :=
    TopologyByExample.Rationals.not_hasIsolatedPoint
-- rationals: metrizable = true
public theorem cert3c5309a1c10d9c04 : TopologicalSpace.MetrizableSpace ℚ :=
    inferInstance
-- rationals: strongly-2-homogeneous = true
public theorem certe59258e912243387 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ :=
    TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
-- rationals: strongly-locally-homogeneous = true
public theorem certa1aefb6213c6f811 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ :=
    TopologyByExample.HomeoGroups.rat_slh
-- rationals: torsion-homeomorphism-group = false
public theorem cert596f0ffea653487d : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_torsion
-- rationals: weakly-locally-compact = false
public theorem certb1a5702ee3b11954 : ¬(WeaklyLocallyCompactSpace ℚ) :=
    TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
-- Result rationals/compact-sets-have-empty-interior: Compact sets have empty interior
noncomputable example := @Rat.interior_compact_eq_empty
assert_standard_axioms Rat.interior_compact_eq_empty
-- Condition nonempty of rationals
public theorem certe85da78fb1f0de06 : Nonempty ℚ :=
    inferInstance
-- Condition nontrivial of rationals
public theorem cert330b3ccb9d3306ad : Nontrivial ℚ :=
    inferInstance
-- real-scott
noncomputable example : TopologicalSpace TopologyByExample.RealScottSpace := inferInstance
-- real-scott: baire = false
public theorem cert0a503a3f46c5d771 : ¬(BaireSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_baireSpace
-- real-scott: c-space = true
public theorem cert5c9a4394fc45e0af : TopologyByExample.CSpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: coherent = true
public theorem certd91e770e219be3c3 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: compact-open-basis = false
public theorem cert18efcbec6d8aa1c5 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_prespectralSpace
-- real-scott: compact = false
public theorem cert035b67c90870d767 : ¬(CompactSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_compactSpace
-- real-scott: completely-normal = true
public theorem cert1ec6eb44abe69933 : CompletelyNormalSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.realScottSpace_completelyNormalSpace
-- real-scott: countable = false
public theorem cert2241040624bd56ec : ¬(Countable TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_countable
-- real-scott: d-space = false
public theorem certdff1670bf46fe1f6 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_dSpace
-- real-scott: has-countable-dispersion-set = false
public theorem cert58155cd202cc8e0a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealScottSpace) :=
    TopologyByExample.realScottSpace_not_hasCountableDispersionSet
-- real-scott: hyperconnected = true
public theorem certa3757f5cccf16425 : PreirreducibleSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.RealScottSpace.preirreducibleSpace
-- real-scott: locally-arc-connected = true
public theorem cert0b516a09c188afa7 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.realScottSpace_locallyArcConnectedSpace
-- real-scott: scott = true
public theorem cert0fbf65ade1896b73 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: second-countable = true
public theorem certc3009d7bfb52efa7 : SecondCountableTopology TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: t-d = false
public theorem certca5758da4105c0ee : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_tdSpace
-- real-scott: t0 = true
public theorem cert74a7ecedbcfda4d3 : T0Space TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: ultraconnected = true
public theorem certc3a85f51fc0aac6a : TopologyByExample.UltraconnectedSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.RealScottSpace.ultraconnectedSpace
-- Condition nonempty of real-scott
public theorem cert48293b34c3a8b606 : Nonempty TopologyByExample.RealScottSpace :=
    inferInstance
-- reciprocal-deletion
noncomputable example : TopologicalSpace TopologyByExample.PolishLineGap.Space := inferInstance
-- reciprocal-deletion: completely-metrizable = true
public theorem cert6ee6500333d307d9 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.completelyMetrizable
-- reciprocal-deletion: embeddable-in-real-line = true
public theorem cert2d451e4c9ed7481a : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.embeddableInRealLine
-- reciprocal-deletion: has-isolated-point = false
public theorem cert532ec1fdb7e65f93 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_hasIsolatedPoint
-- reciprocal-deletion: locally-compact = false
public theorem certc0cc475265538a4f : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_locallyCompact
-- reciprocal-deletion: sigma-compact = true
public theorem certf58126ad7b702d2e : SigmaCompactSpace TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.sigmaCompact
-- reciprocal-deletion: totally-disconnected = false
public theorem cert338e2760dc6c53b2 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_totallyDisconnected
-- Condition nonempty of reciprocal-deletion
public theorem cert91c1ad5426f557b6 : Nonempty TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.nonempty
-- refined-erdos-infinity
noncomputable example : TopologicalSpace TopologyByExample.RefinedErdosInfinity := inferInstance
-- refined-erdos-infinity: baire = true
public theorem certf7b9da8c5e951e41 : BaireSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: functionally-hausdorff = true
public theorem cert0b00e34a1d5c7777 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: has-dispersion-point = true
public theorem cert16b32a518212ec7f : TopologyByExample.HasDispersionPoint TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: metacompact = true
public theorem cert446649eee9679a68 : TopologyByExample.MetacompactSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: pseudocompact = false
public theorem cert63f5f52ae4298219 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_pseudocompactSpace
-- refined-erdos-infinity: second-countable = true
public theorem cert63cdb4fb4d7f89d7 : SecondCountableTopology TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: semiregular = false
public theorem cert53af5ed9351f0e81 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_semiregularSpace
-- refined-erdos-infinity: sigma-compact = false
public theorem cert7bb67af1bd4f9e0c : ¬(SigmaCompactSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_sigmaCompactSpace
-- Result refined-erdos-infinity/refinement-set: A countable set converging towards the dispersion point
noncomputable example := @TopologyByExample.RefinedErdosInfinity.exists_deletedSet
assert_standard_axioms TopologyByExample.RefinedErdosInfinity.exists_deletedSet
-- Condition nonempty of refined-erdos-infinity
public theorem certce61de3f79c0a421 : Nonempty TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- rigid-cardinal-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidTree.Tree := inferInstance
-- rigid-cardinal-tree: anticompact = true
public theorem certc1160007ce67b058 : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: cardinality-at-most-2-to-c = false
public theorem cert913304c38e3391b0 : ¬(Cardinal.mk TopologyByExample.Spaces.RigidTree.Tree ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.RigidTree.not_mk_le_two_pow_continuum
-- rigid-cardinal-tree: countable-chain-condition = false
public theorem cert83319d1e6ce70b5a : ¬(∀ S : Set (Set TopologyByExample.Spaces.RigidTree.Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.RigidTree.not_countableChainCondition
-- rigid-cardinal-tree: countable-tightness = false
public theorem certf8723428dac9a2b8 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_countablyTightSpace
-- rigid-cardinal-tree: has-isolated-point = false
public theorem cert528cc9dc491c7a0b : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_hasIsolatedPoint
-- rigid-cardinal-tree: lindelof = false
public theorem certb839cad3b62a67fc : ¬(LindelofSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_lindelofSpace
-- rigid-cardinal-tree: locally-connected = false
public theorem cert248fb35306c5a2d9 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_locallyConnectedSpace
-- rigid-cardinal-tree: p-space = true
public theorem cert021b30ce2125598b : TopologyByExample.PSpace TopologyByExample.Spaces.RigidTree.Tree :=
    TopologyByExample.Spaces.RigidTree.pSpace
-- rigid-cardinal-tree: pseudocompact = false
public theorem certa8263cc62b616aaa : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_pseudocompactSpace
-- rigid-cardinal-tree: rigid = true
public theorem cert7f53f0a70a96c96f : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: t1 = true
public theorem certb8bdc89d13bf2388 : T1Space TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: weakly-locally-compact = false
public theorem certbae4235a28d43d35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_weaklyLocallyCompactSpace
-- rigid-cardinal-tree: zero-dimensional = true
public theorem certb9fbcfa4b449bfe6 : ZeroDimensionalSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
-- rigid-cardinal-tree-dense-point-extension: anticompact = true
public theorem certd904101225f3ef37 : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: cardinality-at-most-2-to-c = false
public theorem certe5ba55742fb05d93 : ¬(Cardinal.mk TopologyByExample.Spaces.RigidTree.DenseExtension ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_mk_le_two_pow_continuum
-- rigid-cardinal-tree-dense-point-extension: connected = true
public theorem certecedd5f05846b9b2 : PreconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: countable-chain-condition = false
public theorem cert43f828fd44bbd64b : ¬(∀ S : Set (Set TopologyByExample.Spaces.RigidTree.DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_countableChainCondition
-- rigid-cardinal-tree-dense-point-extension: countable-tightness = false
public theorem certee18eb4c4bb051d1 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_countablyTightSpace
-- rigid-cardinal-tree-dense-point-extension: fixed-point-property = true
public theorem cert915e4e2e3a0170a0 : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: has-dispersion-point = true
public theorem certb666880abc8d587e : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: lindelof = false
public theorem cert6f4916dc3412aa48 : ¬(LindelofSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_lindelofSpace
-- rigid-cardinal-tree-dense-point-extension: normal = false
public theorem certb11f867379ba8ecc : ¬(NormalSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_normalSpace
-- rigid-cardinal-tree-dense-point-extension: paracompact = false
public theorem cert27caf9558ca6b527 : ¬(ParacompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_paracompactSpace
-- rigid-cardinal-tree-dense-point-extension: rigid = true
public theorem certeed467e762d898cf : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: second-category = false
public theorem cert11294274825df05c : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RigidTree.DenseExtension)) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_not_isMeagre_univ
-- rigid-cardinal-tree-dense-point-extension: sequentially-discrete = true
public theorem cert76ef0ca7bf3249c7 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: t1 = true
public theorem cert247fb86ccf9b7199 : T1Space TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: t2 = false
public theorem cert52c56c1952426263 : ¬(T2Space TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_t2Space
-- rigid-cardinal-tree-dense-point-extension: totally-path-disconnected = true
public theorem cert92205c1c7365e641 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: weight-at-most-c = false
public theorem certdb24a0a7b12abdb7 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_weightAtMostContinuum
-- second-limit-ordinal
noncomputable example : TopologicalSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) := inferInstance
-- member second-limit-ordinal of countable-ordinal-spaces: hypothesis countable, above-omega, successor; witness α := TopologyByExample.OrdinalSpace.secondLimitSuccessor
example : Countable (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor) :=
    TopologyByExample.OrdinalSpace.secondLimit_countable
example : Ordinal.omega0 < TopologyByExample.OrdinalSpace.secondLimitSuccessor :=
    TopologyByExample.OrdinalSpace.omega_lt_secondLimitSuccessor
example : ¬Order.IsSuccLimit TopologyByExample.OrdinalSpace.secondLimitSuccessor :=
    TopologyByExample.OrdinalSpace.secondLimitSuccessor_not_limit
-- second-limit-ordinal: compact = true, from countable-ordinal-spaces/compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    CompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.compactSpace h_successor
-- second-limit-ordinal: countable = true, from countable-ordinal-spaces/countable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Countable (Set.Iio α) := by
  exact inferInstance
-- second-limit-ordinal: linearly-orderable = true, from countable-ordinal-spaces/linearly-orderable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ∃ o : LinearOrder (Set.Iio α), @OrderTopology (Set.Iio α) _ o.toPreorder := by
  exact TopologyByExample.OrdinalSpace.linearlyOrderable
-- second-limit-ordinal: nonempty = true, from countable-ordinal-spaces/nonempty, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Nonempty (Set.Iio α) := by
  exact ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- second-limit-ordinal: discrete = false, from countable-ordinal-spaces/not-discrete, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ¬(DiscreteTopology (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- second-limit-ordinal: ordinal-space = true, from countable-ordinal-spaces/ordinal-space, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    TopologyByExample.OrdinalTopologySpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.ordinalTopology
-- second-limit-ordinal: scattered = true, from countable-ordinal-spaces/scattered, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    TopologyByExample.ScatteredSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.scatteredSpace
-- second-limit-ordinal: weakly-locally-compact = true, from countable-ordinal-spaces/weakly-locally-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    WeaklyLocallyCompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- second-limit-ordinal: door = false
public theorem certa3e57b8680742e62 : ¬(TopologyByExample.DoorSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) :=
    TopologyByExample.OrdinalSpace.secondLimit_not_door
-- seq-compact-non-urysohn-hausdorff
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff := inferInstance
-- seq-compact-non-urysohn-hausdorff: baire = true
public theorem cert00ef065764fb2f1e : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_baire
-- seq-compact-non-urysohn-hausdorff: cardinality-at-most-2-to-c = true
public theorem cert4b7823387f7267d6 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_cardLeTwoPowC
-- Case 1 of seq-compact-non-urysohn-hausdorff/cardinality-c: ch → cardinality-c = true
public theorem certe36210a878c2326e : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 2 of seq-compact-non-urysohn-hausdorff/cardinality-c: ~ch → cardinality-c = false
public theorem cert09dc90b8829edeee : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 1 of seq-compact-non-urysohn-hausdorff/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert517ff6f350e94533 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 2 of seq-compact-non-urysohn-hausdorff/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certbe39f44846a9f420 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- seq-compact-non-urysohn-hausdorff: countable-chain-condition = false
public theorem cert6d2015d624b2a8b9 : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_not_ccc
-- seq-compact-non-urysohn-hausdorff: countable-tightness = false
public theorem cert3b6574851d3e0007 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_not_countablyTight
-- seq-compact-non-urysohn-hausdorff: scattered = true
public theorem cert4c230013465e8c76 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.ScatteredGaps.poles
-- seq-compact-non-urysohn-hausdorff: semiregular = true
public theorem certc410356a704c6a79 : TopologyByExample.SemiregularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_semiregular
-- seq-compact-non-urysohn-hausdorff: sequentially-compact = true
public theorem cert5fb30dc906fef9ea : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    inferInstance
-- seq-compact-non-urysohn-hausdorff: t2 = true
public theorem cert7309d88926614fbf : T2Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    inferInstance
-- seq-compact-non-urysohn-hausdorff: urysohn = false
public theorem certa072137299660b3d : ¬(T25Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_not_urysohn
-- Condition nonempty of seq-compact-non-urysohn-hausdorff
public theorem certd183c30df4b7c675 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_not_urysohn)
-- spec-reals
noncomputable example : TopologicalSpace TopologyByExample.SpecRealSpace := inferInstance
-- spec-reals: arc-connected = true
public theorem cert6c2a8ab093425874 : TopologyByExample.ArcConnectedSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_arcConnectedSpace
-- spec-reals: baire = true
public theorem cert2e8d1492117bc474 : BaireSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instBaireSpace
-- spec-reals: c-space = false
public theorem cert1cf5f56a3e9313e0 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_cSpace
-- spec-reals: cardinality-c = true
public theorem cert39321652dda9cc88 : Cardinal.mk TopologyByExample.SpecRealSpace = Cardinal.continuum :=
    TopologyByExample.specRealSpace_cardinality_c
-- spec-reals: countable = false
public theorem cert863b34095e6388a8 : ¬(Countable TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_countable
-- spec-reals: finite = false
public theorem cert2f493213bc974b7d : ¬(Finite TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_finite
-- spec-reals: first-countable = false
public theorem certda0eb8bbcaf7db42 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_firstCountableTopology
-- spec-reals: frechet-urysohn = true
public theorem certb1d5a058393761df : FrechetUrysohnSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_frechetUrysohnSpace
-- spec-reals: has-countable-dispersion-set = false
public theorem cert75fddc229488af0c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SpecRealSpace) :=
    TopologyByExample.specRealSpace_not_hasCountableDispersionSet
-- spec-reals: hyperconnected = true
public theorem certa1b4de04580f02df : PreirreducibleSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.preirreducibleSpace
-- spec-reals: locally-arc-connected = true
public theorem cert949d47937b34e53b : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_locallyArcConnectedSpace
-- spec-reals: noetherian = true
public theorem cert8823e148a3f022ed : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instNoetherianSpace
-- spec-reals: normal = false
public theorem cert961a471281d24e48 : ¬(NormalSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.specRealSpace_not_normalSpace
-- spec-reals: scott = false
public theorem certe00091aef04edbc0 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_scottTopologySpace
-- spec-reals: separable = true
public theorem certf8b167b7d095a4a6 : TopologicalSpace.SeparableSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_separableSpace
-- spec-reals: sober = true
public theorem cert6d54b56d7f871944 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instSoberSpace
-- spec-reals: t-d = false
public theorem certe71aa476ea573f62 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_tdSpace
-- spec-reals: t0 = true
public theorem cert4602e547ceaffcc5 : T0Space TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instT0Space
-- spec-reals: ultraconnected = false
public theorem certa6995e93718ca209 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_ultraconnectedSpace
-- Condition nonempty of spec-reals
public theorem certb53b1ec0b5790922 : Nonempty TopologyByExample.SpecRealSpace :=
    inferInstance
-- sphere-cross-rp2-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := inferInstance
-- sphere-cross-rp2-stick: abelian-fundamental-group = true
public theorem certd533d0c90f3a4e6f : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.abelian
-- sphere-cross-rp2-stick: aspherical = false
public theorem cert39705ed90c118a9f : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.asph
-- sphere-cross-rp2-stick: compact = true
public theorem cert4a4059f39dea370d : CompactSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.compact
-- sphere-cross-rp2-stick: connected = true
public theorem cert889717deefaa686e : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.connected
-- sphere-cross-rp2-stick: cw-complex = true
public theorem certc4432ece5c6703db : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.cw
-- sphere-cross-rp2-stick: euler-characteristic-zero = false
public theorem cert1041157c51d5cf46 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.euler
-- sphere-cross-rp2-stick: finite-fundamental-group = true
public theorem certdf036998fdddd371 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.finiteGroup
-- sphere-cross-rp2-stick: finitely-many-orbits = true
public theorem certc68a0a0630b7d987 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.orbits
-- sphere-cross-rp2-stick: fixed-point-property = false
public theorem cert5d05bd152902e3f6 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.noFpp
-- sphere-cross-rp2-stick: h-space = false
public theorem cert5eedcb59c761d1a1 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.hspace
-- sphere-cross-rp2-stick: homeomorphism-fixed-point-property = true
public theorem certef444558639fede3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.hfpp
-- sphere-cross-rp2-stick: homogeneous = false
public theorem certecfbb4b516956482 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.nonhomogeneous
-- sphere-cross-rp2-stick: torsion-free-fundamental-group = false
public theorem cert53b794a721fbf8a5 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.torsion
-- Condition nonempty of sphere-cross-rp2-stick
public theorem cert376593f344694272 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    inferInstance
-- sphere-cross-three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := inferInstance
-- sphere-cross-three-sphere-stick: aspherical = false
public theorem cert72e2feae3feb32bc : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.asph
-- sphere-cross-three-sphere-stick: compact = true
public theorem cert64a2d4743e82e38c : CompactSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.compact
-- sphere-cross-three-sphere-stick: connected = true
public theorem cert6b9d597e43daba5a : PreconnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.connected
-- sphere-cross-three-sphere-stick: cw-complex = true
public theorem cert62aaa6402f6f34c2 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.cw
-- sphere-cross-three-sphere-stick: euler-characteristic-zero = true
public theorem certc5a4ee6f5ad4a909 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.euler
-- sphere-cross-three-sphere-stick: finitely-many-orbits = true
public theorem cert3cf934c56eedfb08 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.orbits
-- sphere-cross-three-sphere-stick: fixed-point-property = false
public theorem certdb70f2908d9eaba7 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.noFpp
-- sphere-cross-three-sphere-stick: h-space = false
public theorem cert8f57aaadbbb9407e : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.hspace
-- sphere-cross-three-sphere-stick: homeomorphism-fixed-point-property = true
public theorem certba8539be783f8ed9 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.hfpp
-- sphere-cross-three-sphere-stick: homogeneous = false
public theorem cert68fc64a97a23e6b4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.nonhomogeneous
-- sphere-cross-three-sphere-stick: simply-connected = true
public theorem cert6e224c49b409fd7b : SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.simply
-- sphere-cross-three-sphere-stick: torsion-free-homology = true
public theorem certa3bf695fc30faf86 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.homology
-- Condition nonempty of sphere-cross-three-sphere-stick
public theorem certa415cc21d069cec6 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    inferInstance
-- strong-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.StrongUltrafilter := inferInstance
-- strong-ultrafilter: anticompact = true
public theorem cert6fee402b930b00d2 : TopologyByExample.AnticompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.anticompact
-- strong-ultrafilter: cardinality-2-to-c = true
public theorem certcead11827eb26696 : Cardinal.mk TopologyByExample.StrongUltrafilter = 2 ^ Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.strong
-- strong-ultrafilter: cardinality-c = false
public theorem cert062aa4d468057e13 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.strong_not_continuum
-- strong-ultrafilter: cardinality-less-than-c = false
public theorem certefd0cd13c3461e48 : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter < Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.strong_not_less
-- strong-ultrafilter: closed-discrete-continuum = true
public theorem cert3c7d6cbf5a5488f9 : ∃ s : Set TopologyByExample.StrongUltrafilter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.StrongUltrafilter.exists_closed_discrete_continuum_le
-- strong-ultrafilter: countable-tightness = true
public theorem certdf150cb49058eb91 : TopologyByExample.CountablyTightSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.TailCleanupMainClosures.strongUltrafilter_countablyTightSpace
-- strong-ultrafilter: countably-metacompact = true
public theorem cert8425aaa21b325acc : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.countablyMetacompactSpace
-- strong-ultrafilter: extremally-disconnected = true
public theorem cert0d88aca4da2acaf1 : ExtremallyDisconnected TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.extremallyDisconnected
-- strong-ultrafilter: gdelta-space = true
public theorem cert23327539dd931060 : TopologyByExample.GDeltaSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.gdeltaSpace
-- strong-ultrafilter: locally-countable = true
public theorem cert62b4d351ae25efb9 : TopologyByExample.LocallyCountableSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.locallyCountable
-- strong-ultrafilter: pseudocompact = true
public theorem certbb088d77ee161bfd : TopologyByExample.PseudocompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.pseudocompactSpace
-- strong-ultrafilter: scattered = true
public theorem cert7af3460740643e83 : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.scatteredSpace
-- strong-ultrafilter: semiregular = false
public theorem certd6c9c5ce3987d830 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongUltrafilter) :=
    TopologyByExample.StrongUltrafilter.not_semiregularSpace
-- strong-ultrafilter: separable = true
public theorem cert75612501c4b58535 : TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.separableSpace
-- strong-ultrafilter: sigma-locally-finite-network = true
public theorem cert07eb3ed5f2867410 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.sigmaLocallyFiniteNetwork
-- strong-ultrafilter: strongly-kc = true
public theorem cert16ff27987ecb66c4 : TopologyByExample.StronglyKCSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.stronglyKC
-- strong-ultrafilter: subparacompact = true
public theorem certb3d3cfa1f6b45abe : TopologyByExample.SubparacompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.subparacompact
-- strong-ultrafilter: totally-separated = true
public theorem certd29bc291c6d6db23 : TotallySeparatedSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.totallySeparatedSpace
-- strong-ultrafilter: first-countable = false
public theorem cert1ab7735cf452ce25 : ¬(FirstCountableTopology TopologyByExample.StrongUltrafilter) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.strong_character.ge))
-- strong-ultrafilter: countable-extent = false
public theorem cert163dacb6e67ef05f : ¬(∀ s : Set TopologyByExample.StrongUltrafilter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.strong_extent))
-- Result strong-ultrafilter/clopen-sets: The sets $\widetilde{A}$ are clopen
noncomputable example := @TopologyByExample.StrongUltrafilter.isClopen_clopenSet
assert_standard_axioms TopologyByExample.StrongUltrafilter.isClopen_clopenSet
-- Result strong-ultrafilter/cardinality: Cardinality
noncomputable example := @TopologyByExample.UltrafilterCardinalities.strong
assert_standard_axioms TopologyByExample.UltrafilterCardinalities.strong
-- Condition nonempty of strong-ultrafilter
public theorem certdfb38ff044d81063 : Nonempty TopologyByExample.StrongUltrafilter :=
    inferInstance
-- suslin-parovicenko-zero-dim
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-parovicenko-zero-dim: cardinality-c = true
public theorem certd8afacb37c026969 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.suslinParovicenkoZeroDim_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree
-- suslin-parovicenko-zero-dim: compact = true
public theorem certf67358f241ff6a15 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.compactSpace
-- suslin-parovicenko-zero-dim: connected = false
public theorem cert448209c4bef3b95b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_preconnectedSpace
-- suslin-parovicenko-zero-dim: hereditarily-paracompact = true
public theorem certfbc7f53222a35578 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.hereditarilyParacompactSpace
-- suslin-parovicenko-zero-dim: hereditarily-separable = false
public theorem cert52ea13cc6d33b8fb (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace
-- suslin-parovicenko-zero-dim: perfectly-normal = true
public theorem cert7292ffb1b4a8c386 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.perfectlyNormalSpace
-- suslin-parovicenko-zero-dim: scattered = false
public theorem cert996a62e6bce648a2 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_scatteredSpace
-- suslin-parovicenko-zero-dim: separable = true
public theorem cert8ba86d388fe904d8 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.separableSpace
-- suslin-parovicenko-zero-dim: t2 = true
public theorem cert84345cdac31f2249 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.t2Space
-- suslin-parovicenko-zero-dim: zero-dimensional = true
public theorem certbc018ce7640633ff (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.zeroDimensionalSpace
-- Condition nonempty of suslin-parovicenko-zero-dim
public theorem cert5824ac9c9acdee5e (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.nonempty
-- Condition nontrivial of suslin-parovicenko-zero-dim
public theorem cert67e78fbffaf4739a (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.nontrivial
-- theta-cylinder-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphStick.Cylinder := inferInstance
-- theta-cylinder-stick: abelian-fundamental-group = false
public theorem cert6e34037196a19d8d : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.nonabelian
-- theta-cylinder-stick: aspherical = true
public theorem cert8838f12537cb5faa : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.aspherical
-- theta-cylinder-stick: compact = true
public theorem certdc59c7208c4679ac : CompactSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.compact
-- theta-cylinder-stick: connected = true
public theorem cert483f7a3241b75399 : PreconnectedSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.connected
-- theta-cylinder-stick: cw-complex = true
public theorem certf952392c42dc4c5e : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.cw
-- theta-cylinder-stick: dim-at-most-one = false
public theorem cert50beddda915d77b9 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.dimension
-- theta-cylinder-stick: euler-characteristic-zero = false
public theorem certb8300cd49f2d7e7b : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.euler
-- theta-cylinder-stick: finitely-many-orbits = true
public theorem cert8d5f33135d3772dd : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.finitelyManyOrbits
-- theta-cylinder-stick: fixed-point-property = false
public theorem cert57b8c928fa8ba86f : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.noFpp
-- theta-cylinder-stick: homeomorphism-fixed-point-property = true
public theorem cert6595bc9588e297a3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.hfpp
-- theta-cylinder-stick: homogeneous = false
public theorem cert6508f865d3c2c210 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.nonhomogeneous
-- theta-cylinder-stick: torsion-free-fundamental-group = true
public theorem certf4563c03c9505097 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.torsionFree
-- theta-cylinder-stick: torsion-free-homology = true
public theorem certf04bffb3e090d2ec : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.homology
-- theta-cylinder-stick: trivial-first-homology = false
public theorem cert03d9d48892f8e24b : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.first
-- Condition nonempty of theta-cylinder-stick
public theorem cert4a84d6ec944a8f94 : Nonempty TopologyByExample.GraphStick.Cylinder :=
    inferInstance
-- todorcevic-strong-s-space
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TodorcevicStrongSSpace := inferInstance
-- todorcevic-strong-s-space: cardinality-at-most-c = true
public theorem certea89c57bf220352f (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum :=
    TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
-- Case 1 of todorcevic-strong-s-space/cardinality-c: ch → cardinality-c = true
public theorem cert2a8c8dd2c3093a25 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 2 of todorcevic-strong-s-space/cardinality-c: ~ch → cardinality-c = false
public theorem certa8f2e961b47c28fe (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 1 of todorcevic-strong-s-space/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certcf268390e570ddcb (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 2 of todorcevic-strong-s-space/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert7808b2f43417e486 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- todorcevic-strong-s-space: countable-extent = true
public theorem cert498f676e4f21e230 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ s : Set TopologyByExample.TodorcevicStrongSSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.TodorcevicStrongSSpace.countableExtent required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: countable = false
public theorem cert81a6ed4350c8360c (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_countable
-- todorcevic-strong-s-space: first-countable = true
public theorem certae261a6b985c514e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
-- todorcevic-strong-s-space: fully-t4 = false
public theorem certf7969eaa9a943e02 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: hereditarily-separable = true
public theorem certbc7846e1a90a2134 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.todorcevicStrongS_hereditarilySeparable required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: lindelof = false
public theorem cert564396d50bcbff80 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
-- todorcevic-strong-s-space: locally-compact = true
public theorem certda6bf8bec1df6dec (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : LocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: perfectly-normal = true
public theorem cert7e00d45c79c2da69 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: pseudocompact = false
public theorem cert988d3259e960ec55 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: scattered = true
public theorem cert6af01f11af54287d (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
-- todorcevic-strong-s-space: separable = true
public theorem certa64762f67a09e549 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: submetrizable = true
public theorem certaa1656d4b9fc0d9b (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: t2 = true
public theorem cert1803d2a720f34a37 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: weakly-locally-compact = true
public theorem cert5000e98d7acb618a (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace :=
    by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one; infer_instance
-- todorcevic-strong-s-space: weight-at-most-c = true
public theorem cert4517ae4f906254f0 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.todorcevicStrongS_weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: zero-dimensional = true
public theorem cert1d9d2f2bda0394e0 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- Result todorcevic-strong-s-space/unbounded-scale: An unbounded increasing scale
noncomputable example := @TopologyByExample.TodorcevicStrongS.chosenScale_spec
assert_standard_axioms TopologyByExample.TodorcevicStrongS.chosenScale_spec
-- Result todorcevic-strong-s-space/ordinal-codes: Injective ordinal codes with countable levels
noncomputable example := @TopologyByExample.TodorcevicStrongS.ordinalCode_properties
assert_standard_axioms TopologyByExample.TodorcevicStrongS.ordinalCode_properties
-- Result todorcevic-strong-s-space/compact-clopen-basis: Countable compact clopen neighbourhood bases
noncomputable example := @TopologyByExample.TodorcevicStrongS.compact_clopen_basis
assert_standard_axioms TopologyByExample.TodorcevicStrongS.compact_clopen_basis
-- Result todorcevic-strong-s-space/local-countability: Countable open neighbourhoods
noncomputable example := @TopologyByExample.TodorcevicStrongSSpace.exists_countable_open_nhds
assert_standard_axioms TopologyByExample.TodorcevicStrongSSpace.exists_countable_open_nhds
-- Result todorcevic-strong-s-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.TodorcevicStrongSSpace.cardinality
assert_standard_axioms TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Result todorcevic-strong-s-space/cofinal-meeting: Cofinal tuples meet the defining sets
noncomputable example := @TopologyByExample.TodorcevicStrongS.exists_meeting_of_cofinal_closure
assert_standard_axioms TopologyByExample.TodorcevicStrongS.exists_meeting_of_cofinal_closure
-- Result todorcevic-strong-s-space/closure-strips: Comparing the two finite-power closures
noncomputable example := @TopologyByExample.TodorcevicStrongS.Space.closure_difference_bounded_strips
assert_standard_axioms TopologyByExample.TodorcevicStrongS.Space.closure_difference_bounded_strips
-- Result todorcevic-strong-s-space/finite-power-hereditary-separability: Hereditary separability of every finite power
noncomputable example := @TopologyByExample.TodorcevicStrongSSpace.separableSpace_finite_power_subtype
assert_standard_axioms TopologyByExample.TodorcevicStrongSSpace.separableSpace_finite_power_subtype
-- Result todorcevic-strong-s-space/finite-power-perfect-normality: Perfect normality of every finite power
noncomputable example := @TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace_finite_power
assert_standard_axioms TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace_finite_power
-- Condition nonempty of todorcevic-strong-s-space
public theorem certba55e8b938a57203 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSSpace :=
    inferInstance
-- Condition nontrivial of todorcevic-strong-s-space
public theorem certa27995007ba1086c (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSSpace :=
    inferInstance
-- two-chains-top-scott
noncomputable example : TopologicalSpace TopologyByExample.TwoChainsTopScottSpace := inferInstance
-- two-chains-top-scott: baire = true
public theorem certba54af96e4ba2764 : BaireSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
-- two-chains-top-scott: c-space = false
public theorem cert425be09eb7741d9b : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_cSpace
-- two-chains-top-scott: countable = true
public theorem certbe667cf7c5ff75f9 : Countable TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instCountable
-- two-chains-top-scott: d-space = true
public theorem cert765599a69d33dab3 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instDSpace
-- two-chains-top-scott: finite = false
public theorem cert0ba2b7cba61a5c69 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_finite
-- two-chains-top-scott: has-dispersion-point = false
public theorem cert3f1fd15a98cae926 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_hasDispersionPoint
-- two-chains-top-scott: hyperconnected = true
public theorem certc415f716fe102e2f : PreirreducibleSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.preirreducibleSpace
-- two-chains-top-scott: locally-path-connected = true
public theorem certc039a1350fd260bb : LocallyPathConnectedSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.twoChainsTopScottSpace_locallyPathConnectedSpace
-- two-chains-top-scott: noetherian = true
public theorem certf36c36b5ef334b19 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
-- two-chains-top-scott: normal = false
public theorem cert8cf78c4ee6bcc8f6 : ¬(NormalSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_normalSpace
-- two-chains-top-scott: scattered = false
public theorem cert5fb59f6ded53e8a8 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_scatteredSpace
-- two-chains-top-scott: scott = true
public theorem certd94d0b83000c885e : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
-- two-chains-top-scott: second-countable = true
public theorem certd42e30e1ff12b443 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
-- two-chains-top-scott: sober = true
public theorem cert5cffb1814ed3fcab : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
-- two-chains-top-scott: t-d = false
public theorem cert5c2bf154299e30aa : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
-- two-chains-top-scott: t0 = true
public theorem certa0d5cc9cc9dd3da1 : T0Space TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instT0Space
-- two-chains-top-scott: ultraconnected = false
public theorem certf7b3e25a9a50c34b : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_ultraconnectedSpace
-- Condition nonempty of two-chains-top-scott
public theorem certf8f431bcd6f7447d : Nonempty TopologyByExample.TwoChainsTopScottSpace :=
    inferInstance
-- two-closed-rays-and-interval
noncomputable example : TopologicalSpace TopologyByExample.ClosedRealRaySums.Space := inferInstance
-- two-closed-rays-and-interval: cardinality-c = true
public theorem cert7520662cb683e817 : Cardinal.mk TopologyByExample.ClosedRealRaySums.Space = Cardinal.continuum :=
    TopologyByExample.ClosedRealRaySums.cardinality_space
-- two-closed-rays-and-interval: compact = false
public theorem cert219c41d6c0ad1642 : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_compact_space
-- two-closed-rays-and-interval: connected = false
public theorem cert288914d69d806c8c : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_preconnected_space
-- two-closed-rays-and-interval: countable-dense-homogeneous = false
public theorem cert92271f98c9e841c4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
-- two-closed-rays-and-interval: cw-complex = true
public theorem certdc0e0e8cebb14975 : TopologyByExample.CWComplexSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.CWComplexes.closedRealRaySums_cw
-- two-closed-rays-and-interval: embeddable-in-real-line = true
public theorem certe7ba86199fc8670f : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
-- two-closed-rays-and-interval: has-isolated-point = false
public theorem cert092fde9af8b2feaa : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
-- two-closed-rays-and-interval: homogeneous = false
public theorem certc6cd2193015fd84a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
-- two-closed-rays-and-interval: linearly-orderable = true
public theorem cert5d66abe0e302f876 : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
-- two-closed-rays-and-interval: locally-arc-connected = true
public theorem cert456efb2e64a4e796 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.locallyArcConnected_space
-- two-closed-rays-and-interval: metrizable = true
public theorem cert14854b5549a41b76 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.metrizable_space
-- two-closed-rays-and-interval: rigid = false
public theorem cert42c15eb815e675cc : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
-- two-closed-rays-and-interval: sigma-locally-compact = true
public theorem certb2fac4f2a16743ce : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
-- two-closed-rays-and-interval: totally-path-disconnected = false
public theorem certf612ac9d3bf09ce0 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
-- Result two-closed-rays-and-interval/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorClosureInteriorHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorClosureInteriorHomeomorph
-- Condition nonempty of two-closed-rays-and-interval
public theorem certb6bc9e8e9c2ef324 : Nonempty TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.nonempty_space
-- ultrafilter-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCantorChain := inferInstance
-- ultrafilter-cantor-chain: baire = false
public theorem cert46cefe4c67d0c3fd : ¬(BaireSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_baireSpace
-- ultrafilter-cantor-chain: biconnected = true
public theorem certcc20eccad6aaf932 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.biconnectedSpace
-- ultrafilter-cantor-chain: cardinality-c = true
public theorem certb08fe88b39e12d92 : Cardinal.mk TopologyByExample.UltrafilterCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.ultrafilterCantor_card
-- ultrafilter-cantor-chain: coherent = false
public theorem certad8523cd6e6155e7 : ¬(TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_coherentSpace
-- ultrafilter-cantor-chain: compact = false
public theorem certa3e2a3c0b5a74844 : ¬(CompactSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_compactSpace
-- ultrafilter-cantor-chain: countable-dense-homogeneous = false
public theorem certc249e76f0abeecd0 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_countableDenseHomogeneousSpace
-- ultrafilter-cantor-chain: countable-tightness = true
public theorem cert92c9016822ac3041 : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.countablyTightSpace
-- ultrafilter-cantor-chain: first-countable = false
public theorem certebd44accf4750d37 : ¬(FirstCountableTopology TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_firstCountableTopology
-- ultrafilter-cantor-chain: has-countable-dispersion-set = true
public theorem cert40856a76ca78ba59 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.hasCountableDispersionSet
-- ultrafilter-cantor-chain: has-dispersion-point = false
public theorem cert2ec345940e3fabbe : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_hasDispersionPoint
-- ultrafilter-cantor-chain: homogeneous = false
public theorem cert400b86fa95e46a92 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_homogeneousSpace
-- ultrafilter-cantor-chain: locally-compact = false
public theorem cert39cdaa024ccf7cc1 : ¬(LocallyCompactSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_locallyCompactSpace
-- ultrafilter-cantor-chain: locally-relatively-compact = true
public theorem cert6e88d20f597bc6cf : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.locallyRelativelyCompactSpace
-- ultrafilter-cantor-chain: paracompact = true
public theorem cert4006b38f99d6b11c : ParacompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.paracompactSpace
-- ultrafilter-cantor-chain: second-category = true
public theorem cert2c8ce304c7db2f0e : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.secondCategory
-- ultrafilter-cantor-chain: semiregular = false
public theorem certa54d4844c824701c : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_semiregularSpace
-- ultrafilter-cantor-chain: separable = true
public theorem cert61913aac805f78d8 : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.separableSpace
-- ultrafilter-cantor-chain: sequential = false
public theorem cert2781ff7f8d6a12a8 : ¬(SequentialSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_sequentialSpace
-- ultrafilter-cantor-chain: sigma-compact = true
public theorem cert18e0ca8da1ba912e : SigmaCompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.sigmaCompactSpace
-- ultrafilter-cantor-chain: strongly-connected = true
public theorem cert260a3e1b160d9dca : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.stronglyConnectedSpace
-- ultrafilter-cantor-chain: unique-sequential-limits = false
public theorem certb0dcf790f8f9266d : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.MultipleLimits.ultra
-- Condition nonempty of ultrafilter-cantor-chain
public theorem certdc18e55f38f894f4 : Nonempty TopologyByExample.UltrafilterCantorChain :=
    inferInstance
-- Condition nontrivial of ultrafilter-cantor-chain
public theorem cert37cbf2557d9abea9 : Nontrivial TopologyByExample.UltrafilterCantorChain :=
    inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin := inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: biconnected = true
public theorem cert8f1e49e61d7c5d15 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem certf6ce43b08cd9703a : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem cert62d7a59dd2789ea9 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert9e2cd46121f64471 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert7c625408cd75c07c : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_continuum
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: cardinality-less-than-c = false
public theorem certeccb716c57e3522a : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countable-chain-condition = false
public theorem certf65bd1b445aedbff : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_ccc
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countable-tightness = false
public theorem cert1ba4d191e24b7c7e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countably-metacompact = false
public theorem certa4bd92e7a23ae765 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: has-countable-dispersion-set = true
public theorem certe5e3e1c0e5053d54 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: has-dispersion-point = false
public theorem certbf0896ce1f6c1e62 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: homeomorphism-fixed-point-property = true
public theorem cert3bbccdc6292aaec1 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: lindelof = false
public theorem cert21b1c620e00c8904 : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_lindelofSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: regular = false
public theorem certb756fb63993e8fde : ¬(RegularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_regularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: second-category = false
public theorem cert7456aa5d039b8129 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: semiregular = true
public theorem certb7b0b90e2082d4b0 : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_semiregularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: sequentially-discrete = false
public theorem cert42719d8b9aa9c435 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: strongly-connected = true
public theorem certc705f84faffef0a5 : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: subsingleton = false
public theorem certb3c63852e5022e19 : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: urysohn = true
public theorem cert10062dd74e1790ab : T25Space TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.t25Space
-- Condition nonempty of ultrafilter-corkscrew-tree-irregular-lattice-rudin
public theorem cert1053e6437e15221b : Nonempty TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-irregular-lattice-rudin
public theorem cert3217c46ed6b1b702 : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin := inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: biconnected = true
public theorem cert6e23a4c21f038aa4 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert65fd6292d1154b30 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem certee834d483a389d92 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert6509a788b8121da9 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem certa9794731c183896c : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_continuum
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: cardinality-less-than-c = false
public theorem cert08d12a0e108a744f : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countable-chain-condition = false
public theorem certa85db8ee34c530d3 : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_ccc
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countable-tightness = false
public theorem certc7d2b61cf98163d7 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countably-metacompact = false
public theorem cert6a6bd31f158a093f : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: has-countable-dispersion-set = true
public theorem cert21448911da4a0de4 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: has-dispersion-point = false
public theorem cert3e4207266acc11c0 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: homeomorphism-fixed-point-property = true
public theorem certabab43c9949afeb3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: lindelof = false
public theorem certe5c0d72505ea66d8 : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_lindelofSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: second-category = false
public theorem certf296fb06f4319c9b : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: semiregular = true
public theorem cert0bff52180aa03b81 : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_semiregularSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: sequentially-discrete = false
public theorem cert82e42aa83e361730 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: strongly-connected = true
public theorem certe23df76761d2454d : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: subsingleton = false
public theorem certa261c6dc2ddcc62f : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: t2 = true
public theorem cert129a3ebecc7a240c : T2Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.t2Space
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: urysohn = false
public theorem certc23b63baa215c515 : ¬(T25Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_t25Space
-- Condition nonempty of ultrafilter-corkscrew-tree-non-urysohn-rudin
public theorem cert7364686091154cea : Nonempty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-non-urysohn-rudin
public theorem certebab8d047ab7f213 : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    inferInstance
-- uncountable-petal-bouquet
noncomputable example : TopologicalSpace TopologyByExample.UncountablePetalBouquet := inferInstance
-- uncountable-petal-bouquet: arc-connected = true
public theorem certe669de92f23ccbb2 : TopologyByExample.ArcConnectedSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.arcConnectedSpace
-- uncountable-petal-bouquet: cardinality-at-most-c = true
public theorem cert5593eba0910a0b63 : Cardinal.mk TopologyByExample.UncountablePetalBouquet ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_cardinalityAtMostContinuum
-- uncountable-petal-bouquet: compact = true
public theorem cert31dd9a6a0592f170 : CompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.compactSpace
-- uncountable-petal-bouquet: completely-normal = true
public theorem certbffe775fa8f29784 : CompletelyNormalSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.completelyNormalSpace
-- uncountable-petal-bouquet: countable-chain-condition = false
public theorem cert997ff22073568150 : ¬(∀ S : Set (Set TopologyByExample.UncountablePetalBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_not_ccc
-- uncountable-petal-bouquet: eberlein-compact = true
public theorem certb45725c92a6b980c : TopologyByExample.EberleinCompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_eberleinCompact
-- uncountable-petal-bouquet: first-countable = false
public theorem cert7b24b006acc85b84 : ¬(FirstCountableTopology TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_not_firstCountable
-- uncountable-petal-bouquet: has-countable-dispersion-set = false
public theorem certe50bc091ebe5c72a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.uncountablePetalBouquet_not_hasCountableDispersionSet
-- uncountable-petal-bouquet: hereditarily-paracompact = true
public theorem cert02d0f8e08bfce7bf : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_hereditarilyParacompact
-- uncountable-petal-bouquet: locally-arc-connected = true
public theorem cert4b0efaf9bdc599ef : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.locallyArcConnectedSpace
-- uncountable-petal-bouquet: perfectly-normal = false
public theorem cert0cb73dda330816fd : ¬(PerfectlyNormalSpace TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.UncountablePetalBouquet.not_perfectlyNormalSpace
-- uncountable-petal-bouquet: t2 = true
public theorem cert3e48e54d82b9f0de : T2Space TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.t2Space
-- Condition nonempty of uncountable-petal-bouquet
public theorem certf1f93fae35d3b583 : Nonempty TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.nonempty
-- Condition nontrivial of uncountable-petal-bouquet
public theorem cert420efc644e7e6c82 : Nontrivial TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.nontrivial
-- weak-hilbert-space
noncomputable example : TopologicalSpace TopologyByExample.WeakHilbert.Space := inferInstance
-- weak-hilbert-space: admits-topological-group-structure = true
public theorem cert94259f18ba646e42 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- weak-hilbert-space: alpha-4 = false
public theorem cert934141a0d8dc10ab : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.Alpha.weakHilbert
-- weak-hilbert-space: arc-connected = true
public theorem certe71052f9d727db64 : TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.arcConnectedSpace
-- weak-hilbert-space: cardinality-c = true
public theorem certf43f74c1dd4981db : Cardinal.mk TopologyByExample.WeakHilbert.Space = Cardinal.continuum :=
    TopologyByExample.WeakHilbert.cardinalityContinuum
-- weak-hilbert-space: countable-k-network = true
public theorem cert141e09728d8c1a04 : TopologyByExample.CountableKNetwork TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.countableKNetwork
-- weak-hilbert-space: countable-tightness = true
public theorem certeaaff5bbbfbc6626 : TopologyByExample.CountablyTightSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.TailCleanupMainClosures.weakHilbert_countablyTightSpace
-- weak-hilbert-space: has-countable-dispersion-set = false
public theorem certb84569bf3a57be53 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.TailCleanupMainClosures.weakHilbert_not_hasCountableDispersionSet
-- weak-hilbert-space: has-cut-point = false
public theorem cert5af26794949f3659 : ¬(TopologyByExample.HasCutPoint TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.CutMore.hilbert
-- weak-hilbert-space: hemicompact = true
public theorem cert7ec0054b130e4cc5 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.CompactTests.weakHilbert
-- weak-hilbert-space: hereditarily-lindelof = true
public theorem certb68e8c6b8229daa4 : HereditarilyLindelofSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.hereditarilyLindelofSpace
-- weak-hilbert-space: linearly-orderable = false
public theorem certd2c77072df918fd3 : ¬(∃ o : LinearOrder TopologyByExample.WeakHilbert.Space, @OrderTopology TopologyByExample.WeakHilbert.Space _ o.toPreorder) :=
    TopologyByExample.WeakHilbert.not_linearlyOrderable
-- weak-hilbert-space: locally-arc-connected = true
public theorem certcf8a1817c0083138 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.locallyArcConnectedSpace
-- weak-hilbert-space: monotonically-normal = false
public theorem certd0a9fb15423a51a6 : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.WeakHilbert.not_monotoneNormal
-- weak-hilbert-space: real-tvs-topology = true
public theorem cert9585a5382f9f5ca1 : TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.vectorTopology
-- weak-hilbert-space: regular = true
public theorem certea1e46be2732ca03 : RegularSpace TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- weak-hilbert-space: second-category = false
public theorem cert15f1910de54c8083 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.WeakHilbert.Space)) :=
    fun h ↦ h TopologyByExample.WeakHilbert.isMeagre_univ
-- weak-hilbert-space: separable = true
public theorem certb2a20e4721aef550 : TopologicalSpace.SeparableSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.separableSpace
-- weak-hilbert-space: sequential = false
public theorem certc118dfaaffe67b5a : ¬(SequentialSpace TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.WeakHilbert.not_sequentialSpace
-- weak-hilbert-space: sigma-compact = true
public theorem certf6ca0e2fbb6d3239 : SigmaCompactSpace TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- weak-hilbert-space: submetrizable = true
public theorem certef7df5136eda8c8e : TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.submetrizableSpace
-- Result weak-hilbert-space/riesz-correspondence: The Riesz homeomorphism
noncomputable example := @TopologyByExample.WeakHilbert.riesz
assert_standard_axioms TopologyByExample.WeakHilbert.riesz
-- Result weak-hilbert-space/compact-balls: Weak compactness of norm balls
noncomputable example := @TopologyByExample.WeakHilbert.isCompact_ball
assert_standard_axioms TopologyByExample.WeakHilbert.isCompact_ball
-- Result weak-hilbert-space/compact-sets-bounded: Weakly compact sets are norm bounded
noncomputable example := @TopologyByExample.WeakHilbert.norm_bounded_of_isCompact
assert_standard_axioms TopologyByExample.WeakHilbert.norm_bounded_of_isCompact
-- Result weak-hilbert-space/coordinate-topology: Coordinatewise convergence
noncomputable example := @TopologyByExample.WeakHilbert.weak_lt_coordinateTopology
assert_standard_axioms TopologyByExample.WeakHilbert.weak_lt_coordinateTopology
-- Condition nonempty of weak-hilbert-space
public theorem cert5939e4c085fdd38a : Nonempty TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- Condition nontrivial of weak-hilbert-space
public theorem certdede3fcf01ccc69b : Nontrivial TopologyByExample.WeakHilbert.Space :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces10
