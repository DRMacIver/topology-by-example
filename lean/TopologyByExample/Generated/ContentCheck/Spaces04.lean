/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.StandardKhalimsky
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardStoneCofinite
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.ArrowPointRealLine
public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Spaces.BabelCubeHomotopy
public import TopologyByExample.Spaces.BabelCubeHomotopyGroups
public import TopologyByExample.Spaces.BabelCubePeano
public import TopologyByExample.Spaces.BabelCubeProperties
public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Spaces.BabelCubeUniversal
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Spaces.BrianStack
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWTwinCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteSigns
public import TopologyByExample.Spaces.CombCylinderFixedPoint
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CozeroStarTree
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HausdorffBranchSpace
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KannanGrid
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KnasterNyikosBouquet
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongOrderBounds
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatHewittStar
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RudinTree
public import TopologyByExample.Spaces.ScottCircles
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.StoneCechNaturalsCofiniteArcs
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.BingExampleGShrinking
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.ButterflyNotSigmaLocallyFiniteKNetwork
public import TopologyByExample.Theorems.ButterflySemimetrizable
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWSphereObstruction
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EndomorphismMore
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KannanLimits
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.KatetovMetacompact
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongLineMultiplication
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMoreSub
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MysiorMetacompact
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenExtensionNetworkTransfers
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTightness
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.SwingleMillerMainClosures
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 04)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces04

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- antipodal-sequences
noncomputable example : TopologicalSpace TopologyByExample.AntipodalSequences.Space := inferInstance
-- antipodal-sequences: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.abelianFundamentalGroup
-- antipodal-sequences: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.aspherical
-- antipodal-sequences: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.finiteFundamentalGroup
-- antipodal-sequences: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.path_connected
-- antipodal-sequences: second-countable = true
example : SecondCountableTopology TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.second_countable
-- antipodal-sequences: t2 = true
example : T2Space TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.hausdorff
-- antipodal-sequences: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.AntipodalSequences.Space) :=
    TopologyByExample.AntipodalSequences.not_torsionFreeFundamentalGroup
-- antipodal-sequences: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.AntipodalSequences.Space) :=
    TopologyByExample.AntipodalSequences.not_torsionFreeHomology
-- antipodal-sequences: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.AntipodalSequences.Space) :=
    TopologyByExample.AntipodalSequences.not_trivialFirstHomology
-- Result antipodal-sequences/fibres: Fibres of the sign quotient
noncomputable example := @TopologyByExample.AntipodalSequences.project_eq_iff
assert_standard_axioms TopologyByExample.AntipodalSequences.project_eq_iff
-- Result antipodal-sequences/double-covering: The sign quotient is a double covering
noncomputable example := @TopologyByExample.AntipodalSequences.quotient_covering
assert_standard_axioms TopologyByExample.AntipodalSequences.quotient_covering
-- Result antipodal-sequences/fundamental-group: The fundamental group is cyclic of order two
noncomputable example := @TopologyByExample.AntipodalSequences.fundamentalGroup
assert_standard_axioms TopologyByExample.AntipodalSequences.fundamentalGroup
-- Condition nonempty of antipodal-sequences
example : Nonempty TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.nonempty
-- Condition nontrivial of antipodal-sequences
example : Nontrivial TopologyByExample.AntipodalSequences.Space :=
    TopologyByExample.AntipodalSequences.nontrivial
-- arcless-hereditarily-decomposable-continuum
noncomputable example : TopologicalSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
-- arcless-hereditarily-decomposable-continuum: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.SineInsertionConstruction.not_biconnected
-- arcless-hereditarily-decomposable-continuum: compact = true
example : CompactSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: connected = true
example : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
-- arcless-hereditarily-decomposable-continuum: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space :=
    TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
-- arcless-hereditarily-decomposable-continuum: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
-- arcless-hereditarily-decomposable-continuum: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: second-countable = true
example : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
    TopologyByExample.SineInsertionConstruction.secondCountableTopology
-- arcless-hereditarily-decomposable-continuum: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- Result arcless-hereditarily-decomposable-continuum/arcless: Absence of arcs
noncomputable example := @TopologyByExample.SineInsertionConstruction.no_arc
assert_standard_axioms TopologyByExample.SineInsertionConstruction.no_arc
-- Result arcless-hereditarily-decomposable-continuum/decomposable: A cover by two proper subcontinua
noncomputable example := @TopologyByExample.SineInsertionConstruction.exists_decomposition
assert_standard_axioms TopologyByExample.SineInsertionConstruction.exists_decomposition
-- Result arcless-hereditarily-decomposable-continuum/hereditarily-decomposable: Hereditary decomposability
noncomputable example := @TopologyByExample.SineInsertionConstruction.hereditarilyDecomposableSpace
assert_standard_axioms TopologyByExample.SineInsertionConstruction.hereditarilyDecomposableSpace
-- Condition nonempty of arcless-hereditarily-decomposable-continuum
example : Nonempty TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- Condition nontrivial of arcless-hereditarily-decomposable-continuum
example : Nontrivial TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arrow-point-real-line
noncomputable example : TopologicalSpace TopologyByExample.ArrowPointRealLine.Space := inferInstance
-- arrow-point-real-line: compact-open-basis = true
example : PrespectralSpace TopologyByExample.ArrowPointRealLine.Space :=
    TopologyByExample.ArrowPointRealLine.prespectralSpace
-- arrow-point-real-line: contractible = true
example : ContractibleSpace TopologyByExample.ArrowPointRealLine.Space :=
    TopologyByExample.ArrowPointRealLine.contractibleSpace
-- arrow-point-real-line: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArrowPointRealLine.Space) :=
    TopologyByExample.ArrowPointRealLine.not_hasIsolatedPoint
-- arrow-point-real-line: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArrowPointRealLine.Space) :=
    TopologyByExample.ArrowPointRealLine.not_pseudocompactSpace
-- arrow-point-real-line: t0 = true
example : T0Space TopologyByExample.ArrowPointRealLine.Space :=
    TopologyByExample.ArrowPointRealLine.t0Space
-- arrow-point-real-line: t1 = false
example : ¬(T1Space TopologyByExample.ArrowPointRealLine.Space) :=
    TopologyByExample.ArrowPointRealLine.not_t1Space
-- Condition nonempty of arrow-point-real-line
example : Nonempty TopologyByExample.ArrowPointRealLine.Space :=
    inferInstance
-- Condition nontrivial of arrow-point-real-line
example : Nontrivial TopologyByExample.ArrowPointRealLine.Space :=
    inferInstance
-- bing-example-g
noncomputable example : TopologicalSpace TopologyByExample.BingExampleG.Space := inferInstance
-- bing-example-g: below-measurable = true
example : TopologyByExample.BelowMeasurable TopologyByExample.BingExampleG.Space :=
    TopologyByExample.BelowMeasurable.bing
-- bing-example-g: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.BingExampleG.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BingExampleG.not_cardinality_atMost
-- bing-example-g: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BingExampleG.closed_discrete_continuum
-- bing-example-g: collectionwise-hausdorff = false
example : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_collectionwiseHausdorff
-- bing-example-g: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleG.not_countableChainCondition
-- bing-example-g: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingSupport.g_not_tight
-- bing-example-g: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_extremallyDisconnected
-- bing-example-g: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_firstCountableTopology
-- bing-example-g: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_fullyT4Space
-- bing-example-g: gdelta-points = false
example : ¬(∀ x : TopologyByExample.BingExampleG.Space, IsGδ ({x} : Set TopologyByExample.BingExampleG.Space)) :=
    TopologyByExample.BingExampleG.not_gdeltaPoints
-- bing-example-g: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_metacompactSpace
-- bing-example-g: p-space = false
example : ¬(TopologyByExample.PSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_p_space
-- bing-example-g: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_perfectlyNormalSpace
-- bing-example-g: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingSupport.g_not_radial
-- bing-example-g: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingExampleG.not_sequentiallyDiscreteSpace
-- bing-example-g: shrinking = true
example : TopologyByExample.ShrinkingSpace TopologyByExample.BingExampleG.Space :=
    TopologyByExample.BingExampleG.shrinkingSpace
-- bing-example-g: ultranormal = true
example : TopologyByExample.UltranormalSpace TopologyByExample.BingExampleG.Space :=
    TopologyByExample.BingExampleG.ultranormal
-- bing-example-g: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
-- bing-example-g: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- Result bing-example-g/compatible-cylinders: Infinitely many assigned cylinders have a common point
noncomputable example := @TopologyByExample.BingExampleG.infinite_cylinders
assert_standard_axioms TopologyByExample.BingExampleG.infinite_cylinders
-- Condition nonempty of bing-example-g
example : Nonempty TopologyByExample.BingExampleG.Space :=
    inferInstance
-- Condition nontrivial of bing-example-g
example : Nontrivial TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-h-arc-space
noncomputable example : TopologicalSpace TopologyByExample.BingHArcSpace := inferInstance
-- bing-h-arc-space: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.BingHArcSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_cardinality_atMost
-- bing-h-arc-space: connected = true
example : PreconnectedSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.preconnectedSpace
-- bing-h-arc-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BingHArcSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_countableChainCondition
-- bing-h-arc-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingSupport.arc_not_tight
-- bing-h-arc-space: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_fullyT4Space
-- bing-h-arc-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_hasCountableDispersionSet
-- bing-h-arc-space: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
-- bing-h-arc-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_metacompactSpace
-- bing-h-arc-space: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingHArcSpace.not_paracompactSpace
-- bing-h-arc-space: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.perfectlyNormalSpace
-- bing-h-arc-space: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingSupport.arc_not_radial
-- bing-h-arc-space: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.secondCategory
-- bing-h-arc-space: t2 = true
example : T2Space TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.t2Space
-- Condition nonempty of bing-h-arc-space
example : Nonempty TopologyByExample.BingHArcSpace :=
    inferInstance
-- Condition nontrivial of bing-h-arc-space
example : Nontrivial TopologyByExample.BingHArcSpace :=
    inferInstance
-- brian-stack
noncomputable example : TopologicalSpace TopologyByExample.BrianStack.Space := inferInstance
-- brian-stack: cardinality-c = true
example : Cardinal.mk TopologyByExample.BrianStack.Space = Cardinal.continuum :=
    TopologyByExample.BrianStack.cardinality
-- brian-stack: first-countable = true
example : FirstCountableTopology TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.first_countable
-- brian-stack: lindelof = true
example : LindelofSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.lindelof
-- brian-stack: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BrianStack.Space) :=
    TopologyByExample.BrianStack.not_pseudocompact
-- brian-stack: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.scattered
-- brian-stack: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.submetrizable
-- Condition nonempty of brian-stack
example : Nonempty TopologyByExample.BrianStack.Space :=
    inferInstance
-- Condition nontrivial of brian-stack
example : Nontrivial TopologyByExample.BrianStack.Space :=
    inferInstance
-- butterfly-space
noncomputable example : TopologicalSpace TopologyByExample.Butterfly := inferInstance
-- butterfly-space: baire = true
example : BaireSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.baireSpace
-- butterfly-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Butterfly = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.butterfly
-- butterfly-space: countable-network = true
example : TopologyByExample.CountableNetwork TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.countableNetwork
-- butterfly-space: first-countable = true
example : FirstCountableTopology TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.firstCountableTopology
-- butterfly-space: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_fixedPointProperty
-- butterfly-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Butterfly) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.butterfly_not_hasCountableDispersionSet
-- butterfly-space: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.hereditarilyLindelofSpace
-- butterfly-space: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.locallyInjectivelyPathConnectedSpace
-- butterfly-space: monotonically-normal = true
example : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Butterfly :=
    TopologyByExample.SatV2.monotonicallyNormal_butterfly
-- butterfly-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.pathPreconnectedSpace
-- butterfly-space: regular = true
example : RegularSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.regularSpace
-- butterfly-space: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_secondCountableTopology
-- butterfly-space: semimetrizable = true
example : TopologyByExample.Develop.Semi TopologyByExample.Butterfly :=
    TopologyByExample.SatV2.semi_butterfly
-- butterfly-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.separableSpace
-- butterfly-space: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.sigmaCompactSpace
-- butterfly-space: sigma-locally-finite-k-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Butterfly) :=
    TopologyByExample.SatW1.not_sigmaLocallyFiniteKNetwork_butterfly
-- butterfly-space: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.Butterfly) :=
    TopologyByExample.HomotopyMore.butterfly
-- butterfly-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.submetrizableSpace
-- butterfly-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
-- Result butterfly-space/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.Butterfly.continuous_toPlane
assert_standard_axioms TopologyByExample.Butterfly.continuous_toPlane
-- Result butterfly-space/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.Butterfly.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.Butterfly.isOpenEmbedding_ofUpper
-- Result butterfly-space/axis-real-line: The axis is a closed copy of the real line
noncomputable example := @TopologyByExample.Butterfly.isClosedEmbedding_axisPt
assert_standard_axioms TopologyByExample.Butterfly.isClosedEmbedding_axisPt
-- Result butterfly-space/bow-ties-path-connected: The bow-ties are path connected
noncomputable example := @TopologyByExample.Butterfly.isPathConnected_insert_wings
assert_standard_axioms TopologyByExample.Butterfly.isPathConnected_insert_wings
-- Condition nonempty of butterfly-space
example : Nonempty TopologyByExample.Butterfly :=
    inferInstance
-- ch-compact-s-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) := inferInstance
-- ch-compact-s-space: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.CHCompactSSpace.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.chCompactSSpace_cardinalityContinuum required_pos_ch
-- ch-compact-s-space: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.compactSpace
-- ch-compact-s-space: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_completelyNormalSpace
-- ch-compact-s-space: connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_preconnectedSpace
-- ch-compact-s-space: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.firstCountableTopology
-- ch-compact-s-space: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.hereditarilySeparableSpace
-- ch-compact-s-space: scattered = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_scatteredSpace
-- ch-compact-s-space: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.t2Space
-- ch-compact-s-space: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.zeroDimensionalSpace
-- Condition nonempty of ch-compact-s-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.nonempty
-- Condition nontrivial of ch-compact-s-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.nontrivial
-- circle-cross-tailed-figure-eight-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PLoops := inferInstance
-- circle-cross-tailed-figure-eight-paired-cylinders: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.abelian
-- circle-cross-tailed-figure-eight-paired-cylinders: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.asph
-- circle-cross-tailed-figure-eight-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.compact
-- circle-cross-tailed-figure-eight-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.connected
-- circle-cross-tailed-figure-eight-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.cw
-- circle-cross-tailed-figure-eight-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.euler
-- circle-cross-tailed-figure-eight-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.orbits
-- circle-cross-tailed-figure-eight-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.hfpp
-- circle-cross-tailed-figure-eight-paired-cylinders: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.torsion
-- circle-cross-tailed-figure-eight-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.hom
-- circle-cross-tailed-figure-eight-paired-cylinders: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-paired-cylinders
example : Nonempty TopologyByExample.Wild.PLoops :=
    inferInstance
-- co-punctured-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) := inferInstance
-- co-punctured-fedorchuk: biconnected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_biconnectedSpace required_pos_diamond
-- co-punctured-fedorchuk: cardinality-at-most-2-to-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.PuncturedFedorchuk.coCardinalityAtMostPowerContinuum required_pos_diamond
-- co-punctured-fedorchuk: cardinality-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.coNot_cardinality_continuum required_pos_diamond
-- co-punctured-fedorchuk: cardinality-less-than-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.coNot_cardinality_less_than_continuum required_pos_diamond
-- co-punctured-fedorchuk: coherent = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCoherentSpace required_pos_diamond
-- co-punctured-fedorchuk: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCompactSpace required_pos_diamond
-- co-punctured-fedorchuk: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace required_pos_diamond
-- co-punctured-fedorchuk: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_hasCountableDispersionSet required_pos_diamond
-- co-punctured-fedorchuk: hyperconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coPreirreducibleSpace required_pos_diamond
-- co-punctured-fedorchuk: kc-space = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_kcSpace required_pos_diamond
-- co-punctured-fedorchuk: locally-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace required_pos_diamond
-- co-punctured-fedorchuk: second-category = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_isMeagre_univ required_pos_diamond
-- co-punctured-fedorchuk: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coSeparableSpace required_pos_diamond
-- co-punctured-fedorchuk: sequentially-discrete = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace required_pos_diamond
-- co-weak-p-point-deletion
noncomputable example : TopologicalSpace TopologyByExample.CoWeakPPointDeletion := inferInstance
-- co-weak-p-point-deletion: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_biconnectedSpace
-- co-weak-p-point-deletion: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CoWeakPPointDeletion ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.cardinality_at_most_2_to_c
-- co-weak-p-point-deletion: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.CoWeakPPointDeletion = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_cardinality_c
-- co-weak-p-point-deletion: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CoWeakPPointDeletion < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_cardinality_less_than_continuum
-- co-weak-p-point-deletion: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.coherentSpace
-- co-weak-p-point-deletion: compact = true
example : CompactSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.compactSpace
-- co-weak-p-point-deletion: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
-- co-weak-p-point-deletion: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_hasCountableDispersionSet
-- co-weak-p-point-deletion: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.hyperconnectedSpace
-- co-weak-p-point-deletion: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.CoWeakPPointDeletion.not_kcSpace
-- co-weak-p-point-deletion: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
-- co-weak-p-point-deletion: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.secondCategory
-- co-weak-p-point-deletion: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_separableSpace
-- co-weak-p-point-deletion: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
-- cocountable-copies-circle
noncomputable example : TopologicalSpace (TopologyByExample.CocountableCopies (Circle)) := inferInstance
-- Condition nonempty of cocountable-copies-circle
example : Nonempty (TopologyByExample.CocountableCopies (Circle)) :=
    inferInstance
-- cofinite-point-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) := inferInstance
-- Condition nonempty of cofinite-point-cofinite-left-ray-rationals
example : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
    inferInstance
-- Condition nontrivial of cofinite-point-cofinite-left-ray-rationals
example : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
    inferInstance
-- cofinite-signs
noncomputable example : TopologicalSpace TopologyByExample.CofiniteSigns.Space := inferInstance
-- cofinite-signs: countable = true
example : Countable TopologyByExample.CofiniteSigns.Space :=
    inferInstance
-- cofinite-signs: finite = false
example : ¬(Finite TopologyByExample.CofiniteSigns.Space) :=
    TopologyByExample.CofiniteSigns.notFinite
-- cofinite-signs: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteSigns.Space :=
    TopologyByExample.CofiniteSigns.hyperconnected
-- cofinite-signs: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteSigns.Space :=
    TopologyByExample.CofiniteSigns.noetherian
-- cofinite-signs: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CofiniteSigns.Space) :=
    TopologyByExample.CofiniteSigns.not_torsionFreeHomology
-- Result cofinite-signs/inclusion: The antipodal quotient embeds as a union of path components
noncomputable example := @TopologyByExample.CofiniteSigns.inclusion
assert_standard_axioms TopologyByExample.CofiniteSigns.inclusion
-- Condition nonempty of cofinite-signs
example : Nonempty TopologyByExample.CofiniteSigns.Space :=
    inferInstance
-- Condition nontrivial of cofinite-signs
example : Nontrivial TopologyByExample.CofiniteSigns.Space :=
    inferInstance
-- cone-kunen-line
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) := inferInstance
-- cone-kunen-line: arc-connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.injectivelyPathConnectedSpace
-- cone-kunen-line: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ConeKunenLine.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ConeKunenLine.cardinalityAtMostContinuum
-- cone-kunen-line: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.compactSpace
-- cone-kunen-line: completely-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.completelyNormalSpace
-- cone-kunen-line: connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.preconnectedSpace
-- cone-kunen-line: first-countable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.ConeKunenLine.not_firstCountableTopology
-- cone-kunen-line: frechet-urysohn = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.frechetUrysohnSpace
-- cone-kunen-line: has-countable-dispersion-set = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.not_hasCountableDispersionSet
-- cone-kunen-line: hereditarily-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.ConeKunenLine.not_hereditarilyParacompactSpace
-- cone-kunen-line: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.hereditarilySeparableSpace
-- cone-kunen-line: locally-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.not_locallyConnectedSpace
-- cone-kunen-line: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.t2Space
-- cone-kunen-line: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.weightAtMostContinuum
-- Condition nonempty of cone-kunen-line
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.nonempty
-- Condition nontrivial of cone-kunen-line
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.nontrivial
-- connected-babel-cube
noncomputable example : TopologicalSpace TopologyByExample.ConnectedBabelCube := inferInstance
-- connected-babel-cube: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ConnectedBabelCube :=
    TopologyByExample.ConnectedBabelCube.arcConnectedSpace
-- connected-babel-cube: door = false
example : ¬(TopologyByExample.DoorSpace TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_doorSpace
-- connected-babel-cube: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_fixedPointProperty
-- connected-babel-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_hasCountableDispersionSet
-- connected-babel-cube: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.ConnectedBabelCube :=
    TopologyByExample.ConnectedBabelCube.locallyArcConnectedSpace
-- connected-babel-cube: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_rigidSpace
-- connected-babel-cube: second-countable = true
example : SecondCountableTopology TopologyByExample.ConnectedBabelCube :=
    TopologyByExample.ConnectedBabelCube.secondCountableTopology
-- connected-babel-cube: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ConnectedBabelCube)) :=
    TopologyByExample.ConnectedBabelCube.not_semiSimple
-- connected-babel-cube: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_semiregularSpace
-- connected-babel-cube: spectral = true
example : SpectralSpace TopologyByExample.ConnectedBabelCube :=
    TopologyByExample.ConnectedBabelCube.spectralSpace
-- connected-babel-cube: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.ConnectedBabelCube :=
    TopologyByExample.ConnectedBabelCube.stronglyConnectedSpace
-- connected-babel-cube: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.ConnectedBabelCube) :=
    TopologyByExample.ConnectedBabelCube.not_tdSpace
-- Result connected-babel-cube/maps-to-t1-spaces: Every map to a T₁ space is constant
noncomputable example := @TopologyByExample.ConnectedBabelCube.eq_of_t1Space
assert_standard_axioms TopologyByExample.ConnectedBabelCube.eq_of_t1Space
-- Result connected-babel-cube/finite-retracts: Every nonempty connected finite T₀ space is a retract
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_retract
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_retract
-- Result connected-babel-cube/universal-embedding: The subspaces are the second-countable T₀ spaces
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_isEmbedding_iff
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_isEmbedding_iff
-- Result connected-babel-cube/interval-image: A continuous image of the unit interval
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_surjective_path
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_surjective_path
-- Result connected-babel-cube/product-with-finite-spaces: Absorbing countable products of connected finite T₀ spaces
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_homeomorph_prod
-- Result connected-babel-cube/power: The connected Babel cube is homeomorphic to its countable power
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_homeomorph_pi_nat
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_homeomorph_pi_nat
-- Result connected-babel-cube/open-copies: Every point has a base of open copies of the cube
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_open_homeomorph
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_open_homeomorph
-- Result connected-babel-cube/fundamental-group: The fundamental group is the product of those of the factors
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv
-- Result connected-babel-cube/local-loops: Small loops are trivial in the limit
noncomputable example := @TopologyByExample.ConnectedBabelCube.iInf_imageSubgroup_eq_bot
assert_standard_axioms TopologyByExample.ConnectedBabelCube.iInf_imageSubgroup_eq_bot
-- Result connected-babel-cube/local-direct-factor: Loops near a point contain a cofinite factor of the fundamental group
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_directFactor_le_imageSubgroup
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_directFactor_le_imageSubgroup
-- Result connected-babel-cube/fundamental-group-normal-form: The fundamental group is a product of all finitely presented groups
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv_pi_prod_of_isFinitelyPresented
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv_pi_prod_of_isFinitelyPresented
-- Result connected-babel-cube/homotopy-groups: The homotopy groups are the products of those of the factors
noncomputable example := @TopologyByExample.ConnectedBabelCube.nonempty_homotopyGroup_mulEquiv
assert_standard_axioms TopologyByExample.ConnectedBabelCube.nonempty_homotopyGroup_mulEquiv
-- Result connected-babel-cube/homotopy-group-factors: Homotopy groups of the factors are those of finite polyhedra
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_homotopyGroup_mulEquiv_realization
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_homotopyGroup_mulEquiv_realization
-- Result connected-babel-cube/homotopy-group-realisations: Homotopy groups of finite polyhedra occur as those of infinitely many factors
noncomputable example := @TopologyByExample.ConnectedBabelCube.infinite_setOf_homotopyGroup_mulEquiv_realization_at
assert_standard_axioms TopologyByExample.ConnectedBabelCube.infinite_setOf_homotopyGroup_mulEquiv_realization_at
-- Result connected-babel-cube/embedded-arcs: Which points are joined by embedded arcs
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_isEmbedding_path_iff
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_isEmbedding_path_iff
-- Result connected-babel-cube/td-points: The $T_D$ points
noncomputable example := @TopologyByExample.ConnectedBabelCube.isLocallyClosed_singleton_iff
assert_standard_axioms TopologyByExample.ConnectedBabelCube.isLocallyClosed_singleton_iff
-- Result connected-babel-cube/embeds-babel-cube: The Babel cube embeds in the connected Babel cube
noncomputable example := @TopologyByExample.ConnectedBabelCube.exists_isEmbedding_babelCube
assert_standard_axioms TopologyByExample.ConnectedBabelCube.exists_isEmbedding_babelCube
-- Condition nonempty of connected-babel-cube
example : Nonempty TopologyByExample.ConnectedBabelCube :=
    inferInstance
-- figure-eight-cross-three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := inferInstance
-- figure-eight-cross-three-sphere-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.nonabelian
-- figure-eight-cross-three-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.asph
-- figure-eight-cross-three-sphere-stick: compact = true
example : CompactSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.compact
-- figure-eight-cross-three-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.connected
-- figure-eight-cross-three-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.cw
-- figure-eight-cross-three-sphere-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.euler
-- figure-eight-cross-three-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.orbits
-- figure-eight-cross-three-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.noFpp
-- figure-eight-cross-three-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.hfpp
-- figure-eight-cross-three-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.nonhomogeneous
-- figure-eight-cross-three-sphere-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.torsion
-- figure-eight-cross-three-sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.homology
-- figure-eight-cross-three-sphere-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.first
-- Condition nonempty of figure-eight-cross-three-sphere-stick
example : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    inferInstance
-- finite-support-extension-cocountable-reals
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.CocountableReals := inferInstance
-- finite-support-extension-cocountable-reals: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- finite-support-extension-cocountable-reals: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FiniteSupportExtension.CocountableReals) :=
    TopologyByExample.FiniteSupportExtension.CocountableReals.not_countablyTightSpace
-- finite-support-extension-cocountable-reals: p-space = true
example : TopologyByExample.PSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    TopologyByExample.FiniteSupportExtension.CocountableReals.pSpace
-- finite-support-extension-cocountable-reals: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- Condition nonempty of finite-support-extension-cocountable-reals
example : Nonempty TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- Condition nontrivial of finite-support-extension-cocountable-reals
example : Nontrivial TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- finite-support-extension-real-projective-plane
noncomputable example : TopologicalSpace (TopologyByExample.FiniteSupportExtension (TopologyByExample.RealProjectivePlane)) := inferInstance
-- Condition nonempty of finite-support-extension-real-projective-plane
example : Nonempty (TopologyByExample.FiniteSupportExtension (TopologyByExample.RealProjectivePlane)) :=
    inferInstance
-- fort-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.FortTwoToC.Space := inferInstance
-- fort-two-to-c: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
-- fort-two-to-c: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.FortTwoToC.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.FortTwoToC.cardinality
-- fort-two-to-c: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.fortTwoToC_cardinalityAtMostTwoToC
-- fort-two-to-c: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.eberleinCompactSpace
-- fort-two-to-c: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
-- fort-two-to-c: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.scatteredSpace
-- fort-two-to-c: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) :=
    TopologyByExample.FortTwoToC.not_weightAtMostContinuum
-- Condition nonempty of fort-two-to-c
example : Nonempty TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.nonempty
-- Condition nontrivial of fort-two-to-c
example : Nontrivial TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.nontrivial
-- free-ultrafilter-topology
noncomputable example : TopologicalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
-- free-ultrafilter-topology: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
-- free-ultrafilter-topology: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.biconnectedSpace
-- free-ultrafilter-topology: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_closedRetracts
-- free-ultrafilter-topology: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
-- free-ultrafilter-topology: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.SatX3.not_countablePiWeight_hyperfilter
-- free-ultrafilter-topology: countable = true
example : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    inferInstance
-- free-ultrafilter-topology: door = true
example : TopologyByExample.DoorSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.doorSpace
-- free-ultrafilter-topology: fixed-point-property = true
example : TopologyByExample.FixedPointProperty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.fixedPointProperty
-- free-ultrafilter-topology: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite
-- free-ultrafilter-topology: homogeneous = true
example : TopologyByExample.HomogeneousSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.homogeneous_hyperfilter
-- free-ultrafilter-topology: hyperconnected = true
example : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
-- free-ultrafilter-topology: sober = false
example : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
-- free-ultrafilter-topology: t1 = true
example : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
-- free-ultrafilter-topology: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
-- free-ultrafilter-topology: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.free_piCharacter))
-- Condition nonempty of free-ultrafilter-topology
example : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
-- hausdorff-branch-space
noncomputable example : TopologicalSpace TopologyByExample.HausdorffBranchSpace := inferInstance
-- hausdorff-branch-space: hereditarily-lindelof = false
example : ¬(HereditarilyLindelofSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_hereditarilyLindelofSpace
-- hausdorff-branch-space: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: lindelof = false
example : ¬(LindelofSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_lindelofSpace
-- hausdorff-branch-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_metacompactSpace
-- hausdorff-branch-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- homogeneous-block-tree
noncomputable example : TopologicalSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) := inferInstance
-- homogeneous-block-tree: countably-infinite = true
example : Cardinal.mk (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) = Cardinal.aleph0 :=
    TopologyByExample.BlockTrees.countable_card
-- homogeneous-block-tree: cut-point-space = true
example : TopologyByExample.CutPointSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) :=
    TopologyByExample.BlockTrees.cut
-- homogeneous-block-tree: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same)) :=
    TopologyByExample.BlockTrees.not_sequence
-- homogeneous-block-tree: t1 = true
example : T1Space (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) :=
    inferInstance
-- homogeneous-block-tree: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) :=
    TopologyByExample.BlockTrees.unique
-- Condition nonempty of homogeneous-block-tree
example : Nonempty (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) :=
    inferInstance
-- Condition nontrivial of homogeneous-block-tree
example : Nontrivial (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.same) :=
    inferInstance
-- indiscrete-pair-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-pair-open-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.openExtensionPair_biconnected
-- indiscrete-pair-open-extension: countable = true
example : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.openExtensionPair_countable
-- indiscrete-pair-open-extension: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
    TopologyByExample.IsolatedMore.extension
-- Condition nonempty of indiscrete-pair-open-extension
example : Nonempty (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    inferInstance
-- initial-ordinal-successor-two-to-c
noncomputable example : TopologicalSpace (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) := inferInstance
-- initial-ordinal-successor-two-to-c: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.InitialOrdinal.above
-- initial-ordinal-successor-two-to-c: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) :=
    TopologyByExample.InitialOrdinal.ordinal
-- Condition nonempty of initial-ordinal-successor-two-to-c
example : Nonempty (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) :=
    TopologyByExample.InitialOrdinal.successor_nonempty
-- interlaced-intervals-plus-baire-and-point
noncomputable example : TopologicalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) := inferInstance
-- interlaced-intervals-plus-baire-and-point: linearly-orderable = false
example : ¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder) :=
    TopologyByExample.PolishInterlace.not_orderable_point
-- irregular-lattice
noncomputable example : TopologicalSpace TopologyByExample.IrregularLattice := inferInstance
-- irregular-lattice: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrregularLattice :=
    TopologyByExample.LocalOrder.irregular
-- irregular-lattice: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_pseudocompactSpace
-- irregular-lattice: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice :=
    TopologyByExample.IrregularLattice.instScatteredSpace
-- irregular-lattice: second-countable = true
example : SecondCountableTopology TopologyByExample.IrregularLattice :=
    inferInstance
-- irregular-lattice: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_semiregularSpace
-- irregular-lattice: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.IrregularLattice :=
    inferInstance
-- Condition nonempty of irregular-lattice
example : Nonempty TopologyByExample.IrregularLattice :=
    ⟨TopologyByExample.IrregularLattice.corner⟩
-- kannan-grid
noncomputable example : TopologicalSpace TopologyByExample.KannanGrid.Space := inferInstance
-- kannan-grid: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.KannanGrid.Space :=
    TopologyByExample.KannanGrid.countableMaps
-- kannan-grid: t2 = true
example : T2Space TopologyByExample.KannanGrid.Space :=
    inferInstance
-- kannan-grid: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.KannanGrid.Space) :=
    TopologyByExample.KannanGrid.not_torsion
-- Result kannan-grid/self-maps: Continuous self-maps of the grid
noncomputable example := @TopologyByExample.KannanGrid.continuous_iff
assert_standard_axioms TopologyByExample.KannanGrid.continuous_iff
-- Condition nonempty of kannan-grid
example : Nonempty TopologyByExample.KannanGrid.Space :=
    inferInstance
-- Condition nontrivial of kannan-grid
example : Nontrivial TopologyByExample.KannanGrid.Space :=
    inferInstance
-- kannan-limits
noncomputable example : TopologicalSpace TopologyByExample.KannanLimits.Space := inferInstance
-- kannan-limits: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.KannanLimits.Space :=
    TopologyByExample.KannanLimits.countableMaps
-- kannan-limits: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.KannanLimits.Space) :=
    TopologyByExample.KannanLimits.not_finiteDimensional
-- kannan-limits: t1 = true
example : T1Space TopologyByExample.KannanLimits.Space :=
    inferInstance
-- Condition nonempty of kannan-limits
example : Nonempty TopologyByExample.KannanLimits.Space :=
    inferInstance
-- Condition nontrivial of kannan-limits
example : Nontrivial TopologyByExample.KannanLimits.Space :=
    inferInstance
-- katetov-subspace
noncomputable example : TopologicalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := inferInstance
-- katetov-subspace: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.katetovSubspace_anticompactSpace
-- katetov-subspace: cardinality-c = true
example : Cardinal.mk (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) = Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.katetov (Filter.hyperfilter ℕ) Filter.hyperfilter_le_cofinite
-- katetov-subspace: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KatetovSubspace.exists_closed_discrete_continuum_le_hyperfilter
-- katetov-subspace: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.CountablePiWeight.katetov
-- katetov-subspace: countable-tightness = true
example : TopologyByExample.CountablyTightSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.katetovSubspace_countablyTightSpace
-- katetov-subspace: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.countablyMetacompactSpace_hyperfilter
-- katetov-subspace: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.extremallyDisconnected_hyperfilter
-- katetov-subspace: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_pseudocompactSpace_hyperfilter
-- katetov-subspace: scattered = true
example : TopologyByExample.ScatteredSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.scatteredSpace_hyperfilter
-- katetov-subspace: separable = true
example : TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.separableSpace_hyperfilter
-- katetov-subspace: submetrizable = true
example : TopologyByExample.SubmetrizableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.submetrizable
-- katetov-subspace: totally-separated = true
example : TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.totallySeparatedSpace_hyperfilter
-- katetov-subspace: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_weaklyLocallyCompactSpace_hyperfilter
-- katetov-subspace: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.zeroDimensionalSpace_hyperfilter
-- Result katetov-subspace/points-over-reals: The point $p_r$ lies over $r$
noncomputable example := @TopologyByExample.KatetovSubspace.setOf_mem_point
assert_standard_axioms TopologyByExample.KatetovSubspace.setOf_mem_point
-- Result katetov-subspace/free-points: The points $p_r$ are free
noncomputable example := @TopologyByExample.KatetovSubspace.point_le_cofinite
assert_standard_axioms TopologyByExample.KatetovSubspace.point_le_cofinite
-- Result katetov-subspace/almost-disjoint-points: The set $E_r$ belongs to $p_t$ only for $t = r$
noncomputable example := @TopologyByExample.KatetovSubspace.range_code_mem_point_iff
assert_standard_axioms TopologyByExample.KatetovSubspace.range_code_mem_point_iff
-- Condition nonempty of katetov-subspace
example : Nonempty (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    inferInstance
-- khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyOmegaOne := inferInstance
-- khalimsky-omega-one: alexandrov = false
example : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
-- khalimsky-omega-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
-- khalimsky-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.KhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_card_le_two_pow_continuum
-- khalimsky-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_coherentSpace
-- khalimsky-omega-one: compact-open-basis = true
example : PrespectralSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_prespectralSpace
-- khalimsky-omega-one: compact = true
example : CompactSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
-- khalimsky-omega-one: connected = true
example : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
-- khalimsky-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KhalimskyOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_ccc
-- khalimsky-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_countablyTightSpace
-- khalimsky-omega-one: countable = false
example : ¬(Countable TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_countable
-- khalimsky-omega-one: countably-compact = true
example : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
-- khalimsky-omega-one: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.hasClosedPoint
-- khalimsky-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_hasCountableDispersionSet
-- khalimsky-omega-one: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
-- khalimsky-omega-one: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_noetherianSpace
-- khalimsky-omega-one: normal = false
example : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_normalSpace
-- khalimsky-omega-one: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
-- khalimsky-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.scatteredSpace
-- khalimsky-omega-one: scott = false
example : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_scottTopologySpace
-- khalimsky-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_semiregularSpace
-- khalimsky-omega-one: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_soberSpace
-- khalimsky-omega-one: t-d = true
example : TopologyByExample.TDSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_tdSpace
-- khalimsky-omega-one: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
-- khalimsky-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.KhalimskyOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_khalimsky
-- khalimsky-omega-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_khalimsky.trans Cardinal.aleph_one_le_continuum)
-- khalimsky-omega-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.KhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_khalimsky))
-- Condition nonempty of khalimsky-omega-one
example : Nonempty TopologyByExample.KhalimskyOmegaOne :=
    inferInstance
-- Condition nontrivial of khalimsky-omega-one
example : Nontrivial TopologyByExample.KhalimskyOmegaOne :=
    inferInstance
-- knaster-nyikos-bouquet
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) := inferInstance
-- knaster-nyikos-bouquet: baire = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : BaireSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-nyikos-bouquet: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.nyikos_card required_pos_diamond
-- knaster-nyikos-bouquet: closed-discrete-continuum = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ s : Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete (TopologyByExample.NyikosDowker.cardinal_space_continuum required_pos_diamond).ge
-- knaster-nyikos-bouquet: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- knaster-nyikos-bouquet: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.nyikos_un required_pos_diamond; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-nyikos-bouquet: countable-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountableDimensionalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-nyikos-bouquet: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)) :=
    by exact TopologyByExample.KnasterNyikosBouquet.not_countablyMetacompactSpace required_pos_diamond
-- knaster-nyikos-bouquet: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.first
-- knaster-nyikos-bouquet: has-dispersion-point = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    by exact TopologyByExample.KnasterNyikosBouquet.hasDispersionPoint required_pos_diamond
-- knaster-nyikos-bouquet: has-nontrivial-convergent-sequence = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-nyikos-bouquet: second-category = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.knasterNyikosBouquet_not_isMeagre_univ required_pos_diamond
-- knaster-nyikos-bouquet: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- Condition nonempty of knaster-nyikos-bouquet
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of knaster-nyikos-bouquet
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- knaster-omega-one-plus-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet := inferInstance
-- knaster-omega-one-plus-one-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-plus-one-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterOmegaOnePlusOneBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.closed_card
-- knaster-omega-one-plus-one-bouquet: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.completelyNormalSpace
-- knaster-omega-one-plus-one-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOnePlusOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-plus-one-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-plus-one-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-plus-one-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.BouquetClassical.closed_not_tight
-- knaster-omega-one-plus-one-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.hasDispersionPoint
-- knaster-omega-one-plus-one-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-plus-one-bouquet: lindelof = false
example : ¬(LindelofSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_lindelofSpace
-- knaster-omega-one-plus-one-bouquet: paracompact = true
example : ParacompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.paracompactSpace
-- knaster-omega-one-plus-one-bouquet: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.not_perfectlyNormalSpace
-- knaster-omega-one-plus-one-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.BouquetClassical.closed_not_radial
-- knaster-omega-one-plus-one-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_isMeagre_univ
-- knaster-omega-one-plus-one-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_sequentiallyDiscreteSpace
-- knaster-omega-one-plus-one-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.t2Space
-- Condition nonempty of knaster-omega-one-plus-one-bouquet
example : Nonempty TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.nonempty
-- Condition nontrivial of knaster-omega-one-plus-one-bouquet
example : Nontrivial TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.nontrivial
-- large-rigid-tree-continuum
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) := inferInstance
-- large-rigid-tree-continuum: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: cardinality-c = true
example : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ)) = Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.real_cardinality
-- large-rigid-tree-continuum: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc (ℝ)
-- large-rigid-tree-continuum: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight (ℝ)
-- large-rigid-tree-continuum: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: lindelof = false
example : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_lindelof (ℝ)
-- large-rigid-tree-continuum: perfectly-normal = true
example : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: radial = false
example : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_radial (ℝ)
-- large-rigid-tree-continuum: rigid = true
example : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ)))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre ℝ)
-- large-rigid-tree-continuum: submetrizable = true
example : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-continuum
example : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- long-line
noncomputable example : TopologicalSpace TopologyByExample.LongLine := inferInstance
-- long-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongLine = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longLine
-- long-line: compact = false
example : ¬(CompactSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_compactSpace
-- long-line: contractible = false
example : ¬(ContractibleSpace TopologyByExample.LongLine) :=
    TopologyByExample.HomotopyMore.longLine
-- long-line: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongLine.not_countableChainCondition
-- long-line: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.LongLine :=
    TopologyByExample.CozeroMore.longLine
-- long-line: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine :=
    TopologyByExample.PointGames.longLine.2
-- long-line: first-countable = true
example : FirstCountableTopology TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instFirstCountableTopology
-- long-line: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.LongLine) :=
    TopologyByExample.LongLineMultiplication.not_hspace
-- long-line: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLine) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longLine_not_hasCountableDispersionSet
-- long-line: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder :=
    TopologyByExample.LongLine.exists_linearOrder_orderTopology
-- long-line: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.locallyInjectivelyPathConnectedSpace
-- long-line: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ :=
    TopologyByExample.LocalModels.long_line
-- long-line: omega-bounded = true
example : ∀ s : Set TopologyByExample.LongLine, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLine.omegaBounded
-- long-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instPathPreconnectedSpace
-- long-line: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_perfectlyNormalSpace
-- long-line: proximal = true
example : TopologyByExample.ProximalSpace TopologyByExample.LongLine :=
    TopologyByExample.PointGames.longLine.1
-- long-line: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instSeqCompactSpace
-- long-line: weakly-contractible = true
example : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LongLine) :=
    TopologyByExample.LongLineMultiplication.weak
-- long-line: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
-- long-line: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
-- long-line: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.LongLine :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_longLine.trans Cardinal.aleph_one_le_continuum)
-- Result long-line/conditionally-complete: Bounded sets have least upper bounds
noncomputable example := @TopologyByExample.LongLine.exists_isLUB
assert_standard_axioms TopologyByExample.LongLine.exists_isLUB
-- Result long-line/countable-dense-subsets: Closed intervals have countable dense subsets
noncomputable example := @TopologyByExample.LongLine.exists_countable_dense
assert_standard_axioms TopologyByExample.LongLine.exists_countable_dense
-- Result long-line/closed-intervals-arcs: Closed intervals are copies of $[0, 1]$
noncomputable example := @TopologyByExample.LongLine.nonempty_homeomorph_Icc
assert_standard_axioms TopologyByExample.LongLine.nonempty_homeomorph_Icc
-- Result long-line/countable-sets-bounded: Countable sets are bounded on both sides
noncomputable example := @TopologyByExample.LongLine.bddAbove_bddBelow_of_countable
assert_standard_axioms TopologyByExample.LongLine.bddAbove_bddBelow_of_countable
-- Result long-line/open-long-ray-open: The points above $0$ form an open copy of the open long ray
noncomputable example := @TopologyByExample.LongLine.isOpenEmbedding_ofOpenLongRay
assert_standard_axioms TopologyByExample.LongLine.isOpenEmbedding_ofOpenLongRay
-- Condition nonempty of long-line
example : Nonempty TopologyByExample.LongLine :=
    inferInstance
-- Condition nontrivial of long-line
example : Nontrivial TopologyByExample.LongLine :=
    inferInstance
-- marked-block-tree
noncomputable example : TopologicalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) Prop) := inferInstance
-- miller-two-limit-mad-psi
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) := inferInstance
-- miller-two-limit-mad-psi: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.biconnectedSpace required_pos_ch
-- miller-two-limit-mad-psi: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.cardinality_c required_pos_ch
-- miller-two-limit-mad-psi: coherent = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_coherentSpace required_pos_ch
-- miller-two-limit-mad-psi: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.countablyMetacompactSpace required_pos_ch
-- miller-two-limit-mad-psi: countably-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_countablyParacompactSpace required_pos_ch
-- miller-two-limit-mad-psi: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.firstCountableTopology required_pos_ch
-- miller-two-limit-mad-psi: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_hasDispersionPoint required_pos_ch
-- miller-two-limit-mad-psi: lindelof = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_lindelofSpace required_pos_ch
-- miller-two-limit-mad-psi: paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_paracompactSpace required_pos_ch
-- miller-two-limit-mad-psi: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_pseudocompactSpace required_pos_ch
-- miller-two-limit-mad-psi: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.separableSpace required_pos_ch
-- miller-two-limit-mad-psi: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_stronglyConnectedSpace required_pos_ch
-- miller-two-limit-mad-psi: t2 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_t2Space required_pos_ch
-- miller-two-limit-mad-psi: weakly-locally-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_weaklyLocallyCompactSpace required_pos_ch
-- Condition nonempty of miller-two-limit-mad-psi
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.nonempty required_pos_ch
-- Condition nontrivial of miller-two-limit-mad-psi
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.nontrivial required_pos_ch
-- misra-sparse-limit
noncomputable example : TopologicalSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
-- misra-sparse-limit: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- misra-sparse-limit: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 1 of misra-sparse-limit/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 2 of misra-sparse-limit/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 1 of misra-sparse-limit/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 2 of misra-sparse-limit/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- misra-sparse-limit: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
-- misra-sparse-limit: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
-- misra-sparse-limit: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
-- misra-sparse-limit: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: p-space = true
example : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_pseudocompactSpace
-- misra-sparse-limit: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) :=
    not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
-- misra-sparse-limit: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: t2 = true
example : T2Space TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: urysohn = false
example : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_t25Space
-- Result misra-sparse-limit/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Result misra-sparse-limit/closed-stages: Closed finite-stage embeddings
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.closed_stage
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.closed_stage
-- Result misra-sparse-limit/enumeration: Enumeration of the countable limit ordinals
noncomputable example := @TopologyByExample.MisraSparse.increasing_limitEnumeration
assert_standard_axioms TopologyByExample.MisraSparse.increasing_limitEnumeration
-- Result misra-sparse-limit/nowhere-dense-stages: Nowhere dense finite stages
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.nowhere_dense_stage
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.nowhere_dense_stage
-- Result misra-sparse-limit/preconnected-stages: Preconnected subsets stay in finite stages
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.preconnected_subset_stage
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.preconnected_subset_stage
-- Result misra-sparse-limit/regular-open-refinements: Regular-open neighbourhood refinements
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.regularOpen_neighbourhood
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.regularOpen_neighbourhood
-- Result misra-sparse-limit/unbounded-map: An unbounded continuous real function
noncomputable example := @TopologyByExample.MisraSparse.EnumeratedLimit.unbounded_map
assert_standard_axioms TopologyByExample.MisraSparse.EnumeratedLimit.unbounded_map
-- Condition nonempty of misra-sparse-limit
example : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- mysior-space
noncomputable example : TopologicalSpace TopologyByExample.Mysior := inferInstance
-- mysior-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Mysior = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.mysior
-- mysior-space: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_completelyRegularSpace
-- mysior-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Mysior), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Mysior.not_countableChainCondition
-- mysior-space: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.Mysior, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Mysior.not_countableExtent
-- mysior-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_countablyParacompactSpace
-- mysior-space: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.Mysior :=
    TopologyByExample.OpenProblemSpaceProperties.mysior_finiteCantorBendixsonRank
-- mysior-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_firstCountableTopology
-- mysior-space: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.Mysior :=
    TopologyByExample.TailCleanupMainClosures.mysior_frechetUrysohnSpace
-- mysior-space: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.metacompactSpace
-- mysior-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_pseudocompactSpace
-- mysior-space: regular = true
example : RegularSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instRegularSpace
-- mysior-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instScatteredSpace
-- mysior-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_separableSpace
-- mysior-space: t1 = true
example : T1Space TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instT1Space
-- mysior-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instTotallySeparatedSpace
-- mysior-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
-- Result mysior-space/mysior-lemma: Values on the base line propagate to $\infty$
noncomputable example := @TopologyByExample.Mysior.apply_infty_mem_of_infinite
assert_standard_axioms TopologyByExample.Mysior.apply_infty_mem_of_infinite
-- Result mysior-space/functions-constant-on-base-line: Continuous real functions are constant on the base line off a countable set
noncomputable example := @TopologyByExample.Mysior.countable_setOf_apply_ne
assert_standard_axioms TopologyByExample.Mysior.countable_setOf_apply_ne
-- Result mysior-space/clopen-sets-containing-infinity: A clopen set containing $\infty$ contains all but countably many points of the base line
noncomputable example := @TopologyByExample.Mysior.countable_setOf_mk_notMem_of_isClopen
assert_standard_axioms TopologyByExample.Mysior.countable_setOf_mk_notMem_of_isClopen
-- Result mysior-space/wedges-compact: Every wedge is compact
noncomputable example := @TopologyByExample.Mysior.isCompact_wedge
assert_standard_axioms TopologyByExample.Mysior.isCompact_wedge
-- Condition nonempty of mysior-space
example : Nonempty TopologyByExample.Mysior :=
    ⟨TopologyByExample.Mysior.infty⟩
-- omega-one-tail-khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := inferInstance
-- omega-one-tail-khalimsky-omega-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
-- omega-one-tail-khalimsky-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.card_at_most_2_to_c
-- Case 1 of omega-one-tail-khalimsky-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-khalimsky-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 1 of omega-one-tail-khalimsky-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-khalimsky-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- omega-one-tail-khalimsky-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.coherent
-- omega-one-tail-khalimsky-omega-one: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
-- omega-one-tail-khalimsky-omega-one: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
-- omega-one-tail-khalimsky-omega-one: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-khalimsky-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailKhalimskyOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.not_ccc
-- omega-one-tail-khalimsky-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.not_countablyTight
-- omega-one-tail-khalimsky-omega-one: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
-- omega-one-tail-khalimsky-omega-one: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-khalimsky-omega-one: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-khalimsky-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-khalimsky-omega-one: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-khalimsky-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.locallyCompact
-- omega-one-tail-khalimsky-omega-one: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
-- omega-one-tail-khalimsky-omega-one: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
-- omega-one-tail-khalimsky-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-khalimsky-omega-one: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailKhalimskyOmegaOne, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-khalimsky-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
-- omega-one-tail-khalimsky-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-khalimsky-omega-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-khalimsky-omega-one: t0 = true
example : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
-- omega-one-tail-khalimsky-omega-one: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
-- omega-one-tail-khalimsky-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-khalimsky-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_khalimsky
-- omega-one-tail-khalimsky-omega-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_khalimsky.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-khalimsky-omega-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_tail_khalimsky))
-- omega-one-tail-khalimsky-omega-one: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-khalimsky-omega-one
example : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
-- Condition nontrivial of omega-one-tail-khalimsky-omega-one
example : Nontrivial TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nontrivial
-- opc-baire-space
noncomputable example : TopologicalSpace (OnePoint (ℕ → ℕ)) := inferInstance
-- Condition nonempty of opc-baire-space
example : Nonempty (OnePoint (ℕ → ℕ)) :=
    inferInstance
-- open-nat-hewitt-star
noncomputable example : TopologicalSpace TopologyByExample.OpenNatHewittStar := inferInstance
-- open-nat-hewitt-star: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.injectivelyPathConnectedSpace
-- open-nat-hewitt-star: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenNatHewittStar = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.mk_eq_continuum
-- open-nat-hewitt-star: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_coherentSpace
-- open-nat-hewitt-star: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_completelyNormalSpace
-- open-nat-hewitt-star: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-hewitt-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenNatHewittStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_ccc
-- open-nat-hewitt-star: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_countablyMetacompactSpace
-- open-nat-hewitt-star: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_frechetUrysohnSpace
-- open-nat-hewitt-star: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-hewitt-star: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_hasCountableDispersionSet
-- open-nat-hewitt-star: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_locallyInjectivelyPathConnectedSpace
-- open-nat-hewitt-star: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_locallyCompactSpace
-- open-nat-hewitt-star: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.locallyPathConnectedSpace
-- open-nat-hewitt-star: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_locallyRelativelyCompactSpace
-- open-nat-hewitt-star: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatHewittStar)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.isMeagre_univ
-- open-nat-hewitt-star: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_semiregularSpace
-- open-nat-hewitt-star: sequential = true
example : SequentialSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.sequentialSpace
-- open-nat-hewitt-star: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.sigmaCompactSpace
-- open-nat-hewitt-star: t0 = true
example : T0Space TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.t0Space
-- open-nat-hewitt-star: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.ultraconnectedSpace
-- open-nat-hewitt-star: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-hewitt-star
example : Nonempty TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.nonempty
-- Condition nontrivial of open-nat-hewitt-star
example : Nontrivial TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.nontrivial
-- open-orbits-infinitely-many-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point := inferInstance
-- open-orbits-infinitely-many-non-compact-open-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.not_compactOpenHomeoGroup
-- open-orbits-infinitely-many-non-compact-open-space: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.not_finitelyManyOrbitsSpace
-- open-orbits-infinitely-many-non-compact-open-space: open-orbits = true
example : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.openOrbitsSpace
-- open-orbits-infinitely-many-non-compact-open-space: t2 = true
example : T2Space TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.t2Space
-- Condition nonempty of open-orbits-infinitely-many-non-compact-open-space
example : Nonempty TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of open-orbits-infinitely-many-non-compact-open-space
example : Nontrivial TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    inferInstance
-- paired-plane
noncomputable example : TopologicalSpace TopologyByExample.PairedPlane.Space := inferInstance
-- paired-plane: connected = true
example : PreconnectedSpace TopologyByExample.PairedPlane.Space :=
    inferInstance
-- paired-plane: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.PairedPlane.Space) :=
    TopologyByExample.PairedPlane.failure
-- paired-plane: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.PairedPlane.Space) :=
    TopologyByExample.PairedPlane.no_cut
-- paired-plane: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.PairedPlane.Space :=
    inferInstance
-- paired-plane: t1 = true
example : T1Space TopologyByExample.PairedPlane.Space :=
    inferInstance
-- Condition nonempty of paired-plane
example : Nonempty TopologyByExample.PairedPlane.Space :=
    inferInstance
-- Condition nontrivial of paired-plane
example : Nontrivial TopologyByExample.PairedPlane.Space :=
    inferInstance
-- rational-sequence-topology
noncomputable example : TopologicalSpace TopologyByExample.RationalSequence := inferInstance
-- rational-sequence-topology: cardinality-c = true
example : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.rationalSequence
-- rational-sequence-topology: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
-- rational-sequence-topology: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.countablyMetacompactSpace
-- rational-sequence-topology: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.RationalSequence :=
    TopologyByExample.Develop.rationalSequence
-- rational-sequence-topology: first-countable = true
example : FirstCountableTopology TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instFirstCountableTopology
-- rational-sequence-topology: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.locallyCountable
-- rational-sequence-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.not_pseudocompactSpace
-- rational-sequence-topology: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.scatteredSpace
-- rational-sequence-topology: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.RationalSequence :=
    TopologyByExample.SeparableCompression.rational
-- rational-sequence-topology: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instSeparableSpace
-- rational-sequence-topology: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.sigmaLocallyFiniteNetwork
-- rational-sequence-topology: t2 = true
example : T2Space TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instT2Space
-- rational-sequence-topology: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instTotallySeparatedSpace
-- rational-sequence-topology: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence :=
    inferInstance
-- Result rational-sequence-topology/finer-than-euclidean: Finer than the Euclidean topology
noncomputable example := @TopologyByExample.RationalSequence.continuous_toReal
assert_standard_axioms TopologyByExample.RationalSequence.continuous_toReal
-- Result rational-sequence-topology/basic-neighbourhoods-compact: Basic neighbourhoods are compact
noncomputable example := @TopologyByExample.RationalSequence.isCompact_basicNhd
assert_standard_axioms TopologyByExample.RationalSequence.isCompact_basicNhd
-- Result rational-sequence-topology/locally-compact: Locally compact
noncomputable example := @TopologyByExample.RationalSequence.instLocallyCompactSpace
assert_standard_axioms TopologyByExample.RationalSequence.instLocallyCompactSpace
-- Result rational-sequence-topology/basic-neighbourhoods-clopen: Basic neighbourhoods are open and closed
noncomputable example := @TopologyByExample.RationalSequence.isClopen_basicNhd
assert_standard_axioms TopologyByExample.RationalSequence.isClopen_basicNhd
-- Result rational-sequence-topology/irrationals-closed-discrete: The irrationals form a closed discrete set of cardinality $\mathfrak{c}$
noncomputable example := @TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals
assert_standard_axioms TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals
-- Result rational-sequence-topology/compact-sets-finitely-many-irrationals: Compact sets contain finitely many irrationals
noncomputable example := @TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact
assert_standard_axioms TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact
-- Result rational-sequence-topology/compact-sets-covered-by-basic-neighbourhoods: Compact sets lie in finitely many basic neighbourhoods
noncomputable example := @TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact
assert_standard_axioms TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact
-- Condition nonempty of rational-sequence-topology
example : Nonempty TopologyByExample.RationalSequence :=
    inferInstance
-- rigid-compact-comb-attachment
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space := inferInstance
-- rigid-compact-comb-attachment: compact = true
example : CompactSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.compactSpace
-- rigid-compact-comb-attachment: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.isCompletelyMetrizableSpace
-- rigid-compact-comb-attachment: contractible = true
example : ContractibleSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.contractibleSpace
-- rigid-compact-comb-attachment: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty
-- rigid-compact-comb-attachment: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RigidCompactCombAttachment.Space) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.rigidCompactCombAttachment_not_hasCountableDispersionSet
-- rigid-compact-comb-attachment: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space) :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.not_locallyConnectedSpace
-- rigid-compact-comb-attachment: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.rigidSpace
-- rigid-compact-comb-attachment: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.separableSpace
-- Condition nonempty of rigid-compact-comb-attachment
example : Nonempty TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.RigidCompactCombAttachment.not_locallyConnectedSpace)
-- rsw-section-sum
noncomputable example : TopologicalSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
-- rsw-section-sum: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) :=
    TopologyByExample.FiniteRSW.not_finiteDimensional
-- rsw-section-sum: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.FiniteRSW.SumSpace :=
    TopologyByExample.FiniteRSW.sum_totallySeparated
-- Condition nonempty of rsw-section-sum
example : Nonempty TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- Condition nontrivial of rsw-section-sum
example : Nontrivial TopologyByExample.FiniteRSW.SumSpace :=
    TopologyByExample.FiniteRSW.sum_nontrivial
-- rudin-cyclic-monotonically-normal-space
noncomputable example : TopologicalSpace TopologyByExample.RudinTree := inferInstance
-- rudin-cyclic-monotonically-normal-space: monotonically-normal = true
example : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.RudinTree :=
    TopologyByExample.RudinTree.instMonotonicallyNormalSpace
-- rudin-cyclic-monotonically-normal-space: t1 = true
example : T1Space TopologyByExample.RudinTree :=
    TopologyByExample.RudinTree.instT1Space
-- sphere
noncomputable example : TopologicalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := inferInstance
-- sphere: admits-topological-group-structure = false
example : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
-- sphere: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_aspherical
-- sphere: bihomogeneous = true
example : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_bihomogeneous
-- sphere: compact = true
example : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.compactSpace
-- sphere: contractible = false
example : ¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_contractible
-- sphere: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
-- sphere: cw-complex = true
example : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_cwComplexSpace
-- sphere: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
-- sphere: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.EuclideanEmbeddable.euclidean_subspace
-- sphere: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_eulerCharacteristicZero
-- sphere: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_finiteDimensional
-- sphere: finite = false
example : ¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.Sphere.not_finite
-- sphere: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_finitelyGeneratedHomology
-- sphere: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
-- sphere: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWComplexes.sphere_not_hSpace
-- sphere: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.HomeoGroups.sphere_not_hfpp
-- sphere: linearly-orderable = false
example : ¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
-- sphere: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.locallyInjectivelyPathConnectedSpace
-- sphere: locally-n-euclidean = true
example : TopologyByExample.LocalModels.Fixed false (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.LocalModels.sphere
-- sphere: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.LocalOrder.sphere
-- sphere: metrizable = true
example : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.metrizableSpace
-- sphere: path-connected = true
example : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.pathPreconnectedSpace
-- sphere: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_rationallyAcyclic
-- sphere: rigid = false
example : ¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_rigid
-- sphere: simply-connected = true
example : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_simplyConnected
-- sphere: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
-- sphere: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.HomeoGroups.sphere_slh
-- sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_torsionFreeHomology
-- sphere: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.HomeoGroups.sphere_not_torsion
-- Result sphere/one-point-compactification: The one-point compactification of the plane
noncomputable example := @TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
assert_standard_axioms TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
-- Result sphere/two-points-connected: Removing two points leaves it connected
noncomputable example := @TopologyByExample.Sphere.isPreconnected_compl_pair
assert_standard_axioms TopologyByExample.Sphere.isPreconnected_compl_pair
-- Result sphere/not-homeomorphic-to-circle: Not homeomorphic to the circle
noncomputable example := @TopologyByExample.Sphere.isEmpty_homeomorph_circle
assert_standard_axioms TopologyByExample.Sphere.isEmpty_homeomorph_circle
-- Condition nonempty of sphere
example : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nonempty
-- Condition nontrivial of sphere
example : Nontrivial (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nontrivial
-- stationary-graph-double-quotient
noncomputable example : TopologicalSpace TopologyByExample.StationaryGraph.SpaceNotTS := inferInstance
-- stationary-graph-double-quotient: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.StationaryGraph.SpaceNotTS = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.StationaryGraphClosures.spaceNotTS_not_card_c
-- stationary-graph-double-quotient: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_countablyTightSpace
-- stationary-graph-double-quotient: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: normal = true
example : NormalSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_perfectlyNormalSpace
-- stationary-graph-double-quotient: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: t2 = true
example : T2Space TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_totallySeparatedSpace
-- Condition nonempty of stationary-graph-double-quotient
example : Nonempty TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- Condition nontrivial of stationary-graph-double-quotient
example : Nontrivial TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stone-cech-naturals-cofinite-arcs-x4
noncomputable example : TopologicalSpace TopologyByExample.BetaNCofiniteArcs := inferInstance
-- stone-cech-naturals-cofinite-arcs-x4: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.arcConnectedSpace
-- stone-cech-naturals-cofinite-arcs-x4: compact-open-basis = true
example : PrespectralSpace TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.prespectralSpace
-- stone-cech-naturals-cofinite-arcs-x4: compact = true
example : CompactSpace TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.compactSpace
-- stone-cech-naturals-cofinite-arcs-x4: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.containsBetaNat
-- stone-cech-naturals-cofinite-arcs-x4: f-space = true
example : TopologyByExample.FSpace TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.fSpace
-- stone-cech-naturals-cofinite-arcs-x4: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.locallyArcConnectedSpace
-- stone-cech-naturals-cofinite-arcs-x4: t0 = true
example : T0Space TopologyByExample.BetaNCofiniteArcs :=
    TopologyByExample.BetaNCofiniteArcs.t0Space
-- stone-cech-naturals-cofinite-arcs-x4: t1 = false
example : ¬(T1Space TopologyByExample.BetaNCofiniteArcs) :=
    TopologyByExample.BetaNCofiniteArcs.not_t1Space
-- Condition nonempty of stone-cech-naturals-cofinite-arcs-x4
example : Nonempty TopologyByExample.BetaNCofiniteArcs :=
    inferInstance
-- Condition nontrivial of stone-cech-naturals-cofinite-arcs-x4
example : Nontrivial TopologyByExample.BetaNCofiniteArcs :=
    inferInstance
-- swingle-power-global
noncomputable example : TopologicalSpace TopologyByExample.SwinglePowerGlobal := inferInstance
-- swingle-power-global: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.anticompactSpace
-- swingle-power-global: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.biconnectedSpace
-- swingle-power-global: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwinglePowerGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.cardinalityAtMostTwoToContinuum
-- swingle-power-global: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwinglePowerGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_cardinalityContinuum
-- swingle-power-global: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwinglePowerGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.countableChainCondition
-- swingle-power-global: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.countablyMetacompactSpace
-- swingle-power-global: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_countablyParacompactSpace
-- swingle-power-global: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.functionallyHausdorffSpace
-- swingle-power-global: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwinglePowerGlobal.not_hasDispersionPoint
-- swingle-power-global: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_metacompactSpace
-- swingle-power-global: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_pseudocompactSpace
-- swingle-power-global: regular = false
example : ¬(RegularSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwinglePowerGlobal.not_regularSpace
-- swingle-power-global: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwinglePowerGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_secondCategory
-- swingle-power-global: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_semiregularSpace
-- Condition nonempty of swingle-power-global
example : Nonempty TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.nonempty
-- Condition nontrivial of swingle-power-global
example : Nontrivial TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.nontrivial
-- three-open-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := inferInstance
-- three-open-rigid-dendrites: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
-- three-open-rigid-dendrites: finite-homeomorphism-group = true
example : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
-- three-open-rigid-dendrites: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
-- twin-tailed-circle
noncomputable example : TopologicalSpace TopologyByExample.TwinTailedCircle := inferInstance
-- twin-tailed-circle: compact = true
example : CompactSpace TopologyByExample.TwinTailedCircle :=
    inferInstance
-- twin-tailed-circle: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.cwComplexSpace
-- twin-tailed-circle: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.dimAtMostOneSpace
-- twin-tailed-circle: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.eulerCharacteristicZeroSpace
-- twin-tailed-circle: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle) :=
    TopologyByExample.TwinTailedCircle.not_homeomorphismFixedPointProperty
-- twin-tailed-circle: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle) :=
    TopologyByExample.TwinTailedCircle.not_homogeneousSpace
-- twin-tailed-circle: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.TwinTailedCircle :=
    inferInstance
-- Condition nonempty of twin-tailed-circle
example : Nonempty TopologyByExample.TwinTailedCircle :=
    inferInstance
-- two-chain-scott-circles
noncomputable example : TopologicalSpace TopologyByExample.ScottCircles.Point := inferInstance
-- two-chain-scott-circles: compact = true
example : CompactSpace TopologyByExample.ScottCircles.Point :=
    TopologyByExample.ScottCircles.compact
-- two-chain-scott-circles: countable = true
example : Countable TopologyByExample.ScottCircles.Point :=
    inferInstance
-- two-chain-scott-circles: d-space = true
example : TopologyByExample.DSpace TopologyByExample.ScottCircles.Point :=
    inferInstance
-- two-chain-scott-circles: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.ScottCircles.Point :=
    TopologyByExample.ScottCircles.pathConnected
-- two-chain-scott-circles: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.ScottCircles.Point :=
    inferInstance
-- two-chain-scott-circles: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ScottCircles.Point)) :=
    TopologyByExample.ScottCircles.not_semiSimple
-- Result two-chain-scott-circles/retracts: Four-point circles as retracts
noncomputable example := @TopologyByExample.ScottCircles.circle_retract
assert_standard_axioms TopologyByExample.ScottCircles.circle_retract
-- Condition nonempty of two-chain-scott-circles
example : Nonempty TopologyByExample.ScottCircles.Point :=
    inferInstance
-- Condition nontrivial of two-chain-scott-circles
example : Nontrivial TopologyByExample.ScottCircles.Point :=
    inferInstance
-- two-closed-rays-interval-and-point
noncomputable example : TopologicalSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit) := inferInstance
-- two-closed-rays-interval-and-point: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysIntervalAndPoint_not_countableDenseHomogeneous
-- two-closed-rays-interval-and-point: linearly-orderable = true
example : ∃ o : LinearOrder (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit), @OrderTopology (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysIntervalAndPoint_linearlyOrderable
-- Result two-closed-rays-interval-and-point/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
-- two-limit-lattice
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitLattice := inferInstance
-- two-limit-lattice: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.TwoLimitLattice.not_closedRetracts
-- two-limit-lattice: compact = true
example : CompactSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.compactSpace
-- two-limit-lattice: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.CozeroMore.lattice
-- two-limit-lattice: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.LocalMore.lattice
-- two-limit-lattice: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.LocalMore.lattice_metric
-- two-limit-lattice: normal = false
example : ¬(NormalSpace TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.TwoLimitLattice.not_normalSpace
-- two-limit-lattice: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.scatteredSpace
-- two-limit-lattice: second-countable = true
example : SecondCountableTopology TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.secondCountableTopology
-- two-limit-lattice: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.semiregularSpace
-- two-limit-lattice: t1 = true
example : T1Space TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.t1Space
-- Result two-limit-lattice/limit-neighbourhoods-meet: Neighbourhoods of the two limits meet
noncomputable example := @TopologyByExample.TwoLimitLattice.nonempty_inter
assert_standard_axioms TopologyByExample.TwoLimitLattice.nonempty_inter
-- Result two-limit-lattice/diagonal-converges-to-both-limits: The diagonal converges to both limits
noncomputable example := @TopologyByExample.TwoLimitLattice.tendsto_diag
assert_standard_axioms TopologyByExample.TwoLimitLattice.tendsto_diag
-- Condition nonempty of two-limit-lattice
example : Nonempty TopologyByExample.TwoLimitLattice :=
    inferInstance
-- ultrafilter-cofinite
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCofinite := inferInstance
-- ultrafilter-cofinite: baire = true
example : BaireSpace TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: countable = true
example : Countable TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_extremallyDisconnected
-- ultrafilter-cofinite: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_locallyConnectedSpace
-- ultrafilter-cofinite: paracompact = true
example : ParacompactSpace TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.UltrafilterCofinite.paracompactSpace
-- ultrafilter-cofinite: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_pseudocompactSpace
-- ultrafilter-cofinite: sequential = false
example : ¬(SequentialSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_sequentialSpace
-- ultrafilter-cofinite: t1 = true
example : T1Space TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: totally-disconnected = false
example : ¬(TotallyDisconnectedSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_totallyDisconnectedSpace
-- ultrafilter-cofinite: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_uniqueSequentialLimitsSpace
-- ultrafilter-cofinite: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.UltrafilterCofinite.not_weaklyLocallyCompactSpace
-- ultrafilter-cofinite: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.UltrafilterCofinite.not_wellFilteredSpace
-- ultrafilter-cofinite: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraCofinite_character.ge))
-- ultrafilter-cofinite: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraCofinite_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Condition nonempty of ultrafilter-cofinite
example : Nonempty TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- Condition nontrivial of ultrafilter-cofinite
example : Nontrivial TopologyByExample.UltrafilterCofinite :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces04
