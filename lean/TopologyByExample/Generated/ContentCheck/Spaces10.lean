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
public import TopologyByExample.Cardinals.FiniteProfileSigns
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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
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
public import TopologyByExample.Spaces.CofiniteEarring
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.FiniteNonabelian
public import TopologyByExample.Spaces.FiniteSupportScott
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.Gustin
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.HyperKannan
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.KannanRamp
public import TopologyByExample.Spaces.LayeredMoore
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MinimalHausdorffIdentification
public import TopologyByExample.Spaces.MixedLimits
public import TopologyByExample.Spaces.MooreWords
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
public import TopologyByExample.Spaces.OpenSpectrum
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RefinedErdosInfinity
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidBouquetPlane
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
public import TopologyByExample.Spaces.UltraHeights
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
public import TopologyByExample.Theorems.Consolidated.AffineRotations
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
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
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
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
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
public import TopologyByExample.Theorems.PairVectors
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
public import TopologyByExample.Theorems.RadialTests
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SignSphereHomotopy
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
-- antipodal-sign-triples
noncomputable example : TopologicalSpace TopologyByExample.SignTriples.Space := inferInstance
-- antipodal-sign-triples: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.abelianFundamentalGroup
-- antipodal-sign-triples: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SignTriples.Space) :=
    TopologyByExample.SignTriples.quotient_not_aspherical
-- antipodal-sign-triples: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SignTriples.Space) :=
    TopologyByExample.SignTriples.not_dimAtMostOne
-- antipodal-sign-triples: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.finiteFundamentalGroup
-- antipodal-sign-triples: finite = true
example : Finite TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.finite
-- antipodal-sign-triples: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.path_connected
-- antipodal-sign-triples: t0 = true
example : T0Space TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.t0
-- antipodal-sign-triples: t1 = false
example : ¬(T1Space TopologyByExample.SignTriples.Space) :=
    TopologyByExample.SignTriples.not_t1
-- antipodal-sign-triples: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SignTriples.Space) :=
    TopologyByExample.SignTriples.not_torsionFreeFundamentalGroup
-- antipodal-sign-triples: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SignTriples.Space) :=
    TopologyByExample.SignTriples.not_torsionFreeHomology
-- antipodal-sign-triples: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.SignTriples.Space :=
    by rw [TopologyByExample.Cardinals.Unfloored.SignRanks.antipodal_size]; norm_num
-- Result antipodal-sign-triples/fibres: Fibres of the sign projection
noncomputable example := @TopologyByExample.SignTriples.project_eq_iff
assert_standard_axioms TopologyByExample.SignTriples.project_eq_iff
-- Result antipodal-sign-triples/double-covering: The sign projection is a double covering
noncomputable example := @TopologyByExample.SignTriples.quotient_covering
assert_standard_axioms TopologyByExample.SignTriples.quotient_covering
-- Result antipodal-sign-triples/fundamental-group: The fundamental group is cyclic of order two
noncomputable example := @TopologyByExample.SignTriples.fundamentalGroup
assert_standard_axioms TopologyByExample.SignTriples.fundamentalGroup
-- Condition nonempty of antipodal-sign-triples
example : Nonempty TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.nonempty
-- Condition nontrivial of antipodal-sign-triples
example : Nontrivial TopologyByExample.SignTriples.Space :=
    TopologyByExample.SignTriples.nontrivial
-- beta-half-line-identified-pair
noncomputable example : TopologicalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := inferInstance
-- beta-half-line-identified-pair: compact = true
example : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
-- beta-half-line-identified-pair: connected = true
example : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
-- beta-half-line-identified-pair: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
-- beta-half-line-identified-pair: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
-- beta-half-line-identified-pair: f-space = false
example : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
-- beta-half-line-identified-pair: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_hasCountableDispersionSet
-- beta-half-line-identified-pair: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
-- beta-half-line-identified-pair: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineIdentifiedPairClosures.not_locallyConnectedSpace
-- beta-half-line-identified-pair: t2 = true
example : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
-- beta-half-line-identified-pair: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
-- Condition nonempty of beta-half-line-identified-pair
example : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
-- Condition nontrivial of beta-half-line-identified-pair
example : Nontrivial TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
    TopologyByExample.BetaHalfLineIdentifiedPair.nontrivial
-- bridge-tree-deleted-plank
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedPlank := inferInstance
-- bridge-tree-deleted-plank: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_baireSpace
-- bridge-tree-deleted-plank: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.biconnectedSpace
-- bridge-tree-deleted-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedPlank = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedPlank.treeCard
-- bridge-tree-deleted-plank: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedPlank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-plank: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.completelyRegularSpace
-- bridge-tree-deleted-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_tightness
-- bridge-tree-deleted-plank: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.countablyMetacompactSpace
-- bridge-tree-deleted-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_countablyParacompactSpace
-- bridge-tree-deleted-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_firstCountableTopology
-- bridge-tree-deleted-plank: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-deleted-plank: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_hasDispersionPoint
-- bridge-tree-deleted-plank: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-plank: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-deleted-plank: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_homogeneousSpace
-- bridge-tree-deleted-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_metacompactSpace
-- bridge-tree-deleted-plank: normal = false
example : ¬(NormalSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_normalSpace
-- bridge-tree-deleted-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_pseudocompactSpace
-- bridge-tree-deleted-plank: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-plank: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedPlank)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-plank: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_separableSpace
-- bridge-tree-deleted-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedPlank) :=
    TopologyByExample.BridgeProfiles.DeletedPlank.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-plank: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.DeletedPlank :=
    TopologyByExample.BridgeProfiles.DeletedPlank.t2Space
-- Condition nonempty of bridge-tree-deleted-plank
example : Nonempty TopologyByExample.BridgeProfiles.DeletedPlank :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-plank
example : Nontrivial TopologyByExample.BridgeProfiles.DeletedPlank :=
    inferInstance
-- bridge-tree-point
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Point := inferInstance
-- bridge-tree-point: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_baireSpace
-- bridge-tree-point: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.biconnectedSpace
-- bridge-tree-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.Point = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Point.treeCard
-- bridge-tree-point: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.Point, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-point: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Point), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-point: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.tight_of_first
-- bridge-tree-point: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_firstCountableTopology
-- bridge-tree-point: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-point: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_hasDispersionPoint
-- bridge-tree-point: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-point: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-point: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_homogeneousSpace
-- bridge-tree-point: lindelof = false
example : ¬(LindelofSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_lindelofSpace
-- bridge-tree-point: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_metrizableSpace
-- bridge-tree-point: paracompact = true
example : ParacompactSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.paracompactSpace
-- bridge-tree-point: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.perfectlyNormalSpace
-- bridge-tree-point: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Point)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-point: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_separableSpace
-- bridge-tree-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-point: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Point) :=
    TopologyByExample.BridgeProfiles.Point.not_sequentiallyDiscreteSpace
-- bridge-tree-point: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.Point :=
    TopologyByExample.BridgeProfiles.Point.t2Space
-- Condition nonempty of bridge-tree-point
example : Nonempty TopologyByExample.BridgeProfiles.Point :=
    inferInstance
-- Condition nontrivial of bridge-tree-point
example : Nontrivial TopologyByExample.BridgeProfiles.Point :=
    inferInstance
-- circle-cross-sphere
noncomputable example : TopologicalSpace (Circle × TopologyByExample.EuclSphere 2) := inferInstance
-- circle-cross-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.CircleSphereStick.eulerProduct
-- circle-cross-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.CircleSphereStick.torsionFreeProduct
-- circle-cross-three-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTube3 := inferInstance
-- circle-cross-three-sphere-oscillating-wedge: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.asph
-- circle-cross-three-sphere-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.compact
-- circle-cross-three-sphere-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.connected
-- circle-cross-three-sphere-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.cw
-- circle-cross-three-sphere-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.euler
-- circle-cross-three-sphere-oscillating-wedge: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.finite
-- circle-cross-three-sphere-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.orbits
-- circle-cross-three-sphere-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3) :=
    TopologyByExample.Wild.WTube3.fpp
-- circle-cross-three-sphere-oscillating-wedge: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hspace
-- circle-cross-three-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hfpp
-- circle-cross-three-sphere-oscillating-wedge: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.torsion
-- circle-cross-three-sphere-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3 :=
    TopologyByExample.Wild.WTube3.hom
-- Condition nonempty of circle-cross-three-sphere-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTube3 :=
    inferInstance
-- circle-rp3-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) := inferInstance
-- circle-rp3-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectiveThreeSpaceCircle
-- closed-annulus
noncomputable example : TopologicalSpace (Circle × unitInterval) := inferInstance
-- closed-annulus: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) :=
    TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
-- closed-annulus: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) :=
    TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
-- closed-annulus: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) :=
    TopologyByExample.circle_prod_unitInterval_not_homogeneous
-- closed-interval-two-points
noncomputable example : TopologicalSpace TopologyByExample.IntervalTwoPoints.Space := inferInstance
-- closed-interval-two-points: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
    TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
-- Result closed-interval-two-points/no-ambient-homeomorphism: Homeomorphic subspaces need not be ambiently homeomorphic
noncomputable example := @TopologyByExample.BookEmbeddings.no_ambient_homeomorph
assert_standard_axioms TopologyByExample.BookEmbeddings.no_ambient_homeomorph
-- Result closed-interval-two-points/two-arrangements: Two real arrangements of an interval and two isolated points
noncomputable example := @TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
assert_standard_axioms TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
-- cofinite-earring
noncomputable example : TopologicalSpace TopologyByExample.CofiniteEarring.Space := inferInstance
-- cofinite-earring: countably-infinite = true
example : Cardinal.mk TopologyByExample.CofiniteEarring.Space = Cardinal.aleph0 :=
    TopologyByExample.CofiniteEarring.countablyInfinite
-- cofinite-earring: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteEarring.Space :=
    TopologyByExample.CofiniteEarring.hyperconnected
-- cofinite-earring: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteEarring.Space :=
    TopologyByExample.CofiniteEarring.noetherian
-- cofinite-earring: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteEarring.Space :=
    TopologyByExample.CofiniteEarring.pathConnected
-- cofinite-earring: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.CofiniteEarring.Space)) :=
    TopologyByExample.CofiniteEarring.not_semiSimple
-- Result cofinite-earring/maps: Continuous maps from locally path connected spaces
noncomputable example := @TopologyByExample.CofiniteEarring.lift
assert_standard_axioms TopologyByExample.CofiniteEarring.lift
-- Condition nonempty of cofinite-earring
example : Nonempty TopologyByExample.CofiniteEarring.Space :=
    inferInstance
-- Condition nontrivial of cofinite-earring
example : Nontrivial TopologyByExample.CofiniteEarring.Space :=
    inferInstance
-- cofinite-nat-chain
noncomputable example : TopologicalSpace TopologyByExample.CofiniteNatChain := inferInstance
-- cofinite-nat-chain: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_coherentSpace
-- cofinite-nat-chain: compact = false
example : ¬(CompactSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.CofiniteNatChain.not_compactSpace
-- cofinite-nat-chain: countable = true
example : Countable TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.countable
-- cofinite-nat-chain: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyCompactSpace
-- cofinite-nat-chain: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.locallyConnectedSpace
-- cofinite-nat-chain: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
-- cofinite-nat-chain: paracompact = true
example : ParacompactSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.paracompactSpace
-- cofinite-nat-chain: second-countable = true
example : SecondCountableTopology TopologyByExample.CofiniteNatChain :=
    TopologyByExample.MainClosures.cofiniteNatChain_secondCountableTopology
-- cofinite-nat-chain: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.MainClosures.cofiniteChain_not_semiregularSpace
-- cofinite-nat-chain: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.stronglyConnectedSpace
-- cofinite-nat-chain: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteNatChain :=
    TopologyByExample.CofiniteNatChain.totallyPathDisconnectedSpace
-- cofinite-nat-chain: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteNatChain) :=
    TopologyByExample.MultipleLimits.chain ℕ
-- Condition nonempty of cofinite-nat-chain
example : Nonempty TopologyByExample.CofiniteNatChain :=
    inferInstance
-- Condition nontrivial of cofinite-nat-chain
example : Nontrivial TopologyByExample.CofiniteNatChain :=
    inferInstance
-- cofinite-point-duplicate-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) := inferInstance
-- cofinite-point-duplicate-countable-branch-space: second-countable = false
example : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_weight))
-- cofinite-point-duplicate-countable-branch-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_piWeight)
-- Condition nonempty of cofinite-point-duplicate-countable-branch-space
example : Nonempty (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    inferInstance
-- Condition nontrivial of cofinite-point-duplicate-countable-branch-space
example : Nontrivial (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    TopologyByExample.CountableCoreExample.duplicate_extension_nontrivial
-- cofinite-point-open-extension-cofinite-naturals
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := inferInstance
-- cofinite-point-open-extension-cofinite-naturals: open-path-components = false
example : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents ((TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
    TopologyByExample.EulerComponents.not_open_paths
-- Condition nonempty of cofinite-point-open-extension-cofinite-naturals
example : Nonempty (TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
    inferInstance
-- Condition nontrivial of cofinite-point-open-extension-cofinite-naturals
example : Nontrivial (TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
    inferInstance
-- cofinite-refinement-gap-grid
noncomputable example : TopologicalSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := inferInstance
-- cofinite-refinement-gap-grid: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.refined_abelian
-- cofinite-refinement-gap-grid: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) :=
    TopologyByExample.Spaces.GapGrid.refined_not_cog
-- cofinite-refinement-gap-grid: hyperconnected = true
example : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.refined_hyperconnected
-- Condition nonempty of cofinite-refinement-gap-grid
example : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) :=
    ⟨⟨⟨0, 0⟩⟩⟩
-- compact-uncountable-star
noncomputable example : TopologicalSpace TopologyByExample.CompactUncountableStar := inferInstance
-- compact-uncountable-star: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.injectivelyPathConnectedSpace
-- compact-uncountable-star: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
-- compact-uncountable-star: compact = true
example : CompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.compactSpace
-- compact-uncountable-star: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.completelyNormalSpace
-- compact-uncountable-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
-- compact-uncountable-star: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_eberleinCompact
-- compact-uncountable-star: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
-- compact-uncountable-star: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactUncountableStar_not_hasCountableDispersionSet
-- compact-uncountable-star: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
-- compact-uncountable-star: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.locallyInjectivelyPathConnectedSpace
-- compact-uncountable-star: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) :=
    TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
-- compact-uncountable-star: t2 = true
example : T2Space TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.t2Space
-- Condition nonempty of compact-uncountable-star
example : Nonempty TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.nonempty
-- Condition nontrivial of compact-uncountable-star
example : Nontrivial TopologyByExample.CompactUncountableStar :=
    TopologyByExample.CompactUncountableStar.nontrivial
-- cone-mrowka-qset
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- cone-mrowka-qset: arc-connected = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.injectivelyPathConnectedSpace
-- cone-mrowka-qset: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ConeMrowkaQSet.cardinalityAtMostContinuum
-- cone-mrowka-qset: compact = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.compactSpace
-- cone-mrowka-qset: completely-normal = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.completelyNormalSpace
-- cone-mrowka-qset: connected = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : PreconnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.preconnectedSpace
-- cone-mrowka-qset: first-countable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(FirstCountableTopology (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_firstCountableTopology
-- cone-mrowka-qset: frechet-urysohn = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FrechetUrysohnSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.frechetUrysohnSpace
-- cone-mrowka-qset: has-countable-dispersion-set = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.not_hasCountableDispersionSet
-- cone-mrowka-qset: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_hereditarilyParacompactSpace
-- cone-mrowka-qset: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.ConeMrowkaQSet.not_hereditarilySeparableSpace
-- cone-mrowka-qset: locally-connected = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(LocallyConnectedSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeMrowkaQSetClosures.not_locallyConnectedSpace
-- cone-mrowka-qset: separable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.separableSpace
-- cone-mrowka-qset: t2 = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.t2Space
-- cone-mrowka-qset: weight-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.weightAtMostContinuum
-- Condition nonempty of cone-mrowka-qset
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.nonempty
-- Condition nontrivial of cone-mrowka-qset
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.ConeMrowkaQSet.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.ConeMrowkaQSet.nontrivial
-- continuum-cube
noncomputable example : TopologicalSpace TopologyByExample.ContinuumCube := inferInstance
-- continuum-cube: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.ContinuumCube) :=
    TopologyByExample.Alpha.continuumCube
-- continuum-cube: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.injectivelyPathConnectedSpace
-- continuum-cube: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.ContinuumCube = 2 ^ Cardinal.continuum :=
    TopologyByExample.ContinuumCube.cardinality
-- continuum-cube: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.ContinuumCube = Cardinal.continuum) :=
    TopologyByExample.ContinuumCube.not_cardinalityContinuum
-- continuum-cube: compact = true
example : CompactSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.compactSpace
-- continuum-cube: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_completelyNormalSpace
-- continuum-cube: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube :=
    TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
-- continuum-cube: contractible = true
example : ContractibleSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.HomotopyMore.cube
-- continuum-cube: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_countableSpread
-- continuum-cube: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.CompactHausdorff.continuumCube_dyadic
-- continuum-cube: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.fixedPointProperty
-- continuum-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ContinuumCube) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.continuumCube_not_hasCountableDispersionSet
-- continuum-cube: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_hereditarilyRealcompact
-- continuum-cube: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.homogeneous
-- continuum-cube: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.locallyInjectivelyPathConnectedSpace
-- continuum-cube: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.separableSpace
-- continuum-cube: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_seqCompactSpace
-- continuum-cube: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCube.not_stronglyKC
-- continuum-cube: t2 = true
example : T2Space TopologyByExample.ContinuumCube :=
    TopologyByExample.ContinuumCube.t2Space
-- continuum-cube: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ContinuumCube) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_piCharacter))
-- continuum-cube: gdelta-points = false
example : ¬(∀ x : TopologyByExample.ContinuumCube, IsGδ ({x} : Set TopologyByExample.ContinuumCube)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- continuum-cube: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_tightness))
-- Result continuum-cube/cardinality: The continuum cube has cardinality two to the continuum
noncomputable example := @TopologyByExample.ContinuumCube.cardinality
assert_standard_axioms TopologyByExample.ContinuumCube.cardinality
-- Result continuum-cube/sorgenfrey-plane-embeds: The Sorgenfrey plane embeds in the continuum cube
noncomputable example := @TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
assert_standard_axioms TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
-- Condition nonempty of continuum-cube
example : Nonempty TopologyByExample.ContinuumCube :=
    inferInstance
-- Condition nontrivial of continuum-cube
example : Nontrivial TopologyByExample.ContinuumCube :=
    inferInstance
-- corkscrew-dispersion-tree-irregular-lattice-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM := inferInstance
-- corkscrew-dispersion-tree-irregular-lattice-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.S1ClusterCUrysohnNonRegNonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_cardinality_less_than_continuum
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_ccc
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_countablyTightSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-irregular-lattice-rudin: lindelof = false
example : ¬(LindelofSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_lindelofSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: regular = false
example : ¬(RegularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_regularSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM)) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_secondCategory
-- corkscrew-dispersion-tree-irregular-lattice-rudin: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.semiregularSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeIrregularLatticeRudin.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-irregular-lattice-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_subsingleton
-- corkscrew-dispersion-tree-irregular-lattice-rudin: urysohn = true
example : T25Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.t25Space
-- Condition nonempty of corkscrew-dispersion-tree-irregular-lattice-rudin
example : Nonempty TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-irregular-lattice-rudin
example : Nontrivial TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
    TopologyByExample.S1ClusterCUrysohnNonRegNonCM.nontrivial
-- countable-cofinality-ordinals-omega1-omega
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
-- countable-cofinality-ordinals-omega1-omega: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.countableCofinalityOrdinals_cardLeTwoPowC
-- Case 1 of countable-cofinality-ordinals-omega1-omega/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 2 of countable-cofinality-ordinals-omega1-omega/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 1 of countable-cofinality-ordinals-omega1-omega/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- Case 2 of countable-cofinality-ordinals-omega1-omega/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.countableCofinalityOrdinals_cardinality
-- countable-cofinality-ordinals-omega1-omega: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.countableCofinalityOrdinals_not_ccc
-- countable-cofinality-ordinals-omega1-omega: first-countable = true
example : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
-- countable-cofinality-ordinals-omega1-omega: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.not_perfectlyNormalSpace
-- countable-cofinality-ordinals-omega1-omega: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
-- countable-cofinality-ordinals-omega1-omega: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: t2 = true
example : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-cofinality-ordinals-omega1-omega: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
-- countable-cofinality-ordinals-omega1-omega: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    TopologyByExample.countableCofinality_zeroDimensional
-- Condition nonempty of countable-cofinality-ordinals-omega1-omega
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
    inferInstance
-- countable-dimensional-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.CountableErdosStar.Space := inferInstance
-- countable-dimensional-erdos-star: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.isCompletelyMetrizableSpace
-- countable-dimensional-erdos-star: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.countableDimensional
-- countable-dimensional-erdos-star: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CountableErdosStar.Space) :=
    TopologyByExample.CountableErdosStar.not_finiteDimensional
-- countable-dimensional-erdos-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.fixedPointProperty
-- countable-dimensional-erdos-star: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.hasDispersionPoint
-- countable-dimensional-erdos-star: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableErdosStar.Space) :=
    TopologyByExample.CountableErdosStar.not_rigid
-- countable-dimensional-erdos-star: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CountableErdosStar.Space :=
    TopologyByExample.CountableErdosStar.separableSpace
-- Condition nonempty of countable-dimensional-erdos-star
example : Nonempty TopologyByExample.CountableErdosStar.Space :=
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
example : TopologyByExample.AlmostDiscreteSpace (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.almost_limit
-- Result countable-limit-ordinal/alternating-enumeration: A cluster point that is not a limit of the enumeration
noncomputable example := @TopologyByExample.BookIllustrations.alternating_sequence
assert_standard_axioms TopologyByExample.BookIllustrations.alternating_sequence
-- countable-subsets-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CountableSubsetsOmegaOne := inferInstance
-- countable-subsets-omega-one: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableSubsetsOmegaOne :=
    TopologyByExample.CountableSubsetsOmegaOne.instCountablyMetacompactSpace
-- countable-subsets-omega-one: t1 = true
example : T1Space TopologyByExample.CountableSubsetsOmegaOne :=
    inferInstance
-- countable-subsets-omega-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CountableSubsetsOmegaOne :=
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
example : TopologyByExample.AlmostDiscreteSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.almost_succ
-- countable-successor-ordinal: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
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
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_countablyTightSpace
-- countable-wedge-omega-one-plus-one: k-omega-3-space = true
example : TopologyByExample.CompactTests.KOmega true TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.kOmegaThree
-- countable-wedge-omega-one-plus-one: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_pseudocompactSpace
-- countable-wedge-omega-one-plus-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.scatteredSpace
-- countable-wedge-omega-one-plus-one: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_separableSpace
-- countable-wedge-omega-one-plus-one: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_stronglyKCSpace
-- countable-wedge-omega-one-plus-one: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableWedgeOmegaOne) :=
    TopologyByExample.CountableWedgeOmegaOne.not_weaklyLocallyCompactSpace
-- countable-wedge-omega-one-plus-one: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.wellBased
-- countable-wedge-omega-one-plus-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.CountableWedgeOmegaOne.zeroDimensionalSpace
-- countable-wedge-omega-one-plus-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.CountableWedgeOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_countableWedge
-- countable-wedge-omega-one-plus-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CountableWedgeOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_countableWedge.trans Cardinal.aleph_one_le_continuum)
-- countable-wedge-omega-one-plus-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CountableWedgeOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_countableWedge))
-- Condition nonempty of countable-wedge-omega-one-plus-one
example : Nonempty TopologyByExample.CountableWedgeOmegaOne :=
    inferInstance
-- Condition nontrivial of countable-wedge-omega-one-plus-one
example : Nontrivial TopologyByExample.CountableWedgeOmegaOne :=
    inferInstance
-- deleted-ordinal-square
noncomputable example : TopologicalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
-- deleted-ordinal-square: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedOrdinalSquare ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityAtMostTwoToContinuum
-- deleted-ordinal-square: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DeletedOrdinalSquare ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DeletedOrdinalSquare.cardinality
-- Case 1 of deleted-ordinal-square/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.continuum) :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityContinuum_of_ch
-- Case 2 of deleted-ordinal-square/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.continuum)) :=
    TopologyByExample.DeletedOrdinalSquare.not_cardinalityContinuum_of_not_ch
-- Case 1 of deleted-ordinal-square/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedOrdinalSquare < Cardinal.continuum)) :=
    TopologyByExample.DeletedOrdinalSquare.not_cardinalityLessThanContinuum_of_ch
-- Case 2 of deleted-ordinal-square/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedOrdinalSquare < Cardinal.continuum) :=
    TopologyByExample.DeletedOrdinalSquare.cardinalityLessThanContinuum_of_not_ch
-- deleted-ordinal-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
-- deleted-ordinal-square: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.TailCleanupMainClosures.deletedOrdinalSquare_not_countablyTightSpace
-- deleted-ordinal-square: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_finiteRank
-- deleted-ordinal-square: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
-- deleted-ordinal-square: normal = false
example : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) :=
    TopologyByExample.DeletedOrdinalSquare.not_normalSpace
-- deleted-ordinal-square: omega-bounded = true
example : ∀ s : Set TopologyByExample.DeletedOrdinalSquare, s.Countable → IsCompact (closure s) :=
    TopologyByExample.DeletedOrdinalSquare.omegaBounded
-- deleted-ordinal-square: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare :=
    TopologyByExample.DeletedOrdinalSquare.scatteredSpace
-- deleted-ordinal-square: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: t2 = true
example : T2Space TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- deleted-ordinal-square: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DeletedOrdinalSquare = Cardinal.aleph 1 :=
    TopologyByExample.DeletedOrdinalSquare.cardinality
-- deleted-ordinal-square: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedOrdinalSquare :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_deletedOrdinalSquare.trans Cardinal.aleph_one_le_continuum)
-- deleted-ordinal-square: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedOrdinalSquare) :=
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
example : Nonempty TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- Condition nontrivial of deleted-ordinal-square
example : Nontrivial TopologyByExample.DeletedOrdinalSquare :=
    inferInstance
-- dieudonne-plank-aleph-one
noncomputable example : TopologicalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank := inferInstance
-- dieudonne-plank-aleph-one: alpha-1 = true
example : TopologyByExample.Alpha.Space .one TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.Alpha.dieudonne
-- dieudonne-plank-aleph-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.aleph 1 :=
    TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- dieudonne-plank-aleph-one: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- dieudonne-plank-aleph-one: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank) :=
    TopologyByExample.DieudonnePlankCardinality.alephOne_not_completelyNormal
-- dieudonne-plank-aleph-one: pseudoradial = true
example : TopologyByExample.RadialMore.Pseudo TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.RadialMore.dieudonne
-- dieudonne-plank-aleph-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_dieudonneOne.trans Cardinal.aleph_one_le_continuum)
-- dieudonne-plank-aleph-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DieudonnePlankCardinality.AlephOnePlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_dieudonneOne))
-- Result dieudonne-plank-aleph-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
assert_standard_axioms TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- discrete-reals-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := inferInstance
-- dispersion-tail-rudin-dowker
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailRudinDowker := inferInstance
-- Case 1 of dispersion-tail-rudin-dowker/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_power
-- Case 2 of dispersion-tail-rudin-dowker/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.DispersionCardinality.rudin_not_power
-- Case 1 of dispersion-tail-rudin-dowker/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_continuum
-- Case 2 of dispersion-tail-rudin-dowker/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum)) :=
    TopologyByExample.DispersionCardinality.rudin_not_continuum
-- dispersion-tail-rudin-dowker: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker < Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.rudin_not_lt_continuum
-- dispersion-tail-rudin-dowker: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_coherentSpace
-- dispersion-tail-rudin-dowker: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DispersionTailRudinDowker), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_ccc
-- dispersion-tail-rudin-dowker: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_countablyTightSpace
-- dispersion-tail-rudin-dowker: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_countablyMetacompactSpace
-- dispersion-tail-rudin-dowker: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.hasClosedPoint
-- dispersion-tail-rudin-dowker: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.hasDispersionPoint
-- dispersion-tail-rudin-dowker: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.DispersionTailRudinDowker, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_limitPointCompactSpace
-- dispersion-tail-rudin-dowker: lindelof = false
example : ¬(LindelofSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_lindelofSpace
-- dispersion-tail-rudin-dowker: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_pathPreconnectedSpace
-- dispersion-tail-rudin-dowker: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_scatteredSpace
-- dispersion-tail-rudin-dowker: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_secondCategory
-- dispersion-tail-rudin-dowker: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_semiregularSpace
-- dispersion-tail-rudin-dowker: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailRudinDowker :=
    TopologyByExample.DispersionTailRudinDowker.stronglyConnectedSpace
-- dispersion-tail-rudin-dowker: t1 = false
example : ¬(T1Space TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.DispersionTailRudinDowker.not_t1Space
-- dispersion-tail-rudin-dowker: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.DispersionTailRudinDowker) :=
    TopologyByExample.MediumCluster6MainClosures.dispersionTailRudinDowker_not_weaklyLocallyCompactSpace
-- Result dispersion-tail-rudin-dowker/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.rudin_card
assert_standard_axioms TopologyByExample.DispersionCardinality.rudin_card
-- Condition nonempty of dispersion-tail-rudin-dowker
example : Nonempty TopologyByExample.DispersionTailRudinDowker :=
    inferInstance
-- Condition nontrivial of dispersion-tail-rudin-dowker
example : Nontrivial TopologyByExample.DispersionTailRudinDowker :=
    inferInstance
-- double-tight-novak
noncomputable example : TopologicalSpace TopologyByExample.DoubleTightNovak.Space := inferInstance
-- double-tight-novak: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.anticompactSpace
-- double-tight-novak: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DoubleTightNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MainClosures.doubleTightNovak_cardinal_le
-- double-tight-novak: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.DoubleTightNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_cardinal_eq_continuum
-- double-tight-novak: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.DoubleTightNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_cardinal_lt_continuum
-- double-tight-novak: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.countablyTightSpace
-- double-tight-novak: countably-compact = true
example : CountablyCompactSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.countablyCompactSpace
-- double-tight-novak: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_extremallyDisconnected
-- double-tight-novak: finite = false
example : ¬(Finite TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.DoubleTightNovak.not_finite
-- double-tight-novak: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.MainClosures.doubleTightNovak_not_isMeagre_univ
-- double-tight-novak: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_separableSpace
-- double-tight-novak: t1 = true
example : T1Space TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.DoubleTightNovak.t1Space
-- double-tight-novak: t2 = false
example : ¬(T2Space TopologyByExample.DoubleTightNovak.Space) :=
    TopologyByExample.DoubleTightNovak.not_t2Space
-- double-tight-novak: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.MainClosures.doubleTightNovak_totallyDisconnectedSpace
-- double-tight-novak: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.DoubleTightNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.doubleTightNovak_size
-- double-tight-novak: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.doubleTightNovak_spread))
-- double-tight-novak: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree.trans (TopologyByExample.Cardinals.lindelofDegree_le_weight _))))
-- double-tight-novak: lindelof = false
example : ¬(LindelofSpace TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree))
-- double-tight-novak: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.DoubleTightNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.doubleTightNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- double-tight-novak: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.DoubleTightNovak.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleTightNovak_character))
-- efimov-non-tight-ord-ad-prod-conn
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-prod-conn: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.compactSpace
-- efimov-non-tight-ord-ad-prod-conn: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-prod-conn: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_preconnectedSpace
-- efimov-non-tight-ord-ad-prod-conn: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_containsBetaNat
-- efimov-non-tight-ord-ad-prod-conn: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_ccc
-- efimov-non-tight-ord-ad-prod-conn: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_countablyTightSpace
-- efimov-non-tight-ord-ad-prod-conn: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-prod-conn: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.t2Space
-- efimov-non-tight-ord-ad-prod-conn: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_weightAtMostContinuum
-- efimov-non-tight-ord-ad-prod-conn: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.not_zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-ad-prod-conn
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-prod-conn
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdConn.nontrivial
-- efimov-non-tight-ord-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-cone: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightOrdCone.not_cardinalityAtMostContinuum
-- efimov-non-tight-ord-cone: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.compactSpace
-- efimov-non-tight-ord-cone: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_completelyNormalSpace
-- efimov-non-tight-ord-cone: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.preconnectedSpace
-- efimov-non-tight-ord-cone: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_containsBetaNat
-- efimov-non-tight-ord-cone: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdCone.not_ccc
-- efimov-non-tight-ord-cone: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_countablyTightSpace
-- efimov-non-tight-ord-cone: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.efimovNonTightOrdCone_not_hasCountableDispersionSet required_pos_diamond
-- efimov-non-tight-ord-cone: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-cone: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.t2Space
-- efimov-non-tight-ord-cone: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-ord-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.nonempty
-- Condition nontrivial of efimov-non-tight-ord-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdCone.nontrivial
-- empty-space
noncomputable example : TopologicalSpace Empty := inferInstance
-- empty-space: admits-topological-group-structure = false
example : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) :=
    TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
-- empty-space: bihomogeneous = true
example : TopologyByExample.BihomogeneousSpace Empty :=
    TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
-- empty-space: contractible = false
example : ¬(ContractibleSpace Empty) :=
    TopologyByExample.PolishSpaces.empty_not_contractible
-- empty-space: cw-complex = true
example : TopologyByExample.CWComplexSpace Empty :=
    TopologyByExample.empty_cwComplexSpace
-- empty-space: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine Empty :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
-- empty-space: empty-space-property = true
example : IsEmpty Empty :=
    inferInstance
-- empty-space: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty Empty) :=
    TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
-- empty-space: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint Empty) :=
    TopologyByExample.not_hasDispersionPoint_of_isEmpty
-- empty-space: homogeneous = true
example : TopologyByExample.HomogeneousSpace Empty :=
    TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
-- empty-space: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace Empty :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
-- empty-space: punctiform = true
example : TopologyByExample.PunctiformSpace Empty :=
    TopologyByExample.PolishSpaces.punctiform_of_isEmpty
-- empty-space: rigid = true
example : TopologyByExample.RigidSpace Empty :=
    TopologyByExample.PolishSpaces.rigid_of_isEmpty
-- empty-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set Empty)) :=
    TopologyByExample.EmptySpace.not_not_isMeagre_univ
-- empty-space: subsingleton = true
example : Subsingleton Empty :=
    inferInstance
-- fedorchuk-77-zd
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-zd: cardinality-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77Zd.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: compact = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: contains-beta-nat = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: countable-chain-condition = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Fedorchuk77Zd.not_ccc required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: countable-tightness = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: has-nontrivial-convergent-sequence = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Zd.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: t2 = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: weight-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-zd: zero-dimensional = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.zeroDimensionalSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-zd
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-zd
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Zd.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-cone-beta-nat
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-beta-nat: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.compactSpace
-- fedorchuk-cone-beta-nat: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.preconnectedSpace
-- fedorchuk-cone-beta-nat: contains-beta-nat = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.containsBetaNat
-- fedorchuk-cone-beta-nat: countable-chain-condition = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeBetaNat.ccc
-- fedorchuk-cone-beta-nat: f-space = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeBetaNat.not_fSpace
-- fedorchuk-cone-beta-nat: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeBetaNat.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-beta-nat: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.separableSpace
-- fedorchuk-cone-beta-nat: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.t2Space
-- fedorchuk-cone-beta-nat: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-beta-nat
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.nonempty
-- Condition nontrivial of fedorchuk-cone-beta-nat
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeBetaNat.nontrivial
-- fedorchuk-cone-measure-algebra-two-to-c
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-measure-algebra-two-to-c: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.compactSpace
-- fedorchuk-cone-measure-algebra-two-to-c: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.preconnectedSpace
-- fedorchuk-cone-measure-algebra-two-to-c: contains-beta-nat = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.containsBetaNat
-- fedorchuk-cone-measure-algebra-two-to-c: countable-chain-condition = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.ccc
-- fedorchuk-cone-measure-algebra-two-to-c: f-space = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_fSpace
-- fedorchuk-cone-measure-algebra-two-to-c: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-measure-algebra-two-to-c: separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_separableSpace
-- fedorchuk-cone-measure-algebra-two-to-c: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.t2Space
-- fedorchuk-cone-measure-algebra-two-to-c: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-measure-algebra-two-to-c
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nonempty
-- Condition nontrivial of fedorchuk-cone-measure-algebra-two-to-c
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nontrivial
-- figure-eight-cross-sphere
noncomputable example : TopologicalSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) := inferInstance
-- figure-eight-cross-sphere: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.euler
-- figure-eight-cross-sphere: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.nonhomogeneous
-- figure-eight-cross-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.GraphProducts.Sphere.homology
-- figure-eight-cross-sphere: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.GraphProducts.Sphere.firstHomology
-- figure-eight-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := inferInstance
-- figure-eight-cross-sphere-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.nonabelian
-- figure-eight-cross-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.asph
-- figure-eight-cross-sphere-stick: compact = true
example : CompactSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.compact
-- figure-eight-cross-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.connected
-- figure-eight-cross-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.cw
-- figure-eight-cross-sphere-stick: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.euler
-- figure-eight-cross-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.orbits
-- figure-eight-cross-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.noFpp
-- figure-eight-cross-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.hfpp
-- figure-eight-cross-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.nonhomogeneous
-- figure-eight-cross-sphere-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.torsion
-- figure-eight-cross-sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    TopologyByExample.GraphManifoldSticks.Sphere.homology
-- figure-eight-cross-sphere-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.Sphere.first
-- Condition nonempty of figure-eight-cross-sphere-stick
example : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
    inferInstance
-- figure-eight-cross-three-sphere
noncomputable example : TopologicalSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) := inferInstance
-- figure-eight-cross-three-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) :=
    TopologyByExample.GraphProducts.ThreeSphere.euler
-- figure-eight-cross-three-sphere: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.GraphProducts.ThreeSphere.nonhomogeneous
-- figure-eight-cross-three-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) :=
    TopologyByExample.GraphProducts.ThreeSphere.homology
-- figure-eight-cross-three-sphere: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.GraphProducts.ThreeSphere.firstHomology
-- figure-eight-spectrum
noncomputable example : TopologicalSpace TopologyByExample.FigureEightSpectrum.Space := inferInstance
-- Result figure-eight-spectrum/figure-eight: The figure-eight as a retract
noncomputable example := @TopologyByExample.FigureEightSpectrum.figure_eight_retract
assert_standard_axioms TopologyByExample.FigureEightSpectrum.figure_eight_retract
-- Condition nonempty of figure-eight-spectrum
example : Nonempty TopologyByExample.FigureEightSpectrum.Space :=
    inferInstance
-- Condition nontrivial of figure-eight-spectrum
example : Nontrivial TopologyByExample.FigureEightSpectrum.Space :=
    inferInstance
-- finite-support-scott
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportScott.Space := inferInstance
-- finite-support-scott: b-space = true
example : TopologyByExample.BSpace TopologyByExample.FiniteSupportScott.Space :=
    TopologyByExample.FiniteSupportScott.bSpace
-- finite-support-scott: has-focal-point = true
example : TopologyByExample.HasFocalPoint TopologyByExample.FiniteSupportScott.Space :=
    TopologyByExample.FiniteSupportScott.focal
-- finite-support-scott: k2-space = false
example : ¬(CompactlyGeneratedSpace TopologyByExample.FiniteSupportScott.Space) :=
    TopologyByExample.FiniteSupportScott.not_k2
-- finite-support-scott: pseudoradial = false
example : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.FiniteSupportScott.Space) :=
    TopologyByExample.FiniteSupportScott.not_pseudo
-- finite-support-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportScott.Space :=
    TopologyByExample.FiniteSupportScott.scott
-- Result finite-support-scott/order: The specialisation order
noncomputable example := @TopologyByExample.FiniteSupportScott.specialization
assert_standard_axioms TopologyByExample.FiniteSupportScott.specialization
-- Condition nonempty of finite-support-scott
example : Nonempty TopologyByExample.FiniteSupportScott.Space :=
    inferInstance
-- Condition nontrivial of finite-support-scott
example : Nontrivial TopologyByExample.FiniteSupportScott.Space :=
    inferInstance
-- fixed-point-pseudocircle
noncomputable example : TopologicalSpace TopologyByExample.FixedPointPseudocircle.Space := inferInstance
-- fixed-point-pseudocircle: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FixedPointPseudocircle.Space :=
    TopologyByExample.FixedPointPseudocircle.eulerZero
-- fixed-point-pseudocircle: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.FixedPointPseudocircle.Space :=
    TopologyByExample.FixedPointPseudocircle.fixedPoint
-- Result fixed-point-pseudocircle/homology: The central pseudocircle induces homology isomorphisms
noncomputable example := @TopologyByExample.FixedPointPseudocircle.homology
assert_standard_axioms TopologyByExample.FixedPointPseudocircle.homology
-- Condition nonempty of fixed-point-pseudocircle
example : Nonempty TopologyByExample.FixedPointPseudocircle.Space :=
    inferInstance
-- Condition nontrivial of fixed-point-pseudocircle
example : Nontrivial TopologyByExample.FixedPointPseudocircle.Space :=
    inferInstance
-- gustin-sequence-space
noncomputable example : TopologicalSpace TopologyByExample.Gustin := inferInstance
-- gustin-sequence-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_biconnected
-- gustin-sequence-space: connected = true
example : PreconnectedSpace TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: countable = true
example : Countable TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: first-countable = true
example : FirstCountableTopology TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.Gustin) :=
    TopologyByExample.CutMore.gustin
-- gustin-sequence-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_hasIsolatedPoint
-- gustin-sequence-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_locallyConnected
-- gustin-sequence-space: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Gustin :=
    TopologyByExample.LocalMore.gustin
-- gustin-sequence-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_semiregular
-- gustin-sequence-space: t2 = true
example : T2Space TopologyByExample.Gustin :=
    inferInstance
-- gustin-sequence-space: urysohn = false
example : ¬(T25Space TopologyByExample.Gustin) :=
    TopologyByExample.Gustin.not_t25
-- Result gustin-sequence-space/closures-meet: The closures of nonempty open sets meet
noncomputable example := @TopologyByExample.Gustin.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.Gustin.closure_inter_closure_nonempty
-- Condition nonempty of gustin-sequence-space
example : Nonempty TopologyByExample.Gustin :=
    inferInstance
-- Condition nontrivial of gustin-sequence-space
example : Nontrivial TopologyByExample.Gustin :=
    inferInstance
-- helly-space
noncomputable example : TopologicalSpace TopologyByExample.Helly.Space := inferInstance
-- helly-space: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space :=
    TopologyByExample.Helly.injectivelyPathConnectedSpace
-- helly-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum :=
    TopologyByExample.Helly.cardinalityContinuum
-- helly-space: compact = true
example : CompactSpace TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) :=
    TopologyByExample.Helly.not_completelyNormalSpace
-- helly-space: contractible = true
example : ContractibleSpace TopologyByExample.Helly.Space :=
    TopologyByExample.HomotopyMore.helly
-- helly-space: first-countable = true
example : FirstCountableTopology TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Helly.Space) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.helly_not_hasCountableDispersionSet
-- helly-space: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) :=
    TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
-- helly-space: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Helly.Space :=
    TopologyByExample.Helly.locallyInjectivelyPathConnectedSpace
-- helly-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space :=
    inferInstance
-- helly-space: t2 = true
example : T2Space TopologyByExample.Helly.Space :=
    inferInstance
-- Result helly-space/discrete-jumps: A discrete subspace of single-jump functions
noncomputable example := @TopologyByExample.Helly.discrete_jumps
assert_standard_axioms TopologyByExample.Helly.discrete_jumps
-- Condition nonempty of helly-space
example : Nonempty TopologyByExample.Helly.Space :=
    inferInstance
-- Condition nontrivial of helly-space
example : Nontrivial TopologyByExample.Helly.Space :=
    inferInstance
-- hewitt-telophase
noncomputable example : TopologicalSpace TopologyByExample.HewittTelophase := inferInstance
-- hewitt-telophase: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_injectivelyPathConnectedSpace
-- hewitt-telophase: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittTelophase = Cardinal.continuum :=
    TopologyByExample.HewittTelophase.cardinality_continuum
-- hewitt-telophase: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_coherentSpace
-- hewitt-telophase: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittTelophase), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittTelophase.not_ccc
-- hewitt-telophase: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.countablyMetacompactSpace
-- hewitt-telophase: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_countablyParacompactSpace
-- hewitt-telophase: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_frechetUrysohnSpace
-- hewitt-telophase: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_hasCountableDispersionSet
-- hewitt-telophase: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.locallyInjectivelyPathConnectedSpace
-- hewitt-telophase: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_metacompactSpace
-- hewitt-telophase: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
-- hewitt-telophase: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittTelophase)) :=
    fun h => h TopologyByExample.HewittTelophase.isMeagre_univ
-- hewitt-telophase: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_semiregularSpace
-- hewitt-telophase: sequential = true
example : SequentialSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.sequentialSpace
-- hewitt-telophase: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.stronglyConnectedSpace
-- hewitt-telophase: t1 = true
example : T1Space TopologyByExample.HewittTelophase :=
    TopologyByExample.HewittTelophase.t1Space
-- hewitt-telophase: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.EmbeddedDoubleLimits.telophase
-- hewitt-telophase: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittTelophase) :=
    TopologyByExample.HewittTelophase.not_weaklyLocallyCompactSpace
-- Condition nonempty of hewitt-telophase
example : Nonempty TopologyByExample.HewittTelophase :=
    inferInstance
-- Condition nontrivial of hewitt-telophase
example : Nontrivial TopologyByExample.HewittTelophase :=
    inferInstance
-- hyper-kannan
noncomputable example : TopologicalSpace TopologyByExample.HyperKannan.Space := inferInstance
-- hyper-kannan: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.HyperKannan.Space :=
    TopologyByExample.HyperKannan.countableMaps
-- hyper-kannan: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.HyperKannan.Space :=
    TopologyByExample.HyperKannan.hyperconnected
-- hyper-kannan: t1 = true
example : T1Space TopologyByExample.HyperKannan.Space :=
    inferInstance
-- Result hyper-kannan/self-maps: Self-maps after coarsening the topology
noncomputable example := @TopologyByExample.HyperKannan.rigid
assert_standard_axioms TopologyByExample.HyperKannan.rigid
-- Condition nonempty of hyper-kannan
example : Nonempty TopologyByExample.HyperKannan.Space :=
    inferInstance
-- Condition nontrivial of hyper-kannan
example : Nontrivial TopologyByExample.HyperKannan.Space :=
    inferInstance
-- indiscrete-three-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) := inferInstance
-- indiscrete-three-open-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤))) :=
    TopologyByExample.not_biconnectedSpace_openExtension_indiscreteThree
-- indiscrete-three-open-extension: at-least-four-points = true
example : 4 ≤ Cardinal.mk (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) :=
    by rw [TopologyByExample.Cardinals.Sizes.indiscreteThreeOpenExtension]
-- kannan-labelled-line
noncomputable example : TopologicalSpace TopologyByExample.KannanRamp.Space := inferInstance
-- kannan-labelled-line: contractible = true
example : ContractibleSpace TopologyByExample.KannanRamp.Space :=
    TopologyByExample.KannanRamp.contractible
-- kannan-labelled-line: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KannanRamp.Space) :=
    TopologyByExample.KannanRamp.not_hspace
-- kannan-labelled-line: t2 = true
example : T2Space TopologyByExample.KannanRamp.Space :=
    inferInstance
-- Condition nonempty of kannan-labelled-line
example : Nonempty TopologyByExample.KannanRamp.Space :=
    inferInstance
-- Condition nontrivial of kannan-labelled-line
example : Nontrivial TopologyByExample.KannanRamp.Space :=
    inferInstance
-- layered-moore
noncomputable example : TopologicalSpace TopologyByExample.LayeredMoore.Space := inferInstance
-- layered-moore: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LayeredMoore.Space) :=
    TopologyByExample.LayeredMoore.not_functionallyHausdorff
-- layered-moore: locally-metrizable = false
example : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.LayeredMoore.Space) :=
    TopologyByExample.LayeredMoore.not_locallyMetrizable
-- layered-moore: moore-space = true
example : TopologyByExample.Develop.Moore TopologyByExample.LayeredMoore.Space :=
    inferInstance
-- Result layered-moore/countable-labels: Separation across consecutive levels
noncomputable example := @TopologyByExample.LayeredMoore.countable_labels
assert_standard_axioms TopologyByExample.LayeredMoore.countable_labels
-- Result layered-moore/equal-ends: The ends have the same continuous real images
noncomputable example := @TopologyByExample.LayeredMoore.equal_poles
assert_standard_axioms TopologyByExample.LayeredMoore.equal_poles
-- Condition nonempty of layered-moore
example : Nonempty TopologyByExample.LayeredMoore.Space :=
    inferInstance
-- Condition nontrivial of layered-moore
example : Nontrivial TopologyByExample.LayeredMoore.Space :=
    inferInstance
-- measure-algebra-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.MeasureAlgebraTwoToC.Space := inferInstance
-- measure-algebra-two-to-c: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
-- measure-algebra-two-to-c: compact = true
example : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.compactSpace
-- measure-algebra-two-to-c: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
-- measure-algebra-two-to-c: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
-- measure-algebra-two-to-c: finite = false
example : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_finite
-- measure-algebra-two-to-c: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
-- measure-algebra-two-to-c: t2 = true
example : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.t2Space
-- measure-algebra-two-to-c: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) :=
    TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
-- Condition nonempty of measure-algebra-two-to-c
example : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.nonempty
-- Condition nontrivial of measure-algebra-two-to-c
example : Nontrivial TopologyByExample.MeasureAlgebraTwoToC.Space :=
    TopologyByExample.MeasureAlgebraTwoToC.nontrivial
-- michael-line
noncomputable example : TopologicalSpace TopologyByExample.MichaelLine := inferInstance
-- michael-line: baire = true
example : BaireSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instBaireSpace
-- michael-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.MichaelLine = Cardinal.continuum :=
    Cardinal.mk_real
-- michael-line: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.MichaelLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.michael
-- michael-line: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) :=
    TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
-- michael-line: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instCompletelyNormalSpace
-- michael-line: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MichaelLine.not_countableExtent
-- michael-line: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.CozeroMore.michael
-- michael-line: first-countable = true
example : FirstCountableTopology TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instFirstCountableTopology
-- michael-line: go-space = true
example : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.generalizedOrdered
-- michael-line: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.MichaelLine :=
    TopologyByExample.IsolatedMore.michael
-- michael-line: locally-countable = false
example : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_locallyCountable
-- michael-line: locally-pseudometrizable = false
example : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_locallyPseudoMetrizable
-- michael-line: paracompact = true
example : ParacompactSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instParacompactSpace
-- michael-line: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_perfectlyNormalSpace
-- michael-line: proximal = false
example : ¬(TopologyByExample.ProximalSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.ProximalSpace.not_michael
-- michael-line: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_scatteredSpace
-- michael-line: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.separableCompression
-- michael-line: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.MichaelLine :=
    TopologyByExample.StronglyChoquetSpace.michael
-- michael-line: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instTotallySeparatedSpace
-- michael-line: ultraparacompact = true
example : TopologyByExample.UltraparacompactSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.ultraparacompact
-- michael-line: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
-- michael-line: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instZeroDimensionalSpace
-- michael-line: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MichaelLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_michaelLine))
-- Result michael-line/hereditarily-paracompact: Every subspace is paracompact
noncomputable example := @TopologyByExample.MichaelLine.paracompactSpace_subtype
assert_standard_axioms TopologyByExample.MichaelLine.paracompactSpace_subtype
-- Result michael-line/rationals-closed-not-g-delta: The rationals are closed but not a $G_\delta$ set
noncomputable example := @TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
assert_standard_axioms TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
-- Condition nonempty of michael-line
example : Nonempty TopologyByExample.MichaelLine :=
    inferInstance
-- miller-arens-square-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) := inferInstance
-- miller-arens-square-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.biconnectedSpace required_pos_ch
-- miller-arens-square-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.countablyMetacompactSpace required_pos_ch
-- miller-arens-square-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_hasCountableDispersionSet required_pos_ch
-- miller-arens-square-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_hasDispersionPoint required_pos_ch
-- miller-arens-square-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_not_pseudocompactSpace required_pos_ch
-- miller-arens-square-attachment: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_secondCountableTopology required_pos_ch
-- miller-arens-square-attachment: semiregular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_semiregularSpace required_pos_ch
-- miller-arens-square-attachment: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_not_sigmaCompactSpace required_pos_ch
-- miller-arens-square-attachment: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_stronglyConnectedSpace required_pos_ch
-- miller-arens-square-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.t2Space required_pos_ch
-- miller-arens-square-attachment: urysohn = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T25Space (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.not_t25Space required_pos_ch
-- Condition nonempty of miller-arens-square-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.nonempty required_pos_ch
-- Condition nontrivial of miller-arens-square-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerArensSquare required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensSquare.nontrivial required_pos_ch
-- miller-stone-cech-naturals-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) := inferInstance
-- miller-stone-cech-naturals-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.biconnectedSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: cardinality-c = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_cardinal_eq_continuum required_pos_ch
-- miller-stone-cech-naturals-attachment: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.not_completelyNormalSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_countablyTightSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_hasCountableDispersionSet required_pos_ch
-- miller-stone-cech-naturals-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.not_hasDispersionPoint required_pos_ch
-- miller-stone-cech-naturals-attachment: paracompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.paracompactSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_separableSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch)) :=
    TopologyByExample.MainClosures.millerStoneCechNaturals_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-stone-cech-naturals-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.t2Space required_pos_ch
-- Condition nonempty of miller-stone-cech-naturals-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nonempty required_pos_ch
-- Condition nontrivial of miller-stone-cech-naturals-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.nontrivial required_pos_ch
-- mixed-limits
noncomputable example : TopologicalSpace TopologyByExample.MixedLimits := inferInstance
-- mixed-limits: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.MixedLimits) :=
    TopologyByExample.MixedLimits.not_hspace
-- mixed-limits: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.MixedLimits :=
    TopologyByExample.MixedLimits.dispersion
-- Result mixed-limits/limit-paths: Paths ending at a limit
noncomputable example := @TopologyByExample.MixedLimits.isolated_path
assert_standard_axioms TopologyByExample.MixedLimits.isolated_path
-- Result mixed-limits/forced-images: Two values that force a continuous self-map to be constant
noncomputable example := @TopologyByExample.MixedLimits.forced
assert_standard_axioms TopologyByExample.MixedLimits.forced
-- Condition nonempty of mixed-limits
example : Nonempty TopologyByExample.MixedLimits :=
    inferInstance
-- Condition nontrivial of mixed-limits
example : Nontrivial TopologyByExample.MixedLimits :=
    inferInstance
-- nested-angles
noncomputable example : TopologicalSpace TopologyByExample.NestedAngles := inferInstance
-- nested-angles: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.isCompletelyMetrizableSpace
-- nested-angles: connected = true
example : PreconnectedSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.preconnectedSpace
-- nested-angles: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.CutMore.anglesEnd
-- nested-angles: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.NestedAngles :=
    TopologyByExample.EuclideanEmbeddable.planar
-- nested-angles: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_fixedPointProperty
-- nested-angles: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.NestedAngles :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.nestedAngles_hasCountableDispersionSet
-- nested-angles: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.NestedAngles :=
    TopologyByExample.CutMore.angles
-- nested-angles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_locallyConnectedSpace
-- nested-angles: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_pathPreconnectedSpace
-- nested-angles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.sigmaCompactSpace
-- nested-angles: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.NestedAngles :=
    TopologyByExample.RadialMore.nested
-- nested-angles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_totallyPathDisconnectedSpace
-- nested-angles: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_weaklyLocallyCompactSpace
-- Result nested-angles/apex-no-compact-neighbourhood: The vertex of the angles has no compact neighbourhood
noncomputable example := @TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
assert_standard_axioms TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
-- Result nested-angles/g-delta: The nested angles form a $G_\delta$ subset of the plane
noncomputable example := @TopologyByExample.NestedAngles.isGδ_nestedAngles
assert_standard_axioms TopologyByExample.NestedAngles.isGδ_nestedAngles
-- Condition nonempty of nested-angles
example : Nonempty TopologyByExample.NestedAngles :=
    inferInstance
-- nested-rectangles
noncomputable example : TopologicalSpace TopologyByExample.NestedRectangles := inferInstance
-- nested-rectangles: cardinality-c = true
example : Cardinal.mk TopologyByExample.NestedRectangles = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.nestedRectangles
-- nested-rectangles: compact = false
example : ¬(CompactSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_compactSpace
-- nested-rectangles: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace
-- nested-rectangles: connected-quasicomponents = false
example : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_connectedQuasicomponents
-- nested-rectangles: connected = false
example : ¬(PreconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_preconnectedSpace
-- nested-rectangles: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.NestedRectangles :=
    TopologyByExample.EuclideanEmbeddable.planar
-- nested-rectangles: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.noRealLine
-- nested-rectangles: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.NestedRectangles :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.nestedRectangles_hasCountableDispersionSet
-- nested-rectangles: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NestedRectangles) :=
    TopologyByExample.IsolatedMore.nested
-- nested-rectangles: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_homogeneous
-- nested-rectangles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_locallyConnectedSpace
-- nested-rectangles: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.LocalMore.nested
-- nested-rectangles: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.NestedRectangles) :=
    TopologyByExample.HomotopyMore.nested
-- nested-rectangles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.sigmaCompactSpace
-- nested-rectangles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_totallyPathDisconnectedSpace
-- nested-rectangles: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.weaklyLocallyCompactSpace
-- Result nested-rectangles/closed: The nested rectangles form a closed subset of the plane
noncomputable example := @TopologyByExample.NestedRectangles.isClosed_nestedRectangles
assert_standard_axioms TopologyByExample.NestedRectangles.isClosed_nestedRectangles
-- Condition nonempty of nested-rectangles
example : Nonempty TopologyByExample.NestedRectangles :=
    inferInstance
-- non-urysohn-space
noncomputable example : TopologicalSpace TopologyByExample.NonUrysohn := inferInstance
-- non-urysohn-space: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.NonUrysohn) :=
    TopologyByExample.NonUrysohn.not_countablyCompactSpace
-- non-urysohn-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instPseudocompactSpace
-- non-urysohn-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instScatteredSpace
-- non-urysohn-space: second-countable = true
example : SecondCountableTopology TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instSemiregularSpace
-- non-urysohn-space: t2 = true
example : T2Space TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: urysohn = false
example : ¬(T25Space TopologyByExample.NonUrysohn) :=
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
example : Nonempty TopologyByExample.NonUrysohn :=
    ⟨TopologyByExample.NonUrysohn.pole false⟩
-- novak-cofinite-extension-square
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) := inferInstance
-- novak-cofinite-extension-square: baire = true
example : BaireSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.baireSpace_square
-- novak-cofinite-extension-square: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_countablyMetacompactSpace_square
-- novak-cofinite-extension-square: cardinality-2-to-c = true
example : Cardinal.mk (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofiniteSquare_size
-- novak-cofinite-extension-square: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofiniteSquare_weight)
-- novak-cofinite-extension-square: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_spread))
-- novak-cofinite-extension-square: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_tightness))
-- novak-cofinite-extension-square: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space), IsGδ ({x} : Set (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-cofinite-extension-square: lindelof = false
example : ¬(LindelofSpace (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_lindelofDegree))
-- novak-cofinite-extension-square: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofiniteSquare_piCharacter))
-- Condition nonempty of novak-cofinite-extension-square
example : Nonempty (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    inferInstance
-- omega-one-point-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.OmegaOnePointMillerSet := inferInstance
-- omega-one-point-miller-set: baire = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.baireSpace required_pos_ch
-- omega-one-point-miller-set: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.biconnectedSpace required_pos_ch
-- omega-one-point-miller-set: countable-dense-homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_countableDenseHomogeneousSpace required_pos_ch
-- omega-one-point-miller-set: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.firstCountableTopology required_pos_ch
-- omega-one-point-miller-set: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.hasCountableDispersionSet required_pos_ch
-- omega-one-point-miller-set: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_hasDispersionPoint required_pos_ch
-- omega-one-point-miller-set: homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_homogeneousSpace required_pos_ch
-- omega-one-point-miller-set: lindelof = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_lindelofSpace required_pos_ch
-- omega-one-point-miller-set: locally-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_locallyConnectedSpace required_pos_ch
-- omega-one-point-miller-set: paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_paracompactSpace required_pos_ch
-- omega-one-point-miller-set: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.separableSpace required_pos_ch
-- omega-one-point-miller-set: t1 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.t1Space required_pos_ch
-- omega-one-point-miller-set: t2 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space TopologyByExample.OmegaOnePointMillerSet) :=
    TopologyByExample.OmegaOnePointMillerSet.not_t2Space required_pos_ch
-- Condition nonempty of omega-one-point-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.nonempty required_pos_ch
-- Condition nontrivial of omega-one-point-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.OmegaOnePointMillerSet :=
    TopologyByExample.OmegaOnePointMillerSet.nontrivial required_pos_ch
-- omega-one-tail-long-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailLongCircle := inferInstance
-- omega-one-tail-long-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.injectivelyPathConnectedSpace
-- omega-one-tail-long-circle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_biconnectedSpace
-- omega-one-tail-long-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailLongCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.card_c
-- omega-one-tail-long-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.coherent
-- omega-one-tail-long-circle: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_compactSpace
-- omega-one-tail-long-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.completelyNormalSpace
-- omega-one-tail-long-circle: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-long-circle: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailLongCircle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.not_ccc
-- omega-one-tail-long-circle: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.not_countablyTight
-- omega-one-tail-long-circle: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.countablyCompactSpace
-- omega-one-tail-long-circle: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-long-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-long-circle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-long-circle: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-long-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.locallyCompact
-- omega-one-tail-long-circle: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.locallyConnectedSpace
-- omega-one-tail-long-circle: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.OmegaOneTailLongCircle.not_locallyPathConnectedSpace
-- omega-one-tail-long-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-long-circle: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailLongCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-long-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailLongCircle.secondCategory
-- omega-one-tail-long-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailLongCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-long-circle: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-long-circle: t0 = true
example : T0Space TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.t0Space
-- omega-one-tail-long-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.ultraconnectedSpace
-- omega-one-tail-long-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-long-circle: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_longCircle.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-long-circle: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.piCharacter_tail_longCircle (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-long-circle
example : Nonempty TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.nonempty
-- Condition nontrivial of omega-one-tail-long-circle
example : Nontrivial TopologyByExample.OmegaOneTailLongCircle :=
    TopologyByExample.OmegaOneTailLongCircle.nontrivial
-- one-point-space
noncomputable example : TopologicalSpace Unit := inferInstance
-- one-point-space: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure Unit :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
-- one-point-space: contractible = true
example : ContractibleSpace Unit :=
    TopologyByExample.PolishSpaces.unit_contractible
-- one-point-space: cw-complex = true
example : TopologyByExample.CWComplexSpace Unit :=
    TopologyByExample.CWManifolds.unit_cwComplexSpace
-- one-point-space: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine Unit :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
-- one-point-space: fixed-point-property = true
example : TopologyByExample.FixedPointProperty Unit :=
    TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
-- one-point-space: locally-n-euclidean = true
example : TopologyByExample.LocalModels.Fixed false Unit :=
    TopologyByExample.LocalModels.point
-- one-point-space: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace Unit :=
    TopologyByExample.point_ordinalTopology
-- one-point-space: rigid = true
example : TopologyByExample.RigidSpace Unit :=
    TopologyByExample.PolishSpaces.rigid_of_subsingleton
-- one-point-space: subsingleton = true
example : Subsingleton Unit :=
    inferInstance
-- one-point-space: topological-manifold-with-boundary = true
example : TopologyByExample.LocalModels.Manifold true Unit :=
    TopologyByExample.ForbiddenTriples.point_manifold
-- Condition nonempty of one-point-space
example : Nonempty Unit :=
    inferInstance
-- opc-wilansky-coherence-space
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) := inferInstance
-- opc-wilansky-coherence-space: coherent = false
example : ¬(TopologyByExample.CoherentSpace (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace)) :=
    TopologyByExample.CoreOnePointTransfers.not_coherentSpace_onePoint_wilanskyCoherence
-- Condition nonempty of opc-wilansky-coherence-space
example : Nonempty (OnePoint TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    inferInstance
-- open-nat-indiscrete-loop-cube
noncomputable example : TopologicalSpace TopologyByExample.OpenNatIndiscreteLoopCube := inferInstance
-- open-nat-indiscrete-loop-cube: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.injectivelyPathConnectedSpace
-- open-nat-indiscrete-loop-cube: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.mk_le_two_pow_continuum
-- open-nat-indiscrete-loop-cube: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube = Cardinal.continuum) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.mk_ne_continuum
-- open-nat-indiscrete-loop-cube: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.coherentSpace
-- open-nat-indiscrete-loop-cube: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_completelyNormalSpace
-- open-nat-indiscrete-loop-cube: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-indiscrete-loop-cube: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_countablyTightSpace
-- open-nat-indiscrete-loop-cube: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_countablyMetacompactSpace
-- open-nat-indiscrete-loop-cube: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-indiscrete-loop-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_hasCountableDispersionSet
-- open-nat-indiscrete-loop-cube: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_preirreducibleSpace
-- open-nat-indiscrete-loop-cube: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_locallyInjectivelyPathConnectedSpace
-- open-nat-indiscrete-loop-cube: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.locallyCompactSpace
-- open-nat-indiscrete-loop-cube: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.locallyPathConnectedSpace
-- open-nat-indiscrete-loop-cube: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_locallyRelativelyCompactSpace
-- open-nat-indiscrete-loop-cube: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_isMeagre_univ
-- open-nat-indiscrete-loop-cube: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.not_semiregularSpace
-- open-nat-indiscrete-loop-cube: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.separableSpace
-- open-nat-indiscrete-loop-cube: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCubeClosures.sigmaCompactSpace
-- open-nat-indiscrete-loop-cube: t0 = false
example : ¬(T0Space TopologyByExample.OpenNatIndiscreteLoopCube) :=
    TopologyByExample.OpenNatIndiscreteLoopCube.not_t0Space
-- open-nat-indiscrete-loop-cube: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.ultraconnectedSpace
-- open-nat-indiscrete-loop-cube: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- open-nat-indiscrete-loop-cube: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenNatIndiscreteLoopCube) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LoopCube.piCharacter_le))
-- open-nat-indiscrete-loop-cube: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OpenNatIndiscreteLoopCube) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LoopCube.spread_le))
-- open-nat-indiscrete-loop-cube: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.LoopCube.size
-- open-nat-indiscrete-loop-cube: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.LoopCube.weight_le)
-- Condition nonempty of open-nat-indiscrete-loop-cube
example : Nonempty TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.nonempty
-- Condition nontrivial of open-nat-indiscrete-loop-cube
example : Nontrivial TopologyByExample.OpenNatIndiscreteLoopCube :=
    TopologyByExample.OpenNatIndiscreteLoopCube.nontrivial
-- open-nat-sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.OpenNatSierpinskiCircle := inferInstance
-- open-nat-sierpinski-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.injectivelyPathConnectedSpace
-- open-nat-sierpinski-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.coherentSpace
-- open-nat-sierpinski-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.completelyNormalSpace
-- open-nat-sierpinski-circle: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-sierpinski-circle: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.OpenNatSierpinskiCircle.not_countablyMetacompactSpace
-- open-nat-sierpinski-circle: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_extremallyDisconnected
-- open-nat-sierpinski-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-sierpinski-circle: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.hasCountableDispersionSet
-- open-nat-sierpinski-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.OpenNatSierpinskiCircle.not_locallyInjectivelyPathConnectedSpace
-- open-nat-sierpinski-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.locallyCompactSpace
-- open-nat-sierpinski-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.locallyPathConnectedSpace
-- open-nat-sierpinski-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_locallyRelativelyCompactSpace
-- open-nat-sierpinski-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_isMeagre_univ
-- open-nat-sierpinski-circle: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.secondCountableTopology
-- open-nat-sierpinski-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatSierpinskiCircle) :=
    TopologyByExample.MediumCluster5MainClosures.OpenNatSierpinskiCircleClosures.not_semiregularSpace
-- open-nat-sierpinski-circle: t0 = true
example : T0Space TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.t0Space
-- open-nat-sierpinski-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.ultraconnectedSpace
-- open-nat-sierpinski-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-sierpinski-circle
example : Nonempty TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.nonempty
-- Condition nontrivial of open-nat-sierpinski-circle
example : Nontrivial TopologyByExample.OpenNatSierpinskiCircle :=
    TopologyByExample.OpenNatSierpinskiCircle.nontrivial
-- radial-metric
noncomputable example : TopologicalSpace TopologyByExample.RadialMetric := inferInstance
-- radial-metric: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-metric: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
-- radial-metric: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: contractible = true
example : ContractibleSpace TopologyByExample.RadialMetric :=
    TopologyByExample.HomotopyMore.radialMetric
-- radial-metric: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.RadialMetric :=
    TopologyByExample.CutMore.metric
-- radial-metric: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_fixedPointProperty
-- radial-metric: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialMetric) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.radialMetric_not_hasCountableDispersionSet
-- radial-metric: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialMetric :=
    TopologyByExample.RadialMetric.locallyInjectivelyPathConnectedSpace
-- radial-metric: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_nowhere
-- radial-metric: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.RadialMetric :=
    TopologyByExample.SeparableCompression.radial
-- radial-metric: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
-- Result radial-metric/lines-euclidean: Each line through the origin carries the Euclidean metric
noncomputable example := @TopologyByExample.RadialMetric.isometry_line
assert_standard_axioms TopologyByExample.RadialMetric.isometry_line
-- Condition nonempty of radial-metric
example : Nonempty TopologyByExample.RadialMetric :=
    inferInstance
-- radial-plane
noncomputable example : TopologicalSpace TopologyByExample.RadialPlane := inferInstance
-- radial-plane: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.ArcExampleCoverage.radialPlane_arc
-- radial-plane: baire = true
example : BaireSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.baireSpace
-- radial-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- radial-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
-- radial-plane: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_countablyMetacompactSpace
-- radial-plane: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_fixedPointProperty
-- radial-plane: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_frechetUrysohnSpace
-- radial-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialPlane) :=
    TopologyByExample.TailCleanupMainClosures.radialPlane_not_hasCountableDispersionSet
-- radial-plane: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.RadialPlane) :=
    TopologyByExample.CutMore.radialPlane
-- radial-plane: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.homogeneous
-- radial-plane: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.locallyInjectivelyPathConnectedSpace
-- radial-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_pseudocompactSpace
-- radial-plane: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_semiregularSpace
-- radial-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.separableSpace
-- radial-plane: sequential = true
example : SequentialSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.sequential
-- radial-plane: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane :=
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
example : Nonempty TopologyByExample.RadialPlane :=
    inferInstance
-- rationals
noncomputable example : TopologicalSpace ℚ := inferInstance
-- rationals: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure ℚ :=
    TopologyByExample.HomeoGroups.rat_admitsGroup
-- rationals: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
-- rationals: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_countableHomeo
-- rationals: countable = true
example : Countable ℚ :=
    inferInstance
-- rationals: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint ℚ) :=
    TopologyByExample.Rationals.not_hasIsolatedPoint
-- rationals: metrizable = true
example : TopologicalSpace.MetrizableSpace ℚ :=
    inferInstance
-- rationals: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace ℚ :=
    TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
-- rationals: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ :=
    TopologyByExample.HomeoGroups.rat_slh
-- rationals: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) :=
    TopologyByExample.HomeoGroups.rat_not_torsion
-- rationals: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace ℚ) :=
    TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
-- Result rationals/compact-sets-have-empty-interior: Compact sets have empty interior
noncomputable example := @Rat.interior_compact_eq_empty
assert_standard_axioms Rat.interior_compact_eq_empty
-- Condition nonempty of rationals
example : Nonempty ℚ :=
    inferInstance
-- Condition nontrivial of rationals
example : Nontrivial ℚ :=
    inferInstance
-- real-scott
noncomputable example : TopologicalSpace TopologyByExample.RealScottSpace := inferInstance
-- real-scott: baire = false
example : ¬(BaireSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_baireSpace
-- real-scott: c-space = true
example : TopologyByExample.CSpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: compact-open-basis = false
example : ¬(PrespectralSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_prespectralSpace
-- real-scott: compact = false
example : ¬(CompactSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_compactSpace
-- real-scott: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.realScottSpace_completelyNormalSpace
-- real-scott: countable = false
example : ¬(Countable TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_countable
-- real-scott: d-space = false
example : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_dSpace
-- real-scott: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealScottSpace) :=
    TopologyByExample.realScottSpace_not_hasCountableDispersionSet
-- real-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.RealScottSpace.preirreducibleSpace
-- real-scott: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.realScottSpace_locallyInjectivelyPathConnectedSpace
-- real-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: second-countable = true
example : SecondCountableTopology TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) :=
    TopologyByExample.RealScottSpace.not_tdSpace
-- real-scott: t0 = true
example : T0Space TopologyByExample.RealScottSpace :=
    inferInstance
-- real-scott: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.RealScottSpace :=
    TopologyByExample.RealScottSpace.ultraconnectedSpace
-- Condition nonempty of real-scott
example : Nonempty TopologyByExample.RealScottSpace :=
    inferInstance
-- reciprocal-deletion
noncomputable example : TopologicalSpace TopologyByExample.PolishLineGap.Space := inferInstance
-- reciprocal-deletion: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.completelyMetrizable
-- reciprocal-deletion: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.embeddableInRealLine
-- reciprocal-deletion: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_hasIsolatedPoint
-- reciprocal-deletion: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_locallyCompact
-- reciprocal-deletion: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.sigmaCompact
-- reciprocal-deletion: totally-disconnected = false
example : ¬(TotallyDisconnectedSpace TopologyByExample.PolishLineGap.Space) :=
    TopologyByExample.PolishLineGap.not_totallyDisconnected
-- Condition nonempty of reciprocal-deletion
example : Nonempty TopologyByExample.PolishLineGap.Space :=
    TopologyByExample.PolishLineGap.nonempty
-- refined-erdos-infinity
noncomputable example : TopologicalSpace TopologyByExample.RefinedErdosInfinity := inferInstance
-- refined-erdos-infinity: baire = true
example : BaireSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_pseudocompactSpace
-- refined-erdos-infinity: second-countable = true
example : SecondCountableTopology TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- refined-erdos-infinity: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_semiregularSpace
-- refined-erdos-infinity: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.RefinedErdosInfinity) :=
    TopologyByExample.RefinedErdosInfinity.not_sigmaCompactSpace
-- Result refined-erdos-infinity/refinement-set: A countable set converging towards the dispersion point
noncomputable example := @TopologyByExample.RefinedErdosInfinity.exists_deletedSet
assert_standard_axioms TopologyByExample.RefinedErdosInfinity.exists_deletedSet
-- Condition nonempty of refined-erdos-infinity
example : Nonempty TopologyByExample.RefinedErdosInfinity :=
    inferInstance
-- rigid-bouquet-plane
noncomputable example : TopologicalSpace TopologyByExample.RigidBouquetPlane.Space := inferInstance
-- rigid-bouquet-plane: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RigidBouquetPlane.Space) :=
    TopologyByExample.RigidBouquetPlane.not_abelian
-- rigid-bouquet-plane: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RigidBouquetPlane.Space) :=
    TopologyByExample.RigidBouquetPlane.not_aspherical
-- rigid-bouquet-plane: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.RigidBouquetPlane.Space :=
    TopologyByExample.RigidBouquetPlane.countablePiWeight
-- rigid-bouquet-plane: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidBouquetPlane.Space :=
    TopologyByExample.RigidBouquetPlane.rigid
-- rigid-bouquet-plane: t1 = false
example : ¬(T1Space TopologyByExample.RigidBouquetPlane.Space) :=
    TopologyByExample.RigidBouquetPlane.not_t1Space
-- rigid-bouquet-plane: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RigidBouquetPlane.Space) :=
    TopologyByExample.RigidBouquetPlane.not_torsionFree
-- Condition nonempty of rigid-bouquet-plane
example : Nonempty TopologyByExample.RigidBouquetPlane.Space :=
    inferInstance
-- rigid-cardinal-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidTree.Tree := inferInstance
-- rigid-cardinal-tree: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.Spaces.RigidTree.Tree ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.RigidTree.not_mk_le_two_pow_continuum
-- rigid-cardinal-tree: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Spaces.RigidTree.Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.RigidTree.not_countableChainCondition
-- rigid-cardinal-tree: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_countablyTightSpace
-- rigid-cardinal-tree: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_hasIsolatedPoint
-- rigid-cardinal-tree: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_lindelofSpace
-- rigid-cardinal-tree: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_locallyConnectedSpace
-- rigid-cardinal-tree: p-space = true
example : TopologyByExample.PSpace TopologyByExample.Spaces.RigidTree.Tree :=
    TopologyByExample.Spaces.RigidTree.pSpace
-- rigid-cardinal-tree: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_pseudocompactSpace
-- rigid-cardinal-tree: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: t1 = true
example : T1Space TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidTree.Tree) :=
    TopologyByExample.Spaces.RigidTree.not_weaklyLocallyCompactSpace
-- rigid-cardinal-tree: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Spaces.RigidTree.Tree :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
-- rigid-cardinal-tree-dense-point-extension: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.Spaces.RigidTree.DenseExtension ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_mk_le_two_pow_continuum
-- rigid-cardinal-tree-dense-point-extension: connected = true
example : PreconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Spaces.RigidTree.DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_countableChainCondition
-- rigid-cardinal-tree-dense-point-extension: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_countablyTightSpace
-- rigid-cardinal-tree-dense-point-extension: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_lindelofSpace
-- rigid-cardinal-tree-dense-point-extension: normal = false
example : ¬(NormalSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_normalSpace
-- rigid-cardinal-tree-dense-point-extension: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_paracompactSpace
-- rigid-cardinal-tree-dense-point-extension: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RigidTree.DenseExtension)) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_not_isMeagre_univ
-- rigid-cardinal-tree-dense-point-extension: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: t1 = true
example : T1Space TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: t2 = false
example : ¬(T2Space TopologyByExample.Spaces.RigidTree.DenseExtension) :=
    TopologyByExample.Spaces.RigidTree.DenseExtension.not_t2Space
-- rigid-cardinal-tree-dense-point-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
    inferInstance
-- rigid-cardinal-tree-dense-point-extension: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.RigidTree.DenseExtension) :=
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
example : ¬(TopologyByExample.DoorSpace (Set.Iio TopologyByExample.OrdinalSpace.secondLimitSuccessor)) :=
    TopologyByExample.OrdinalSpace.secondLimit_not_door
-- seq-compact-non-urysohn-hausdorff
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff := inferInstance
-- seq-compact-non-urysohn-hausdorff: baire = true
example : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_baire
-- seq-compact-non-urysohn-hausdorff: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_cardLeTwoPowC
-- Case 1 of seq-compact-non-urysohn-hausdorff/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 2 of seq-compact-non-urysohn-hausdorff/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 1 of seq-compact-non-urysohn-hausdorff/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- Case 2 of seq-compact-non-urysohn-hausdorff/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactNonUrysohnHausdorff_cardinality
-- seq-compact-non-urysohn-hausdorff: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_not_ccc
-- seq-compact-non-urysohn-hausdorff: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_not_countablyTight
-- seq-compact-non-urysohn-hausdorff: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.ScatteredGaps.poles
-- seq-compact-non-urysohn-hausdorff: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactNonUrysohnHausdorff_semiregular
-- seq-compact-non-urysohn-hausdorff: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    inferInstance
-- seq-compact-non-urysohn-hausdorff: t2 = true
example : T2Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    inferInstance
-- seq-compact-non-urysohn-hausdorff: urysohn = false
example : ¬(T25Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_not_urysohn
-- Condition nonempty of seq-compact-non-urysohn-hausdorff
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactNonUrysohnHausdorff_not_urysohn)
-- sign-triple-symmetry-quotient
noncomputable example : TopologicalSpace TopologyByExample.SignSymmetries.Space := inferInstance
-- sign-triple-symmetry-quotient: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SignSymmetries.Space) :=
    TopologyByExample.SignSymmetries.not_abelian
-- sign-triple-symmetry-quotient: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SignSymmetries.Space) :=
    TopologyByExample.SignSymmetries.not_aspherical
-- sign-triple-symmetry-quotient: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.finiteFundamentalGroup
-- sign-triple-symmetry-quotient: finite = true
example : Finite TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.finite
-- sign-triple-symmetry-quotient: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.path_connected
-- sign-triple-symmetry-quotient: t0 = true
example : T0Space TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.t0
-- sign-triple-symmetry-quotient: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.SignSymmetries.Space :=
    by rw [TopologyByExample.Cardinals.Unfloored.SignRanks.dihedral_size]; norm_num
-- Result sign-triple-symmetry-quotient/covering: The action gives an eight-sheeted covering
noncomputable example := @TopologyByExample.SignSymmetries.covering
assert_standard_axioms TopologyByExample.SignSymmetries.covering
-- Result sign-triple-symmetry-quotient/fundamental-group: The fundamental group is dihedral of order eight
noncomputable example := @TopologyByExample.SignSymmetries.fundamentalGroup
assert_standard_axioms TopologyByExample.SignSymmetries.fundamentalGroup
-- Condition nonempty of sign-triple-symmetry-quotient
example : Nonempty TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.nonempty
-- Condition nontrivial of sign-triple-symmetry-quotient
example : Nontrivial TopologyByExample.SignSymmetries.Space :=
    TopologyByExample.SignSymmetries.nontrivial
-- spec-reals
noncomputable example : TopologicalSpace TopologyByExample.SpecRealSpace := inferInstance
-- spec-reals: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_injectivelyPathConnectedSpace
-- spec-reals: baire = true
example : BaireSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instBaireSpace
-- spec-reals: c-space = false
example : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_cSpace
-- spec-reals: cardinality-c = true
example : Cardinal.mk TopologyByExample.SpecRealSpace = Cardinal.continuum :=
    TopologyByExample.specRealSpace_cardinality_c
-- spec-reals: countable = false
example : ¬(Countable TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_countable
-- spec-reals: finite = false
example : ¬(Finite TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_finite
-- spec-reals: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_firstCountableTopology
-- spec-reals: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_frechetUrysohnSpace
-- spec-reals: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SpecRealSpace) :=
    TopologyByExample.specRealSpace_not_hasCountableDispersionSet
-- spec-reals: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.preirreducibleSpace
-- spec-reals: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_locallyInjectivelyPathConnectedSpace
-- spec-reals: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instNoetherianSpace
-- spec-reals: normal = false
example : ¬(NormalSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.specRealSpace_not_normalSpace
-- spec-reals: scott = false
example : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_scottTopologySpace
-- spec-reals: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.specRealSpace_separableSpace
-- spec-reals: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instSoberSpace
-- spec-reals: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_tdSpace
-- spec-reals: t0 = true
example : T0Space TopologyByExample.SpecRealSpace :=
    TopologyByExample.SpecRealSpace.instT0Space
-- spec-reals: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.SpecRealSpace) :=
    TopologyByExample.SpecRealSpace.not_ultraconnectedSpace
-- Condition nonempty of spec-reals
example : Nonempty TopologyByExample.SpecRealSpace :=
    inferInstance
-- sphere-cross-rp2-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := inferInstance
-- sphere-cross-rp2-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.abelian
-- sphere-cross-rp2-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.asph
-- sphere-cross-rp2-stick: compact = true
example : CompactSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.compact
-- sphere-cross-rp2-stick: connected = true
example : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.connected
-- sphere-cross-rp2-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.cw
-- sphere-cross-rp2-stick: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.euler
-- sphere-cross-rp2-stick: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.finiteGroup
-- sphere-cross-rp2-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.orbits
-- sphere-cross-rp2-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.noFpp
-- sphere-cross-rp2-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.hspace
-- sphere-cross-rp2-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.hfpp
-- sphere-cross-rp2-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.nonhomogeneous
-- sphere-cross-rp2-stick: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.torsion
-- Condition nonempty of sphere-cross-rp2-stick
example : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
    inferInstance
-- sphere-cross-three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := inferInstance
-- sphere-cross-three-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.asph
-- sphere-cross-three-sphere-stick: compact = true
example : CompactSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.compact
-- sphere-cross-three-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.connected
-- sphere-cross-three-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.cw
-- sphere-cross-three-sphere-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.euler
-- sphere-cross-three-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.orbits
-- sphere-cross-three-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.noFpp
-- sphere-cross-three-sphere-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.hspace
-- sphere-cross-three-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.hfpp
-- sphere-cross-three-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
    TopologyByExample.SphereManifolds.ThreeSphere.nonhomogeneous
-- sphere-cross-three-sphere-stick: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.simply
-- sphere-cross-three-sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    TopologyByExample.SphereManifolds.ThreeSphere.homology
-- Condition nonempty of sphere-cross-three-sphere-stick
example : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
    inferInstance
-- strong-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.StrongUltrafilter := inferInstance
-- strong-ultrafilter: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.anticompact
-- strong-ultrafilter: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.StrongUltrafilter = 2 ^ Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.strong
-- strong-ultrafilter: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter = Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.strong_not_continuum
-- strong-ultrafilter: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.StrongUltrafilter < Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.strong_not_less
-- strong-ultrafilter: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.StrongUltrafilter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.StrongUltrafilter.exists_closed_discrete_continuum_le
-- strong-ultrafilter: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.TailCleanupMainClosures.strongUltrafilter_countablyTightSpace
-- strong-ultrafilter: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.countablyMetacompactSpace
-- strong-ultrafilter: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.extremallyDisconnected
-- strong-ultrafilter: gdelta-space = true
example : TopologyByExample.GDeltaSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.gdeltaSpace
-- strong-ultrafilter: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.locallyCountable
-- strong-ultrafilter: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.pseudocompactSpace
-- strong-ultrafilter: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.scatteredSpace
-- strong-ultrafilter: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongUltrafilter) :=
    TopologyByExample.StrongUltrafilter.not_semiregularSpace
-- strong-ultrafilter: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.separableSpace
-- strong-ultrafilter: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.sigmaLocallyFiniteNetwork
-- strong-ultrafilter: strongly-kc = true
example : TopologyByExample.StronglyKCSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.stronglyKC
-- strong-ultrafilter: subparacompact = true
example : TopologyByExample.SubparacompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.subparacompact
-- strong-ultrafilter: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.totallySeparatedSpace
-- strong-ultrafilter: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.StrongUltrafilter) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.strong_character.ge))
-- strong-ultrafilter: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.StrongUltrafilter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.strong_extent))
-- Result strong-ultrafilter/clopen-sets: The sets $\widetilde{A}$ are clopen
noncomputable example := @TopologyByExample.StrongUltrafilter.isClopen_clopenSet
assert_standard_axioms TopologyByExample.StrongUltrafilter.isClopen_clopenSet
-- Result strong-ultrafilter/cardinality: Cardinality
noncomputable example := @TopologyByExample.UltrafilterCardinalities.strong
assert_standard_axioms TopologyByExample.UltrafilterCardinalities.strong
-- Condition nonempty of strong-ultrafilter
example : Nonempty TopologyByExample.StrongUltrafilter :=
    inferInstance
-- suslin-parovicenko-zero-dim
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-parovicenko-zero-dim: cardinality-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.suslinParovicenkoZeroDim_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree
-- suslin-parovicenko-zero-dim: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.compactSpace
-- suslin-parovicenko-zero-dim: connected = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_preconnectedSpace
-- suslin-parovicenko-zero-dim: hereditarily-paracompact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.hereditarilyParacompactSpace
-- suslin-parovicenko-zero-dim: hereditarily-separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace
-- suslin-parovicenko-zero-dim: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.perfectlyNormalSpace
-- suslin-parovicenko-zero-dim: scattered = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoZeroDim.not_scatteredSpace
-- suslin-parovicenko-zero-dim: separable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.separableSpace
-- suslin-parovicenko-zero-dim: t2 = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.t2Space
-- suslin-parovicenko-zero-dim: zero-dimensional = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.zeroDimensionalSpace
-- Condition nonempty of suslin-parovicenko-zero-dim
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.nonempty
-- Condition nontrivial of suslin-parovicenko-zero-dim
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoZeroDim.nontrivial
-- theta-cylinder-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphStick.Cylinder := inferInstance
-- theta-cylinder-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.nonabelian
-- theta-cylinder-stick: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.aspherical
-- theta-cylinder-stick: compact = true
example : CompactSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.compact
-- theta-cylinder-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.connected
-- theta-cylinder-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.cw
-- theta-cylinder-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.dimension
-- theta-cylinder-stick: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.euler
-- theta-cylinder-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.finitelyManyOrbits
-- theta-cylinder-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.noFpp
-- theta-cylinder-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.hfpp
-- theta-cylinder-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.nonhomogeneous
-- theta-cylinder-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.torsionFree
-- theta-cylinder-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder :=
    TopologyByExample.GraphStick.Cylinder.homology
-- theta-cylinder-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder) :=
    TopologyByExample.GraphStick.Cylinder.first
-- Condition nonempty of theta-cylinder-stick
example : Nonempty TopologyByExample.GraphStick.Cylinder :=
    inferInstance
-- todorcevic-strong-s-space
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TodorcevicStrongSSpace := inferInstance
-- todorcevic-strong-s-space: cardinality-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSSpace ≤ Cardinal.continuum :=
    TopologyByExample.todorcevicStrongS_cardinalityAtMostContinuum
-- Case 1 of todorcevic-strong-s-space/cardinality-c: ch → cardinality-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 2 of todorcevic-strong-s-space/cardinality-c: ~ch → cardinality-c = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 1 of todorcevic-strong-s-space/cardinality-less-than-c: ch → cardinality-less-than-c = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- Case 2 of todorcevic-strong-s-space/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TodorcevicStrongSSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
-- todorcevic-strong-s-space: countable-extent = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ∀ s : Set TopologyByExample.TodorcevicStrongSSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.TodorcevicStrongSSpace.countableExtent required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: countable = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_countable
-- todorcevic-strong-s-space: first-countable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
-- todorcevic-strong-s-space: fully-t4 = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.FullyT4Space TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_fullyT4Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: hereditarily-separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.todorcevicStrongS_hereditarilySeparable required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: lindelof = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
-- todorcevic-strong-s-space: locally-compact = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : LocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: perfectly-normal = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: pseudocompact = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
    TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: scattered = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
-- todorcevic-strong-s-space: separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: submetrizable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.SubmetrizableSpace TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.submetrizableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: t2 = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.TodorcevicStrongSSpace.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: weakly-locally-compact = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace :=
    by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace required_pos_bounding_2d_number_2d_aleph_2d_one; infer_instance
-- todorcevic-strong-s-space: weight-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSSpace :=
    TopologyByExample.todorcevicStrongS_weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-space: zero-dimensional = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace :=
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
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSSpace :=
    inferInstance
-- Condition nontrivial of todorcevic-strong-s-space
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSSpace :=
    inferInstance
-- two-chains-top-scott
noncomputable example : TopologicalSpace TopologyByExample.TwoChainsTopScottSpace := inferInstance
-- two-chains-top-scott: baire = true
example : BaireSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
-- two-chains-top-scott: c-space = false
example : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_cSpace
-- two-chains-top-scott: countable = true
example : Countable TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instCountable
-- two-chains-top-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instDSpace
-- two-chains-top-scott: finite = false
example : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_finite
-- two-chains-top-scott: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_hasDispersionPoint
-- two-chains-top-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.preirreducibleSpace
-- two-chains-top-scott: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.twoChainsTopScottSpace_locallyPathConnectedSpace
-- two-chains-top-scott: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
-- two-chains-top-scott: normal = false
example : ¬(NormalSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_normalSpace
-- two-chains-top-scott: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.twoChainsTopScottSpace_not_scatteredSpace
-- two-chains-top-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
-- two-chains-top-scott: second-countable = true
example : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
-- two-chains-top-scott: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
-- two-chains-top-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
-- two-chains-top-scott: t0 = true
example : T0Space TopologyByExample.TwoChainsTopScottSpace :=
    TopologyByExample.TwoChainsTopScottSpace.instT0Space
-- two-chains-top-scott: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.TwoChainsTopScottSpace) :=
    TopologyByExample.TwoChainsTopScottSpace.not_ultraconnectedSpace
-- Condition nonempty of two-chains-top-scott
example : Nonempty TopologyByExample.TwoChainsTopScottSpace :=
    inferInstance
-- two-closed-rays-and-interval
noncomputable example : TopologicalSpace TopologyByExample.ClosedRealRaySums.Space := inferInstance
-- two-closed-rays-and-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.ClosedRealRaySums.Space = Cardinal.continuum :=
    TopologyByExample.ClosedRealRaySums.cardinality_space
-- two-closed-rays-and-interval: compact = false
example : ¬(CompactSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_compact_space
-- two-closed-rays-and-interval: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_preconnected_space
-- two-closed-rays-and-interval: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_countableDenseHomogeneous
-- two-closed-rays-and-interval: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.CWComplexes.closedRealRaySums_cw
-- two-closed-rays-and-interval: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_embeddableInRealLine
-- two-closed-rays-and-interval: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_hasIsolatedPoint
-- two-closed-rays-and-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_homogeneous
-- two-closed-rays-and-interval: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.ClosedRealRaySums.Space, @OrderTopology TopologyByExample.ClosedRealRaySums.Space _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_linearlyOrderable
-- two-closed-rays-and-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.locallyInjectivelyPathConnected_space
-- two-closed-rays-and-interval: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.metrizable_space
-- two-closed-rays-and-interval: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndInterval_not_rigid
-- two-closed-rays-and-interval: sigma-locally-compact = true
example : SigmaCompactSpace TopologyByExample.ClosedRealRaySums.Space ∧ WeaklyLocallyCompactSpace TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.sigmaLocallyCompact_space
-- two-closed-rays-and-interval: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedRealRaySums.Space) :=
    TopologyByExample.ClosedRealRaySums.not_totallyPathDisconnected_space
-- Result two-closed-rays-and-interval/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorClosureInteriorHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorClosureInteriorHomeomorph
-- Condition nonempty of two-closed-rays-and-interval
example : Nonempty TopologyByExample.ClosedRealRaySums.Space :=
    TopologyByExample.ClosedRealRaySums.nonempty_space
-- ultra-heights
noncomputable example : TopologicalSpace TopologyByExample.UltraHeights.Space := inferInstance
-- ultra-heights: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.UltraHeights.Space :=
    TopologyByExample.UltraHeights.core
-- ultra-heights: k1-space = false
example : ¬(CompactlyCoherentSpace TopologyByExample.UltraHeights.Space) :=
    TopologyByExample.UltraHeights.not_one
-- Result ultra-heights/representatives: Assigning distinct coordinates to closed families
noncomputable example := @TopologyByExample.UltraHeights.existence
assert_standard_axioms TopologyByExample.UltraHeights.existence
-- Result ultra-heights/finite-projection: Finite projections of compact sets
noncomputable example := @TopologyByExample.UltraHeights.projection_finite
assert_standard_axioms TopologyByExample.UltraHeights.projection_finite
-- Condition nonempty of ultra-heights
example : Nonempty TopologyByExample.UltraHeights.Space :=
    inferInstance
-- Condition nontrivial of ultra-heights
example : Nontrivial TopologyByExample.UltraHeights.Space :=
    inferInstance
-- ultrafilter-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCantorChain := inferInstance
-- ultrafilter-cantor-chain: baire = false
example : ¬(BaireSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_baireSpace
-- ultrafilter-cantor-chain: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.biconnectedSpace
-- ultrafilter-cantor-chain: cardinality-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.ultrafilterCantor_card
-- ultrafilter-cantor-chain: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_coherentSpace
-- ultrafilter-cantor-chain: compact = false
example : ¬(CompactSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_compactSpace
-- ultrafilter-cantor-chain: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_countableDenseHomogeneousSpace
-- ultrafilter-cantor-chain: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.countablyTightSpace
-- ultrafilter-cantor-chain: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_firstCountableTopology
-- ultrafilter-cantor-chain: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.hasCountableDispersionSet
-- ultrafilter-cantor-chain: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_hasDispersionPoint
-- ultrafilter-cantor-chain: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.UltrafilterCantorChain.not_homogeneousSpace
-- ultrafilter-cantor-chain: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_locallyCompactSpace
-- ultrafilter-cantor-chain: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.locallyRelativelyCompactSpace
-- ultrafilter-cantor-chain: paracompact = true
example : ParacompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.paracompactSpace
-- ultrafilter-cantor-chain: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.secondCategory
-- ultrafilter-cantor-chain: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_semiregularSpace
-- ultrafilter-cantor-chain: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.separableSpace
-- ultrafilter-cantor-chain: sequential = false
example : ¬(SequentialSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_sequentialSpace
-- ultrafilter-cantor-chain: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.sigmaCompactSpace
-- ultrafilter-cantor-chain: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCantorChain :=
    TopologyByExample.UltrafilterCantorChain.stronglyConnectedSpace
-- ultrafilter-cantor-chain: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UltrafilterCantorChain) :=
    TopologyByExample.MultipleLimits.ultra
-- Condition nonempty of ultrafilter-cantor-chain
example : Nonempty TopologyByExample.UltrafilterCantorChain :=
    inferInstance
-- Condition nontrivial of ultrafilter-cantor-chain
example : Nontrivial TopologyByExample.UltrafilterCantorChain :=
    inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin := inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_continuum
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_ccc
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_lindelofSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: regular = false
example : ¬(RegularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_regularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_semiregularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-irregular-lattice-rudin: urysohn = true
example : T25Space TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin.t25Space
-- Condition nonempty of ultrafilter-corkscrew-tree-irregular-lattice-rudin
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-irregular-lattice-rudin
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin :=
    inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin := inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_continuum
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_ccc
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_lindelofSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_semiregularSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohnRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: t2 = true
example : T2Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.t2Space
-- ultrafilter-corkscrew-tree-non-urysohn-rudin: urysohn = false
example : ¬(T25Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin.not_t25Space
-- Condition nonempty of ultrafilter-corkscrew-tree-non-urysohn-rudin
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-non-urysohn-rudin
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin :=
    inferInstance
-- uncountable-petal-bouquet
noncomputable example : TopologicalSpace TopologyByExample.UncountablePetalBouquet := inferInstance
-- uncountable-petal-bouquet: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.injectivelyPathConnectedSpace
-- uncountable-petal-bouquet: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.UncountablePetalBouquet ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_cardinalityAtMostContinuum
-- uncountable-petal-bouquet: compact = true
example : CompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.compactSpace
-- uncountable-petal-bouquet: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.completelyNormalSpace
-- uncountable-petal-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UncountablePetalBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_not_ccc
-- uncountable-petal-bouquet: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_eberleinCompact
-- uncountable-petal-bouquet: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_not_firstCountable
-- uncountable-petal-bouquet: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.uncountablePetalBouquet_not_hasCountableDispersionSet
-- uncountable-petal-bouquet: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.CompactHausdorff.uncountablePetalBouquet_hereditarilyParacompact
-- uncountable-petal-bouquet: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.locallyInjectivelyPathConnectedSpace
-- uncountable-petal-bouquet: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.UncountablePetalBouquet) :=
    TopologyByExample.UncountablePetalBouquet.not_perfectlyNormalSpace
-- uncountable-petal-bouquet: t2 = true
example : T2Space TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.t2Space
-- Condition nonempty of uncountable-petal-bouquet
example : Nonempty TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.nonempty
-- Condition nontrivial of uncountable-petal-bouquet
example : Nontrivial TopologyByExample.UncountablePetalBouquet :=
    TopologyByExample.UncountablePetalBouquet.nontrivial
-- weak-hilbert-space
noncomputable example : TopologicalSpace TopologyByExample.WeakHilbert.Space := inferInstance
-- weak-hilbert-space: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- weak-hilbert-space: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.Alpha.weakHilbert
-- weak-hilbert-space: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.injectivelyPathConnectedSpace
-- weak-hilbert-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.WeakHilbert.Space = Cardinal.continuum :=
    TopologyByExample.WeakHilbert.cardinalityContinuum
-- weak-hilbert-space: countable-k-network = true
example : TopologyByExample.CountableKNetwork TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.countableKNetwork
-- weak-hilbert-space: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.TailCleanupMainClosures.weakHilbert_countablyTightSpace
-- weak-hilbert-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.TailCleanupMainClosures.weakHilbert_not_hasCountableDispersionSet
-- weak-hilbert-space: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.CutMore.hilbert
-- weak-hilbert-space: hemicompact = true
example : TopologyByExample.CompactTests.Hemicompact TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.CompactTests.weakHilbert
-- weak-hilbert-space: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.hereditarilyLindelofSpace
-- weak-hilbert-space: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.WeakHilbert.Space, @OrderTopology TopologyByExample.WeakHilbert.Space _ o.toPreorder) :=
    TopologyByExample.WeakHilbert.not_linearlyOrderable
-- weak-hilbert-space: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.locallyInjectivelyPathConnectedSpace
-- weak-hilbert-space: monotonically-normal = false
example : ¬(TopologyByExample.MonotonicallyNormalSpace TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.WeakHilbert.not_monotoneNormal
-- weak-hilbert-space: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.vectorTopology
-- weak-hilbert-space: regular = true
example : RegularSpace TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- weak-hilbert-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.WeakHilbert.Space)) :=
    fun h ↦ h TopologyByExample.WeakHilbert.isMeagre_univ
-- weak-hilbert-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.WeakHilbert.Space :=
    TopologyByExample.WeakHilbert.separableSpace
-- weak-hilbert-space: sequential = false
example : ¬(SequentialSpace TopologyByExample.WeakHilbert.Space) :=
    TopologyByExample.WeakHilbert.not_sequentialSpace
-- weak-hilbert-space: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- weak-hilbert-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space :=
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
example : Nonempty TopologyByExample.WeakHilbert.Space :=
    inferInstance
-- Condition nontrivial of weak-hilbert-space
example : Nontrivial TopologyByExample.WeakHilbert.Space :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces10
