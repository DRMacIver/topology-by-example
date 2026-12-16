/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardArens
public import TopologyByExample.Cardinals.StandardBox
public import TopologyByExample.Cardinals.StandardDominatingReal
public import TopologyByExample.Cardinals.StandardExtraFort
public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BoxComposition
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CHBouquetOrdinalProfile
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.CantorSetCofiniteArcs
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CocountableColumnSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteWhiskers
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableRank
public import TopologyByExample.Spaces.CountableWedgeRealProjectivePlanes
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.EvaluationLevels
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HeCompact
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Spaces.HeOrder
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.InfiniteSimplexWeakTopology
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.LambdaCompactification
public import TopologyByExample.Spaces.LambdaConnectedness
public import TopologyByExample.Spaces.LambdaCovering
public import TopologyByExample.Spaces.LambdaHomeoFixed
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaLocalConnectedness
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaNaturalGDelta
public import TopologyByExample.Spaces.LambdaNaturalHull
public import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LambdaRemainderDensity
public import TopologyByExample.Spaces.LambdaRemainderDiagonal
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.MarkedSupports
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.PuncturedNormal
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ScatteredDoubleInterval
public import TopologyByExample.Spaces.ScheduledLine
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UltrafilterLevels
public import TopologyByExample.Spaces.WheelDetachedSpokes
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.BoxCozero
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRP2Antipodal
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.ClosedSineCurveHomology
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CoverMoreReal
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
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.InterlockingMetacompact
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalCountabilityObstructions
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreBoundary
public import TopologyByExample.Theorems.LocalMorePlanks
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalOrderHomology
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.SampleTrivialResolutions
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
public import TopologyByExample.Theorems.SineOrbits
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.SwingleMillerMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 13)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces13

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- bridge-tree-plank-ordinal
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.PlankOrdinal := inferInstance
-- bridge-tree-plank-ordinal: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.biconnectedSpace
-- bridge-tree-plank-ordinal: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.PlankOrdinal = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.treeCard
-- bridge-tree-plank-ordinal: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.PlankOrdinal, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank-ordinal: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_completelyNormalSpace
-- bridge-tree-plank-ordinal: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.PlankOrdinal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank-ordinal: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_tightness
-- bridge-tree-plank-ordinal: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.countablyMetacompactSpace
-- bridge-tree-plank-ordinal: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_fullyT4Space
-- bridge-tree-plank-ordinal: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank-ordinal: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_hasDispersionPoint
-- bridge-tree-plank-ordinal: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank-ordinal: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank-ordinal: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_metacompactSpace
-- bridge-tree-plank-ordinal: normal = true
example : NormalSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.normalSpace
-- bridge-tree-plank-ordinal: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_paracompactSpace
-- bridge-tree-plank-ordinal: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank-ordinal: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.PlankOrdinal)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank-ordinal: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_sequentiallyDiscreteSpace
-- bridge-tree-plank-ordinal: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.t2Space
-- Condition nonempty of bridge-tree-plank-ordinal
example : Nonempty TopologyByExample.BridgeProfiles.PlankOrdinal :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank-ordinal
example : Nontrivial TopologyByExample.BridgeProfiles.PlankOrdinal :=
    inferInstance
-- cantor-set-cofinite-arcs-x2
noncomputable example : TopologicalSpace TopologyByExample.CantorCofiniteArcs := inferInstance
-- cantor-set-cofinite-arcs-x2: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CantorCofiniteArcs :=
    TopologyByExample.CantorCofiniteArcs.arcConnectedSpace
-- cantor-set-cofinite-arcs-x2: compact-open-basis = true
example : PrespectralSpace TopologyByExample.CantorCofiniteArcs :=
    TopologyByExample.CantorCofiniteArcs.prespectralSpace
-- cantor-set-cofinite-arcs-x2: compact = true
example : CompactSpace TopologyByExample.CantorCofiniteArcs :=
    TopologyByExample.CantorCofiniteArcs.compactSpace
-- cantor-set-cofinite-arcs-x2: f-space = false
example : ¬(TopologyByExample.FSpace TopologyByExample.CantorCofiniteArcs) :=
    TopologyByExample.CantorCofiniteArcs.not_fSpace
-- cantor-set-cofinite-arcs-x2: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CantorCofiniteArcs :=
    TopologyByExample.CantorCofiniteArcs.locallyArcConnectedSpace
-- cantor-set-cofinite-arcs-x2: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CantorCofiniteArcs) :=
    TopologyByExample.CantorCofiniteArcs.not_isMeagre_univ
-- cantor-set-cofinite-arcs-x2: t0 = true
example : T0Space TopologyByExample.CantorCofiniteArcs :=
    TopologyByExample.CantorCofiniteArcs.t0Space
-- cantor-set-cofinite-arcs-x2: t1 = false
example : ¬(T1Space TopologyByExample.CantorCofiniteArcs) :=
    TopologyByExample.CantorCofiniteArcs.not_t1Space
-- Condition nonempty of cantor-set-cofinite-arcs-x2
example : Nonempty TopologyByExample.CantorCofiniteArcs :=
    inferInstance
-- Condition nontrivial of cantor-set-cofinite-arcs-x2
example : Nontrivial TopologyByExample.CantorCofiniteArcs :=
    inferInstance
-- circle-cross-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTube := inferInstance
-- circle-cross-sphere-oscillating-wedge: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.abelian
-- circle-cross-sphere-oscillating-wedge: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.asph
-- circle-cross-sphere-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.compact
-- circle-cross-sphere-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.connected
-- circle-cross-sphere-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.cw
-- circle-cross-sphere-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.euler
-- circle-cross-sphere-oscillating-wedge: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.finite
-- circle-cross-sphere-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.orbits
-- circle-cross-sphere-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.fpp
-- circle-cross-sphere-oscillating-wedge: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.hspace
-- circle-cross-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.hfpp
-- circle-cross-sphere-oscillating-wedge: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.torsion
-- circle-cross-sphere-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.hom
-- Condition nonempty of circle-cross-sphere-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTube :=
    inferInstance
-- circle-cross-tailed-figure-eight-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WLoops := inferInstance
-- circle-cross-tailed-figure-eight-oscillating-wedge: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.abelian
-- circle-cross-tailed-figure-eight-oscillating-wedge: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.asph
-- circle-cross-tailed-figure-eight-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.compact
-- circle-cross-tailed-figure-eight-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.connected
-- circle-cross-tailed-figure-eight-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.cw
-- circle-cross-tailed-figure-eight-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.euler
-- circle-cross-tailed-figure-eight-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.orbits
-- circle-cross-tailed-figure-eight-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.fpp
-- circle-cross-tailed-figure-eight-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.hfpp
-- circle-cross-tailed-figure-eight-oscillating-wedge: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.torsion
-- circle-cross-tailed-figure-eight-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.hom
-- circle-cross-tailed-figure-eight-oscillating-wedge: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WLoops :=
    inferInstance
-- closed-half-plane
noncomputable example : TopologicalSpace (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
-- closed-half-plane: contractible = true
example : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_contractible
-- closed-half-plane: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
-- closed-half-plane: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
-- closed-half-plane: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
-- closed-half-plane: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
-- closed-half-plane: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
-- closed-half-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
-- closed-half-plane: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
-- closed-half-plane: locally-euclidean = false
example : ¬(TopologyByExample.LocalModels.Variable false (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.LocalMore.closedPlane
-- closed-half-plane: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.LocalOrder.halfPlane
-- Result closed-half-plane/homeomorphic-to-half-plane: Homeomorphic to a closed half-plane
noncomputable example := @TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
assert_standard_axioms TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
-- closed-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ClosedTopologistsSineCurve := inferInstance
-- closed-topologists-sine-curve: compact = true
example : CompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
-- closed-topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
-- closed-topologists-sine-curve: connected = true
example : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
-- closed-topologists-sine-curve: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- closed-topologists-sine-curve: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
-- closed-topologists-sine-curve: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_finitelyGeneratedHomologySpace
-- closed-topologists-sine-curve: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.HomeoGroups.SineOrbits.closed_finitelyManyOrbits
-- closed-topologists-sine-curve: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
-- closed-topologists-sine-curve: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
-- closed-topologists-sine-curve: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.CutMore.closedSine
-- closed-topologists-sine-curve: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
-- closed-topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
-- closed-topologists-sine-curve: open-path-components = false
example : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ClosedTopologistsSineCurve)) :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_not_openPathComponents
-- closed-topologists-sine-curve: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
-- closed-topologists-sine-curve: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
-- closed-topologists-sine-curve: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.closedSine
-- closed-topologists-sine-curve: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_torsionFreeHomologySpace
-- closed-topologists-sine-curve: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
-- closed-topologists-sine-curve: trivial-first-homology = true
example : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_trivialFirstHomologySpace
-- Result closed-topologists-sine-curve/closure-of-the-graph: The closed sine curve is the closure of the graph
noncomputable example := @TopologyByExample.SineCurves.closure_graph
assert_standard_axioms TopologyByExample.SineCurves.closure_graph
-- Result closed-topologists-sine-curve/path-components: The path components are the graph and the segment
noncomputable example := @TopologyByExample.ClosedTopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.ClosedTopologistsSineCurve.joined_iff
-- Condition nonempty of closed-topologists-sine-curve
example : Nonempty TopologyByExample.ClosedTopologistsSineCurve :=
    inferInstance
-- cocountable-column-space
noncomputable example : TopologicalSpace TopologyByExample.CocountableColumnSpace := inferInstance
-- cocountable-column-space: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CocountableColumnSpace) :=
    TopologyByExample.CocountableColumnSpace.not_closedRetracts
-- cocountable-column-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CocountableColumnSpace) :=
    TopologyByExample.CocountableColumnSpace.not_countablyTightSpace
-- cocountable-column-space: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.CocountableColumnSpace :=
    TopologyByExample.CocountableColumnSpace.kcSquare
-- cocountable-column-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.CocountableColumnSpace :=
    TopologyByExample.CocountableColumnSpace.semiregularSpace
-- cocountable-column-space: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.CocountableColumnSpace) :=
    TopologyByExample.CocountableColumnSpace.not_soberSpace
-- Condition nonempty of cocountable-column-space
example : Nonempty TopologyByExample.CocountableColumnSpace :=
    inferInstance
-- cofinite-whiskers
noncomputable example : TopologicalSpace TopologyByExample.CofiniteWhiskers := inferInstance
-- cofinite-whiskers: semi-hausdorff = true
example : TopologyByExample.SemiHausdorffSpace TopologyByExample.CofiniteWhiskers :=
    inferInstance
-- cofinite-whiskers: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteWhiskers) :=
    TopologyByExample.CofiniteWhiskers.not_wellFilteredSpace
-- Condition nonempty of cofinite-whiskers
example : Nonempty TopologyByExample.CofiniteWhiskers :=
    inferInstance
-- Condition nontrivial of cofinite-whiskers
example : Nontrivial TopologyByExample.CofiniteWhiskers :=
    inferInstance
-- compact-cubes
noncomputable example : TopologicalSpace TopologyByExample.CompactCubes := inferInstance
-- compact-cubes: compact = true
example : CompactSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.compactSpace
-- compact-cubes: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
-- compact-cubes: connected = false
example : ¬(PreconnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_preconnectedSpace
-- compact-cubes: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
-- compact-cubes: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.countableDimensionalSpace
-- compact-cubes: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_embeddableInRealLine
-- compact-cubes: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
-- compact-cubes: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_hasCountableDispersionSet
-- compact-cubes: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_hasIsolatedPoint
-- compact-cubes: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_homogeneousSpace
-- compact-cubes: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_locallyConnectedSpace
-- compact-cubes: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_punctiformSpace
-- compact-cubes: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_rigidSpace
-- compact-cubes: second-countable = true
example : SecondCountableTopology TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.secondCountableTopology
-- compact-cubes: t2 = true
example : T2Space TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.t2Space
-- compact-cubes: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
-- Condition nonempty of compact-cubes
example : Nonempty TopologyByExample.CompactCubes :=
    inferInstance
-- Condition nontrivial of compact-cubes
example : Nontrivial TopologyByExample.CompactCubes :=
    inferInstance
-- connected-lexicographic-cube-kappa
noncomputable example : TopologicalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := inferInstance
-- connected-lexicographic-cube-kappa: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
-- connected-lexicographic-cube-kappa: compact = true
example : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
-- connected-lexicographic-cube-kappa: connected = true
example : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
-- connected-lexicographic-cube-kappa: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.connectedLexicographicCubeKappa_not_hasCountableDispersionSet
-- connected-lexicographic-cube-kappa: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
-- connected-lexicographic-cube-kappa: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder :=
    TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
-- connected-lexicographic-cube-kappa: t2 = true
example : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
-- connected-lexicographic-cube-kappa: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.connectedLexicographicCubeKappa_totallyPathDisconnectedSpace
-- connected-lexicographic-cube-kappa: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
-- Condition nonempty of connected-lexicographic-cube-kappa
example : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
-- Condition nontrivial of connected-lexicographic-cube-kappa
example : Nontrivial TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.nontrivial
-- countable-box-product-reals
noncomputable example : TopologicalSpace TopologyByExample.BoxRealPower.Space := inferInstance
-- countable-box-product-reals: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- countable-box-product-reals: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.Alpha.box
-- countable-box-product-reals: baire = true
example : BaireSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.baire
-- countable-box-product-reals: cardinality-c = true
example : Cardinal.mk TopologyByExample.BoxRealPower.Space = Cardinal.continuum :=
    TopologyByExample.BoxRealPower.cardinality
-- countable-box-product-reals: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BoxRealPower.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BoxRealPower.closedDiscreteContinuum
-- countable-box-product-reals: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_compactOpenHomeoGroup
-- countable-box-product-reals: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_completelyNormal
-- countable-box-product-reals: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.completelyRegular
-- countable-box-product-reals: connected = false
example : ¬(PreconnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_preconnected
-- countable-box-product-reals: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BoxRealPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BoxRealPower.not_countableChainCondition
-- countable-box-product-reals: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_tight
-- countable-box-product-reals: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_cozero
-- countable-box-product-reals: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_firstCountable
-- countable-box-product-reals: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_locallyConnected
-- countable-box-product-reals: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.LocalOrder.boxRealPower
-- countable-box-product-reals: open-components = false
example : ¬(TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.BoxRealPower.Space)) :=
    fun h ↦ TopologyByExample.BoxRealPower.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)
-- countable-box-product-reals: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_pseudocompact
-- countable-box-product-reals: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.SeparableCompression.box
-- countable-box-product-reals: sequential = false
example : ¬(SequentialSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.CompactTests.box_not_sequential
-- countable-box-product-reals: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.StronglyChoquetSpace.box
-- countable-box-product-reals: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.submetrizable
-- countable-box-product-reals: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_totallyPathDisconnected
-- countable-box-product-reals: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_weaklyLocallyCompact
-- countable-box-product-reals: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.weightAtMostContinuum
-- countable-box-product-reals: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.BoxRealPower.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.box_piCharacter))
-- Result countable-box-product-reals/first-coordinate-split: Splitting off the first coordinate
noncomputable example := @TopologyByExample.BoxRealPower.headTailHomeomorph
assert_standard_axioms TopologyByExample.BoxRealPower.headTailHomeomorph
-- Result countable-box-product-reals/paracompact-under-ch: Paracompactness under the continuum hypothesis
noncomputable example := @TopologyByExample.BoxRealPower.paracompact_of_ch
assert_standard_axioms TopologyByExample.BoxRealPower.paracompact_of_ch
-- Result countable-box-product-reals/positive-sequences: Positive sequences are not a countable union of closed sets
noncomputable example := @TopologyByExample.BoxRealPower.positive_not_countable_closed_union
assert_standard_axioms TopologyByExample.BoxRealPower.positive_not_countable_closed_union
-- Condition nonempty of countable-box-product-reals
example : Nonempty TopologyByExample.BoxRealPower.Space :=
    inferInstance
-- countable-infinite-rank-ordinal
noncomputable example : TopologicalSpace TopologyByExample.CountableRank.Space := inferInstance
-- countable-infinite-rank-ordinal: countably-infinite = true
example : Cardinal.mk TopologyByExample.CountableRank.Space = Cardinal.aleph0 :=
    TopologyByExample.CountableRank.size
-- countable-infinite-rank-ordinal: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CountableRank.Space) :=
    TopologyByExample.CountableRank.infinite_rank
-- countable-infinite-rank-ordinal: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace TopologyByExample.CountableRank.Space :=
    TopologyByExample.CountableRank.ordinal
-- Condition nonempty of countable-infinite-rank-ordinal
example : Nonempty TopologyByExample.CountableRank.Space :=
    inferInstance
-- Condition nontrivial of countable-infinite-rank-ordinal
example : Nontrivial TopologyByExample.CountableRank.Space :=
    by have := TopologyByExample.CountableRank.infinite; infer_instance
-- countable-sum-sierpinski
noncomputable example : TopologicalSpace (ℕ × Prop) := inferInstance
-- countable-sum-sierpinski: door = false
example : ¬(TopologyByExample.DoorSpace (ℕ × Prop)) :=
    TopologyByExample.CountableSumSierpinski.not_door
-- countable-sum-sierpinski: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (ℕ × Prop) :=
    TopologyByExample.CoverMore.sierpinski
-- countable-sum-sierpinski: limit-point-compact = false
example : ¬(∀ s : Set (ℕ × Prop), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CountableSumSierpinski.not_limitPointCompact
-- Result countable-sum-sierpinski/integers: The topology on $\mathbb{N}$ of the pairs $\{2k, 2k + 1\}$
noncomputable example := @TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
-- countable-wedge-real-projective-planes
noncomputable example : TopologicalSpace TopologyByExample.CountableWedgeRP2 := inferInstance
-- countable-wedge-real-projective-planes: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CountableWedgeRP2) :=
    TopologyByExample.CountableWedgeRP2.not_asphericalSpace
-- countable-wedge-real-projective-planes: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableWedgeRP2 = Cardinal.continuum :=
    TopologyByExample.CountableWedgeRP2.cardinalityContinuum
-- countable-wedge-real-projective-planes: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CountableWedgeRP2) :=
    TopologyByExample.CountableWedgeRP2.not_finiteFundamentalGroupSpace
-- countable-wedge-real-projective-planes: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableWedgeRP2) :=
    TopologyByExample.CountableWedgeRP2.not_finitelyGeneratedHomologySpace
-- countable-wedge-real-projective-planes: k2-space = true
example : CompactlyGeneratedSpace TopologyByExample.CountableWedgeRP2 :=
    TopologyByExample.CountableWedgeRP2.compactlyGeneratedSpace
-- countable-wedge-real-projective-planes: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.CountableWedgeRP2 :=
    TopologyByExample.CountableWedgeRP2.rationallyAcyclicSpace
-- countable-wedge-real-projective-planes: t2 = true
example : T2Space TopologyByExample.CountableWedgeRP2 :=
    TopologyByExample.CountableWedgeRP2.t2Space
-- countable-wedge-real-projective-planes: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CountableWedgeRP2) :=
    TopologyByExample.CountableWedgeRP2.not_torsionFreeHomologySpace
-- countable-wedge-real-projective-planes: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CountableWedgeRP2) :=
    TopologyByExample.CountableWedgeRP2.not_trivialFirstHomologySpace
-- Condition nonempty of countable-wedge-real-projective-planes
example : Nonempty TopologyByExample.CountableWedgeRP2 :=
    TopologyByExample.CountableWedgeRP2.nonempty
-- duplicate-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) := inferInstance
-- Condition nonempty of duplicate-cofinite-left-ray-rationals
example : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-left-ray-rationals
example : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- duplicate-cofinite-point-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) := inferInstance
-- Condition nonempty of duplicate-cofinite-point-cofinite-left-ray-rationals
example : Nonempty (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-point-cofinite-left-ray-rationals
example : Nontrivial (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- efimov-non-tight-sep-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-sep-cone: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightSepCone.not_cardinalityAtMostContinuum
-- efimov-non-tight-sep-cone: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.compactSpace
-- efimov-non-tight-sep-cone: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_completelyNormalSpace
-- efimov-non-tight-sep-cone: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.preconnectedSpace
-- efimov-non-tight-sep-cone: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_containsBetaNat
-- efimov-non-tight-sep-cone: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_countablyTightSpace
-- efimov-non-tight-sep-cone: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-sep-cone: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.separableSpace
-- efimov-non-tight-sep-cone: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.t2Space
-- efimov-non-tight-sep-cone: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-sep-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.nonempty
-- Condition nontrivial of efimov-non-tight-sep-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.nontrivial
-- efimov-non-tight-sep-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-sep-zd: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightSepZd.not_cardinalityAtMostContinuum
-- efimov-non-tight-sep-zd: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.compactSpace
-- efimov-non-tight-sep-zd: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_completelyNormalSpace
-- efimov-non-tight-sep-zd: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_containsBetaNat
-- efimov-non-tight-sep-zd: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_countablyTightSpace
-- efimov-non-tight-sep-zd: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_hasNontrivialConvergentSequence
-- efimov-non-tight-sep-zd: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.separableSpace
-- efimov-non-tight-sep-zd: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.t2Space
-- efimov-non-tight-sep-zd: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.weightAtMostContinuum
-- efimov-non-tight-sep-zd: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-sep-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.nonempty
-- Condition nontrivial of efimov-non-tight-sep-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.nontrivial
-- evaluation-levels
noncomputable example : TopologicalSpace TopologyByExample.EvaluationLevels.Space := inferInstance
-- evaluation-levels: compact = true
example : CompactSpace TopologyByExample.EvaluationLevels.Space :=
    TopologyByExample.EvaluationLevels.compact
-- evaluation-levels: weak-hausdorff = true
example : TopologyByExample.WeakHausdorffSpace TopologyByExample.EvaluationLevels.Space :=
    TopologyByExample.EvaluationLevels.weak
-- evaluation-levels: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.EvaluationLevels.Space) :=
    TopologyByExample.EvaluationLevels.fails
-- Result evaluation-levels/projection: Projection through a limit level
noncomputable example := @TopologyByExample.EvaluationLevels.project_cont
assert_standard_axioms TopologyByExample.EvaluationLevels.project_cont
-- Result evaluation-levels/gap: A gap below every limit level
noncomputable example := @TopologyByExample.EvaluationLevels.gap
assert_standard_axioms TopologyByExample.EvaluationLevels.gap
-- Result evaluation-levels/finite-levels: Compact Hausdorff images meet finitely many levels
noncomputable example := @TopologyByExample.EvaluationLevels.finite_ranks
assert_standard_axioms TopologyByExample.EvaluationLevels.finite_ranks
-- Result evaluation-levels/intervals: Compact intervals of levels
noncomputable example := @TopologyByExample.EvaluationLevels.interval
assert_standard_axioms TopologyByExample.EvaluationLevels.interval
-- Result evaluation-levels/compact-tails: Compact final segments of levels
noncomputable example := @TopologyByExample.EvaluationLevels.compact_tail
assert_standard_axioms TopologyByExample.EvaluationLevels.compact_tail
-- Condition nonempty of evaluation-levels
example : Nonempty TopologyByExample.EvaluationLevels.Space :=
    inferInstance
-- Condition nontrivial of evaluation-levels
example : Nontrivial TopologyByExample.EvaluationLevels.Space :=
    inferInstance
-- everywhere-doubled-line
noncomputable example : TopologicalSpace TopologyByExample.EverywhereDoubledLine := inferInstance
-- everywhere-doubled-line: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_injectivelyPathConnectedSpace
-- everywhere-doubled-line: baire = true
example : BaireSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.baireSpace
-- everywhere-doubled-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.EverywhereDoubledLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.everywhereDoubled
-- everywhere-doubled-line: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
-- everywhere-doubled-line: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_closedRetracts
-- everywhere-doubled-line: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
-- everywhere-doubled-line: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.CozeroMore.doubled
-- everywhere-doubled-line: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.CutMore.doubled
-- everywhere-doubled-line: first-countable = true
example : FirstCountableTopology TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.firstCountableTopology
-- everywhere-doubled-line: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_fixedPointProperty
-- everywhere-doubled-line: gdelta-diagonal = true
example : IsGδ (Set.diagonal TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.gdeltaDiagonal
-- everywhere-doubled-line: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.everywhereDoubledLine_hasCountableDispersionSet
-- everywhere-doubled-line: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.homogeneous
-- everywhere-doubled-line: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyInjectivelyPathConnectedSpace
-- everywhere-doubled-line: locally-compact = true
example : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
-- everywhere-doubled-line: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.EverywhereDoubledLine ℝ :=
    TopologyByExample.LocalModels.everywhere
-- everywhere-doubled-line: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
-- everywhere-doubled-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
-- everywhere-doubled-line: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
-- everywhere-doubled-line: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_semiHausdorff
-- everywhere-doubled-line: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
-- everywhere-doubled-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.separableSpace
-- everywhere-doubled-line: sigma-locally-finite-k-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
-- everywhere-doubled-line: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.sigmaLocallyFiniteNetwork
-- everywhere-doubled-line: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.HomotopyMore.doubled
-- everywhere-doubled-line: symmetrizable = false
example : ¬(TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.Develop.doubled
-- everywhere-doubled-line: t1 = true
example : T1Space TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.t1Space
-- Result everywhere-doubled-line/locally-homeomorphic-to-the-line: Every point has a neighbourhood homeomorphic to the line
noncomputable example := @TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
assert_standard_axioms TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
-- Condition nonempty of everywhere-doubled-line
example : Nonempty TopologyByExample.EverywhereDoubledLine :=
    inferInstance
-- fedorchuk-cone-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-duplicate: cardinality-at-most-2-to-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_cardinality_le_two_pow_c required_pos_diamond
-- fedorchuk-cone-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.compactSpace
-- fedorchuk-cone-duplicate: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_completelyNormalSpace
-- fedorchuk-cone-duplicate: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.preconnectedSpace
-- fedorchuk-cone-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukConeDuplicate.not_ccc
-- fedorchuk-cone-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.countablyTightSpace
-- fedorchuk-cone-duplicate: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-cone-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-duplicate: locally-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_not_locallyConnectedSpace required_pos_diamond
-- fedorchuk-cone-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.t2Space
-- fedorchuk-cone-duplicate: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.nonempty
-- Condition nontrivial of fedorchuk-cone-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.nontrivial
-- fedorchuk-spine
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) := inferInstance
-- fedorchuk-spine: cardinality-at-most-2-to-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_card_le_two_to_c required_pos_diamond
-- fedorchuk-spine: cardinality-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_eq_c required_pos_diamond
-- fedorchuk-spine: cardinality-less-than-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_lt_c required_pos_diamond
-- fedorchuk-spine: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.compactSpace required_pos_diamond
-- fedorchuk-spine: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.countablyTightSpace required_pos_diamond
-- fedorchuk-spine: extremally-disconnected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_extremallyDisconnected required_pos_diamond
-- fedorchuk-spine: kc-space = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.kcSpace required_pos_diamond
-- fedorchuk-spine: second-category = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_secondCategory required_pos_diamond
-- fedorchuk-spine: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_separableSpace required_pos_diamond
-- fedorchuk-spine: sequentially-discrete = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace required_pos_diamond
-- fedorchuk-spine: t2 = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukSpine.not_t2Space required_pos_diamond
-- fedorchuk-spine: totally-disconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_totallyDisconnectedSpace required_pos_diamond
-- figure-eight-cross-rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := inferInstance
-- figure-eight-cross-rp3-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonabelian
-- figure-eight-cross-rp3-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.asph
-- figure-eight-cross-rp3-stick: compact = true
example : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.compact
-- figure-eight-cross-rp3-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.connected
-- figure-eight-cross-rp3-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.cw
-- figure-eight-cross-rp3-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.euler
-- figure-eight-cross-rp3-stick: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.infiniteGroup
-- figure-eight-cross-rp3-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.orbits
-- figure-eight-cross-rp3-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.noFpp
-- figure-eight-cross-rp3-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.hfpp
-- figure-eight-cross-rp3-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonhomogeneous
-- figure-eight-cross-rp3-stick: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.torsion
-- figure-eight-cross-rp3-stick: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.homology
-- figure-eight-cross-rp3-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.first
-- Condition nonempty of figure-eight-cross-rp3-stick
example : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    inferInstance
-- fortissimo-sierpinski
noncomputable example : TopologicalSpace TopologyByExample.FortissimoSierpinski := inferInstance
-- fortissimo-sierpinski: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
-- fortissimo-sierpinski: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.anticompactSpace
-- fortissimo-sierpinski: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.FortissimoSierpinski ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.FortissimoSierpinski ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of fortissimo-sierpinski/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of fortissimo-sierpinski/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: connected = false
example : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
-- fortissimo-sierpinski: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.TailCleanupMainClosures.fortissimoSierpinski_not_countablyTightSpace
-- fortissimo-sierpinski: countable = false
example : ¬(Countable TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_countable
-- fortissimo-sierpinski: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.TailCleanupMainClosures.fortissimoSierpinski_hasCountableDispersionSet
-- fortissimo-sierpinski: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FortissimoSierpinski.not_limitPointCompact
-- fortissimo-sierpinski: lindelof = true
example : LindelofSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.lindelofSpace
-- fortissimo-sierpinski: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
-- fortissimo-sierpinski: open-components = false
example : ¬(TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.FortissimoSierpinski)) :=
    fun h ↦ TopologyByExample.FortissimoSierpinski.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)
-- fortissimo-sierpinski: p-space = true
example : TopologyByExample.PSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.p_space
-- fortissimo-sierpinski: paracompact = true
example : ParacompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.paracompactSpace
-- fortissimo-sierpinski: r0 = false
example : ¬(R0Space TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_r0Space
-- fortissimo-sierpinski: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.semiregularSpace
-- fortissimo-sierpinski: sequential = false
example : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_sequentialSpace
-- fortissimo-sierpinski: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.weightAtMostContinuum
-- fortissimo-sierpinski: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.RadialMore.fortS
-- fortissimo-sierpinski: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.fortSierpinski_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Result fortissimo-sierpinski/gluing: Gluing the fortissimo space and Sierpiński space
noncomputable example := @TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff
assert_standard_axioms TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff
-- Result fortissimo-sierpinski/no-sequence-converges-to-p: No sequence of points of $\omega_1$ converges to $p$
noncomputable example := @TopologyByExample.FortissimoSierpinski.not_tendsto_p
assert_standard_axioms TopologyByExample.FortissimoSierpinski.not_tendsto_p
-- Result fortissimo-sierpinski/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Condition nonempty of fortissimo-sierpinski
example : Nonempty TopologyByExample.FortissimoSierpinski :=
    inferInstance
-- four-point-crown
noncomputable example : TopologicalSpace TopologyByExample.FourPointCrown := inferInstance
-- four-point-crown: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.abelian
-- four-point-crown: connected = true
example : PreconnectedSpace TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.preconnectedSpace
-- four-point-crown: finite = true
example : Finite TopologyByExample.FourPointCrown :=
    inferInstance
-- four-point-crown: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_hfpp
-- four-point-crown: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_rigid
-- four-point-crown: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FourPointCrown) :=
    TopologyByExample.MediumCluster1MainClosures.FourPointCrown.not_semiregularSpace
-- four-point-crown: t0 = true
example : T0Space TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.t0Space
-- four-point-crown: t1 = false
example : ¬(T1Space TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_t1Space
-- four-point-crown: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.FourPointCrown :=
    by rw [TopologyByExample.Cardinals.Sizes.fourPointCrown]
-- Condition nonempty of four-point-crown
example : Nonempty TopologyByExample.FourPointCrown :=
    inferInstance
-- Condition nontrivial of four-point-crown
example : Nontrivial TopologyByExample.FourPointCrown :=
    inferInstance
-- gillman-jerison-lambda
noncomputable example : TopologicalSpace TopologyByExample.GillmanJerisonLambda := inferInstance
-- gillman-jerison-lambda: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.GillmanJerisonLambda = Cardinal.continuum) :=
    TopologyByExample.GillmanJerisonLambda.not_cardinalityContinuum
-- gillman-jerison-lambda: connected = true
example : PreconnectedSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.TailCleanup2MainClosures.gillmanJerisonLambda_not_countablyTightSpace
-- gillman-jerison-lambda: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
-- gillman-jerison-lambda: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
-- gillman-jerison-lambda: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.TailCleanup2MainClosures.gillmanJerisonLambda_not_hasCountableDispersionSet
-- gillman-jerison-lambda: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_homeomorphismFixedPointProperty
-- gillman-jerison-lambda: locally-compact = true
example : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
-- gillman-jerison-lambda: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
-- gillman-jerison-lambda: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: t2 = true
example : T2Space TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
-- Result gillman-jerison-lambda/bounded-extension: Bounded extension from the naturals
noncomputable example := @TopologyByExample.GillmanJerisonLambda.exists_natural_bounded_extension
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.exists_natural_bounded_extension
-- Result gillman-jerison-lambda/closed-naturals: The closed discrete natural-number subspace
noncomputable example := @TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_natural
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_natural
-- Result gillman-jerison-lambda/compactification: The Stone–Čech compactification
noncomputable example := @TopologyByExample.GillmanJerisonLambda.compactificationHomeomorph
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.compactificationHomeomorph
-- Result gillman-jerison-lambda/compactification-inclusion: Compatibility with the ambient inclusion
noncomputable example := @TopologyByExample.GillmanJerisonLambda.compactificationHomeomorph_unit
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.compactificationHomeomorph_unit
-- Result gillman-jerison-lambda/interval-extension: Interval-valued extension from the naturals
noncomputable example := @TopologyByExample.GillmanJerisonLambda.exists_natural_interval_extension
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.exists_natural_interval_extension
-- Result gillman-jerison-lambda/natural-gdelta: The natural numbers form a $G_\delta$
noncomputable example := @TopologyByExample.GillmanJerisonLambda.isGδ_range_natural
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.isGδ_range_natural
-- Result gillman-jerison-lambda/natural-hull: The natural-number hull
noncomputable example := @TopologyByExample.GillmanJerisonLambda.naturalHullHomeomorph
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.naturalHullHomeomorph
-- Result gillman-jerison-lambda/natural-not-zero-set: The naturals are not a zero-set
noncomputable example := @TopologyByExample.GillmanJerisonLambda.not_zeroSet_range_natural
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.not_zeroSet_range_natural
-- Result gillman-jerison-lambda/remainder-countable-compactness: Countable compactness of the retained remainder
noncomputable example := @TopologyByExample.GillmanJerisonLambda.isCountablyCompact_remainder
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.isCountablyCompact_remainder
-- Result gillman-jerison-lambda/remainder-density: Density of the retained remainder
noncomputable example := @TopologyByExample.GillmanJerisonLambda.closure_remainder_image
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.closure_remainder_image
-- Result gillman-jerison-lambda/remainder-zero-set: The remainder is a zero-set
noncomputable example := @TopologyByExample.GillmanJerisonLambda.exists_remainder_zeroSet
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.exists_remainder_zeroSet
-- Result gillman-jerison-lambda/retained-beta-n: A retained copy of βℕ
noncomputable example := @TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_retainedNaturals
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_retainedNaturals
-- Result gillman-jerison-lambda/unbounded-extension-obstruction: An unextendible natural-number function
noncomputable example := @TopologyByExample.GillmanJerisonLambda.not_exists_natural_unbounded_extension
assert_standard_axioms TopologyByExample.GillmanJerisonLambda.not_exists_natural_unbounded_extension
-- Condition nonempty of gillman-jerison-lambda
example : Nonempty TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- he-dcpo
noncomputable example : TopologicalSpace TopologyByExample.HeDcpo := inferInstance
-- he-dcpo: baire = false
example : ¬(BaireSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_baireSpace
-- he-dcpo: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.HeDcpo.not_cardinalityAtMostPowerContinuum
-- he-dcpo: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_coherentSpace
-- he-dcpo: compact = false
example : ¬(CompactSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_compactSpace
-- he-dcpo: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_countablyMetacompactSpace
-- he-dcpo: d-space = true
example : TopologyByExample.DSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_firstCountableTopology
-- he-dcpo: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_hasCountableDispersionSet
-- he-dcpo: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: limit-point-compact = true
example : ∀ s : Set TopologyByExample.HeDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.HeDcpo.limitPointCompact
-- he-dcpo: locally-compact = true
example : LocallyCompactSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo :=
    TopologyByExample.HeDcpo.separableSpace
-- he-dcpo: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.HeDcpo :=
    TopologyByExample.HeDcpo.sigmaCompactSpace
-- he-dcpo: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_soberSpace
-- Condition nonempty of he-dcpo
example : Nonempty TopologyByExample.HeDcpo :=
    inferInstance
-- infinite-simplex-weak-topology-a-infinity
noncomputable example : TopologicalSpace TopologyByExample.InfiniteSimplexWeak := inferInstance
-- infinite-simplex-weak-topology-a-infinity: compact = false
example : ¬(CompactSpace TopologyByExample.InfiniteSimplexWeak) :=
    TopologyByExample.InfiniteSimplexWeak.not_compactSpace
-- infinite-simplex-weak-topology-a-infinity: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.InfiniteSimplexWeak :=
    inferInstance
-- infinite-simplex-weak-topology-a-infinity: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.InfiniteSimplexWeak) :=
    TopologyByExample.InfiniteSimplexWeak.not_extremallyDisconnected
-- infinite-simplex-weak-topology-a-infinity: hemicompact = true
example : TopologyByExample.CompactTests.Hemicompact TopologyByExample.InfiniteSimplexWeak :=
    inferInstance
-- infinite-simplex-weak-topology-a-infinity: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.InfiniteSimplexWeak) :=
    TopologyByExample.InfiniteSimplexWeak.not_locallyHausdorffSpace
-- infinite-simplex-weak-topology-a-infinity: nondegenerate = true
example : Nontrivial TopologyByExample.InfiniteSimplexWeak :=
    inferInstance
-- infinite-simplex-weak-topology-a-infinity: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.InfiniteSimplexWeak :=
    inferInstance
-- infinite-simplex-weak-topology-a-infinity: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.InfiniteSimplexWeak :=
    TopologyByExample.InfiniteSimplexWeak.wins_history
-- Condition nonempty of infinite-simplex-weak-topology-a-infinity
example : Nonempty TopologyByExample.InfiniteSimplexWeak :=
    inferInstance
-- initial-ordinal-two-to-c
noncomputable example : TopologicalSpace (TopologyByExample.InitialOrdinal (2 ^ Cardinal.continuum)) := inferInstance
-- initial-ordinal-two-to-c: cardinality-2-to-c = true
example : Cardinal.mk (TopologyByExample.InitialOrdinal (2 ^ Cardinal.continuum)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.InitialOrdinal.cardinality
-- initial-ordinal-two-to-c: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace (TopologyByExample.InitialOrdinal (2 ^ Cardinal.continuum)) :=
    TopologyByExample.InitialOrdinal.ordinal
-- Condition nonempty of initial-ordinal-two-to-c
example : Nonempty (TopologyByExample.InitialOrdinal (2 ^ Cardinal.continuum)) :=
    TopologyByExample.InitialOrdinal.power_nonempty
-- interlocking-interval
noncomputable example : TopologicalSpace TopologyByExample.InterlockingInterval := inferInstance
-- interlocking-interval: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
-- interlocking-interval: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.injectivelyPathConnectedSpace
-- interlocking-interval: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_biconnected
-- interlocking-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.InterlockingInterval = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.interlockingInterval
-- interlocking-interval: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.TailCleanup2MainClosures.interlockingInterval_coherentSpace
-- interlocking-interval: contractible = true
example : ContractibleSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.HomotopyMore.interlocking
-- interlocking-interval: countable = false
example : ¬(Countable TopologyByExample.InterlockingInterval) :=
    TopologyByExample.CardinalitySpaceCoverage.interlocking_not_countable
-- interlocking-interval: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_countablyCompactSpace
-- interlocking-interval: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.InterlockingInterval) :=
    TopologyByExample.TailCleanupMainClosures.interlockingInterval_not_hasCountableDispersionSet
-- interlocking-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_homogeneous
-- interlocking-interval: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instPreirreducibleSpace
-- interlocking-interval: limit-point-compact = true
example : ∀ s : Set TopologyByExample.InterlockingInterval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.InterlockingInterval.limitPointCompact
-- interlocking-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.locallyInjectivelyPathConnectedSpace
-- interlocking-interval: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.metacompactSpace
-- interlocking-interval: pseudonormal = true
example : TopologyByExample.PseudonormalSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.pseudonormal
-- interlocking-interval: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.InterlockingInterval)) :=
    TopologyByExample.InterlockingInterval.not_not_isMeagre_univ
-- interlocking-interval: second-countable = true
example : SecondCountableTopology TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instSecondCountableTopology
-- interlocking-interval: t0 = false
example : ¬(T0Space TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_t0Space
-- interlocking-interval: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
-- Result interlocking-interval/open-sets-contain-initial-intervals: Every nonempty open set contains an interval $(0, \tfrac1m)$
noncomputable example := @TopologyByExample.InterlockingInterval.exists_Ioo_subset
assert_standard_axioms TopologyByExample.InterlockingInterval.exists_Ioo_subset
-- Result interlocking-interval/smallest-neighbourhoods: The smallest neighbourhood of a point of $(n, n + 1)$ is $S_n$
noncomputable example := @TopologyByExample.InterlockingInterval.nhds_eq_principal_S
assert_standard_axioms TopologyByExample.InterlockingInterval.nhds_eq_principal_S
-- Result interlocking-interval/indistinguishable-points: The points of each interval $(n, n + 1)$ are indistinguishable
noncomputable example := @TopologyByExample.InterlockingInterval.inseparable_of_mem_Ioo
assert_standard_axioms TopologyByExample.InterlockingInterval.inseparable_of_mem_Ioo
-- Condition nonempty of interlocking-interval
example : Nonempty TopologyByExample.InterlockingInterval :=
    inferInstance
-- knaster-tychonoff-corkscrew-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet := inferInstance
-- knaster-tychonoff-corkscrew-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-tychonoff-corkscrew-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterTychonoffCorkscrewBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.cork_card
-- knaster-tychonoff-corkscrew-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterTychonoffCorkscrewBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-tychonoff-corkscrew-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.BouquetClassical.cork_bouquet_dim
-- knaster-tychonoff-corkscrew-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterTychonoffCorkscrewBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-tychonoff-corkscrew-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.cork_not_tight
-- knaster-tychonoff-corkscrew-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.countablyMetacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_countablyParacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_functionallyHausdorffSpace
-- knaster-tychonoff-corkscrew-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.hasDispersionPoint
-- knaster-tychonoff-corkscrew-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-tychonoff-corkscrew-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_metacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_pseudocompactSpace
-- knaster-tychonoff-corkscrew-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.cork_not_radial
-- knaster-tychonoff-corkscrew-bouquet: regular = true
example : RegularSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.regularSpace
-- knaster-tychonoff-corkscrew-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.secondCategory
-- knaster-tychonoff-corkscrew-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_sequentiallyDiscreteSpace
-- knaster-tychonoff-corkscrew-bouquet: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_stronglyConnectedSpace
-- knaster-tychonoff-corkscrew-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.t2Space
-- Condition nonempty of knaster-tychonoff-corkscrew-bouquet
example : Nonempty TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    inferInstance
-- Condition nontrivial of knaster-tychonoff-corkscrew-bouquet
example : Nontrivial TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    inferInstance
-- l1-supercontinuum
noncomputable example : TopologicalSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := inferInstance
-- l1-supercontinuum: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_not_abelianHomeo
-- l1-supercontinuum: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_admitsTopologicalGroupStructure
-- l1-supercontinuum: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_injectivelyPathConnected
-- l1-supercontinuum: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_not_cardinalityAtMostTwoToC
-- l1-supercontinuum: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.l1SuperContinuum_closedDiscreteContinuum
-- l1-supercontinuum: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_completelyMetrizable
-- l1-supercontinuum: contractible = true
example : ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_contractible
-- l1-supercontinuum: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_locallyInjectivelyPathConnected
-- l1-supercontinuum: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.vectorTopology
-- l1-supercontinuum: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_not_torsionHomeo
-- Condition nonempty of l1-supercontinuum
example : Nonempty TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    ⟨0⟩
-- list-wedge-stone-cech-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Beta := inferInstance
-- list-wedge-stone-cech-bouquet: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.ListWedge.Beta :=
    inferInstance
-- list-wedge-stone-cech-bouquet: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Beta) :=
    TopologyByExample.ListWedge.Beta.not_fixedPointProperty
-- list-wedge-stone-cech-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Beta :=
    inferInstance
-- list-wedge-stone-cech-bouquet: t1 = true
example : T1Space TopologyByExample.ListWedge.Beta :=
    inferInstance
-- Condition nonempty of list-wedge-stone-cech-bouquet
example : Nonempty TopologyByExample.ListWedge.Beta :=
    inferInstance
-- measure-fedorchuk-zd-prod
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) := inferInstance
-- measure-fedorchuk-zd-prod: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.MeasureFedorchukZdProd.not_cardinalityAtMostContinuum
-- measure-fedorchuk-zd-prod: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.compactSpace
-- measure-fedorchuk-zd-prod: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_completelyNormalSpace
-- measure-fedorchuk-zd-prod: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_containsBetaNat
-- measure-fedorchuk-zd-prod: countable-chain-condition = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureFedorchukZdProd.ccc
-- measure-fedorchuk-zd-prod: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.countablyTightSpace
-- measure-fedorchuk-zd-prod: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_hasNontrivialConvergentSequence
-- measure-fedorchuk-zd-prod: separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_separableSpace
-- measure-fedorchuk-zd-prod: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.t2Space
-- measure-fedorchuk-zd-prod: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.weightAtMostContinuum
-- measure-fedorchuk-zd-prod: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.zeroDimensionalSpace
-- Condition nonempty of measure-fedorchuk-zd-prod
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.nonempty
-- Condition nontrivial of measure-fedorchuk-zd-prod
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.nontrivial
-- metric-port-bouquet-balogh-cube
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) := inferInstance
-- metric-port-bouquet-balogh-cube: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.biconnectedSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: cardinality-c = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_cardinal_eq_continuum required_pos_ch
-- metric-port-bouquet-balogh-cube: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_completelyNormalSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: countable-chain-condition = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_ccc required_pos_ch
-- metric-port-bouquet-balogh-cube: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_countablyTightSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: countably-metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-balogh-cube: normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.normalSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: second-category = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-balogh-cube: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-balogh-cube
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-balogh-cube
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.nontrivial required_pos_ch
-- metric-port-bouquet-ordinal
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) := inferInstance
-- metric-port-bouquet-ordinal: baire = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.baireSpace required_pos_ch
-- metric-port-bouquet-ordinal: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.biconnectedSpace required_pos_ch
-- metric-port-bouquet-ordinal: completely-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.completelyNormalSpace required_pos_ch
-- metric-port-bouquet-ordinal: countable-chain-condition = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_ccc required_pos_ch
-- metric-port-bouquet-ordinal: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: first-countable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_firstCountableTopology required_pos_ch
-- metric-port-bouquet-ordinal: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.hasCountableDispersionSet required_pos_ch
-- metric-port-bouquet-ordinal: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-ordinal: homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_homogeneousSpace required_pos_ch
-- metric-port-bouquet-ordinal: limit-point-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ s : Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_limitPointCompact required_pos_ch
-- metric-port-bouquet-ordinal: metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_metacompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_paracompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: perfectly-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_perfectlyNormalSpace required_pos_ch
-- metric-port-bouquet-ordinal: second-category = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-ordinal: separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_separableSpace required_pos_ch
-- metric-port-bouquet-ordinal: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-ordinal: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-ordinal
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-ordinal
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.nontrivial required_pos_ch
-- miller-nyikos-cantor-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-cantor-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: cardinality-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_cardinalityContinuum required_pos_diamond
-- miller-nyikos-cantor-blowup: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_completelyNormalSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_countablyTightSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-cantor-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-cantor-blowup: normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.normalSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: sequentially-discrete = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_sequentiallyDiscreteSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-cantor-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-cantor-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.nontrivial required_pos_diamond
-- miller-scott-arens-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) := inferInstance
-- miller-scott-arens-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.biconnectedSpace required_pos_ch
-- miller-scott-arens-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.countablyMetacompactSpace required_pos_ch
-- miller-scott-arens-attachment: functionally-hausdorff = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_functionallyHausdorffSpace required_pos_ch
-- miller-scott-arens-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_hasCountableDispersionSet required_pos_ch
-- miller-scott-arens-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_hasDispersionPoint required_pos_ch
-- miller-scott-arens-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_not_pseudocompactSpace required_pos_ch
-- miller-scott-arens-attachment: regular = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_regularSpace required_pos_ch
-- miller-scott-arens-attachment: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_secondCountableTopology required_pos_ch
-- miller-scott-arens-attachment: semiregular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_semiregularSpace required_pos_ch
-- miller-scott-arens-attachment: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_not_sigmaCompactSpace required_pos_ch
-- miller-scott-arens-attachment: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_stronglyConnectedSpace required_pos_ch
-- miller-scott-arens-attachment: urysohn = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.t25Space required_pos_ch
-- Condition nonempty of miller-scott-arens-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.nonempty required_pos_ch
-- Condition nontrivial of miller-scott-arens-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.nontrivial required_pos_ch
-- mysior-plane
noncomputable example : TopologicalSpace TopologyByExample.MysiorPlane := inferInstance
-- mysior-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.MysiorPlane = Cardinal.continuum :=
    TopologyByExample.MysiorPlane.cardinality_continuum
-- mysior-plane: cech-complete = true
example : TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.MysiorPlane.cechComplete
-- mysior-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.MysiorPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.MysiorPlane.closedDiscreteContinuum
-- mysior-plane: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MysiorPlane), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MysiorPlane.not_countableChainCondition
-- mysior-plane: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_countablyParacompactSpace
-- mysior-plane: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.CozeroMore.mysior
-- mysior-plane: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane :=
    TopologyByExample.Develop.mysior
-- mysior-plane: discrete = false
example : ¬(DiscreteTopology TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_discreteTopology
-- mysior-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.MysiorPlane :=
    TopologyByExample.MysiorPlane.hasIsolatedPoint
-- mysior-plane: locally-countable = false
example : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_locallyCountable
-- mysior-plane: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.LocalMore.mysior
-- mysior-plane: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: normal = false
example : ¬(NormalSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_normalSpace
-- mysior-plane: para-lindelof = false
example : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_para
-- mysior-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_pseudocompactSpace
-- mysior-plane: realcompact = false
example : ¬(TopologyByExample.RealcompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.CoverMore.mysior
-- mysior-plane: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: t1 = true
example : T1Space TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_weaklyLindelof
-- mysior-plane: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_weaklyLocallyCompactSpace
-- mysior-plane: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- Result mysior-plane/closures-on-the-axis: Closures of open sets on the horizontal axis
noncomputable example := @TopologyByExample.MysiorPlane.eventually_axis_mem_closure
assert_standard_axioms TopologyByExample.MysiorPlane.eventually_axis_mem_closure
-- Condition nonempty of mysior-plane
example : Nonempty TopologyByExample.MysiorPlane :=
    inferInstance
-- omega-one-tail-open-nat-hewitt-star
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailOpenNatHewittStar := inferInstance
-- omega-one-tail-open-nat-hewitt-star: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.injectivelyPathConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_biconnectedSpace
-- omega-one-tail-open-nat-hewitt-star: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailOpenNatHewittStar = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.card_c
-- omega-one-tail-open-nat-hewitt-star: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_coherent
-- omega-one-tail-open-nat-hewitt-star: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_compactSpace
-- omega-one-tail-open-nat-hewitt-star: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_completelyNormalSpace
-- omega-one-tail-open-nat-hewitt-star: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-open-nat-hewitt-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailOpenNatHewittStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_ccc
-- omega-one-tail-open-nat-hewitt-star: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.countablyCompactSpace
-- omega-one-tail-open-nat-hewitt-star: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_extremallyDisconnected
-- omega-one-tail-open-nat-hewitt-star: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-open-nat-hewitt-star: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_frechetUrysohn
-- omega-one-tail-open-nat-hewitt-star: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-open-nat-hewitt-star: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-open-nat-hewitt-star: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-open-nat-hewitt-star: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_locallyInjectivelyPathConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_locallyCompact
-- omega-one-tail-open-nat-hewitt-star: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.locallyPathConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-open-nat-hewitt-star: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailOpenNatHewittStar, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-open-nat-hewitt-star: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailOpenNatHewittStar)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_secondCategory
-- omega-one-tail-open-nat-hewitt-star: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-open-nat-hewitt-star: sequential = true
example : SequentialSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.sequential
-- omega-one-tail-open-nat-hewitt-star: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-open-nat-hewitt-star: t0 = true
example : T0Space TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.t0Space
-- omega-one-tail-open-nat-hewitt-star: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.ultraconnectedSpace
-- omega-one-tail-open-nat-hewitt-star: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-open-nat-hewitt-star: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-open-nat-hewitt-star
example : Nonempty TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.nonempty
-- Condition nontrivial of omega-one-tail-open-nat-hewitt-star
example : Nontrivial TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.nontrivial
-- opc-arens-fort
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.ArensFort) := inferInstance
-- opc-arens-fort: alpha-1 = true
example : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.Alpha.opcArensFort
-- opc-arens-fort: basically-disconnected = false
example : ¬(TopologyByExample.BasicallyDisconnectedSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_basic
-- opc-arens-fort: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_closedRetracts
-- opc-arens-fort: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.MoreEndomorphisms.arens
-- opc-arens-fort: countable-k-network = true
example : TopologyByExample.CountableKNetwork (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.OpcArensFort.countableKNetwork
-- opc-arens-fort: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CozeroMore.opc
-- opc-arens-fort: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CoverMore.arens
-- opc-arens-fort: k2-hausdorff = true
example : TopologyByExample.CompactTests.KTwoHausdorff (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CompactTests.arens_k2h
-- opc-arens-fort: kc-space = false
example : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
-- opc-arens-fort: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_semiHausdorff
-- opc-arens-fort: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_semiregularSpace
-- opc-arens-fort: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_weakHausdorff
-- opc-arens-fort: first-countable = false
example : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.opc_arensFort_character.ge))
-- Result opc-arens-fort/compact-sets-finite: Compact subsets of the Arens–Fort space are finite
noncomputable example := @TopologyByExample.ArensFort.finite_of_isCompact
assert_standard_axioms TopologyByExample.ArensFort.finite_of_isCompact
-- Result opc-arens-fort/regular-open-sets-contain-p: Regular open sets containing $\infty$ contain $p$
noncomputable example := @TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
assert_standard_axioms TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
-- Condition nonempty of opc-arens-fort
example : Nonempty (OnePoint TopologyByExample.ArensFort) :=
    inferInstance
-- opc-hewitt-condensed-comb
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittCondensedComb := inferInstance
-- opc-hewitt-condensed-comb: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.injectivelyPathConnectedSpace
-- opc-hewitt-condensed-comb: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-condensed-comb
example : Nonempty TopologyByExample.OpcHewittCondensedComb :=
    inferInstance
-- Condition nontrivial of opc-hewitt-condensed-comb
example : Nontrivial TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.nontrivial
-- open-nat-bernstein-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OpenNatBernsteinIndiscrete := inferInstance
-- open-nat-bernstein-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_injectivelyPathConnectedSpace
-- open-nat-bernstein-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_biconnectedSpace
-- open-nat-bernstein-indiscrete: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenNatBernsteinIndiscrete = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.open_bernstein
-- open-nat-bernstein-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.coherentSpace
-- open-nat-bernstein-indiscrete: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.completelyNormalSpace
-- open-nat-bernstein-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-bernstein-indiscrete: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_countablyMetacompactSpace
-- open-nat-bernstein-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-bernstein-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_hasCountableDispersionSet
-- open-nat-bernstein-indiscrete: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_locallyCompactSpace
-- open-nat-bernstein-indiscrete: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.locallyConnectedSpace
-- open-nat-bernstein-indiscrete: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_locallyPathConnectedSpace
-- open-nat-bernstein-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_locallyRelativelyCompactSpace
-- open-nat-bernstein-indiscrete: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatBernsteinIndiscrete)) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_secondCategory
-- open-nat-bernstein-indiscrete: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.secondCountableTopology
-- open-nat-bernstein-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_semiregularSpace
-- open-nat-bernstein-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_t0Space
-- open-nat-bernstein-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.ultraconnectedSpace
-- open-nat-bernstein-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-bernstein-indiscrete
example : Nonempty TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.nonempty
-- Condition nontrivial of open-nat-bernstein-indiscrete
example : Nontrivial TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.nontrivial
-- poset-two-zeros
noncomputable example : TopologicalSpace TopologyByExample.PosetTwoZeros := inferInstance
-- poset-two-zeros: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: artinian = true
example : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.artinian
-- poset-two-zeros: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_biconnected
-- poset-two-zeros: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
-- poset-two-zeros: compact = true
example : CompactSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.compactSpace
-- poset-two-zeros: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
-- poset-two-zeros: countable = true
example : Countable TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: d-space = true
example : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
-- poset-two-zeros: finite = false
example : ¬(Finite TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
-- poset-two-zeros: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.CutMore.twoZeros
-- poset-two-zeros: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.preirreducibleSpace
-- poset-two-zeros: normal = true
example : NormalSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.normalSpace
-- poset-two-zeros: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.scatteredSpace
-- Condition nonempty of poset-two-zeros
example : Nonempty TopologyByExample.PosetTwoZeros :=
    inferInstance
-- punctured-open-interval-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (ℝ ⊕ ℝ)) := inferInstance
-- punctured-open-interval-open-extension: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ ⊕ ℝ)) :=
    TopologyByExample.injectivelyPathConnectedSpace_openExtension_realSum
-- punctured-real-power
noncomputable example : TopologicalSpace TopologyByExample.AntipodalSequences.Punctured := inferInstance
-- punctured-real-power: contractible = true
example : ContractibleSpace TopologyByExample.AntipodalSequences.Punctured :=
    TopologyByExample.AntipodalSequences.punctured_contractible
-- punctured-real-power: polish = true
example : TopologicalSpace.SeparableSpace TopologyByExample.AntipodalSequences.Punctured ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AntipodalSequences.Punctured :=
    TopologyByExample.AntipodalSequences.punctured_polish
-- Condition nonempty of punctured-real-power
example : Nonempty TopologyByExample.AntipodalSequences.Punctured :=
    TopologyByExample.AntipodalSequences.punctured_nonempty
-- Condition nontrivial of punctured-real-power
example : Nontrivial TopologyByExample.AntipodalSequences.Punctured :=
    TopologyByExample.AntipodalSequences.punctured_nontrivial
-- punctured-sigma-product-real-lines
noncomputable example : TopologicalSpace TopologyByExample.MarkedSupports.Space := inferInstance
-- punctured-sigma-product-real-lines: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MarkedSupports.Space) :=
    TopologyByExample.MarkedSupports.fails
-- punctured-sigma-product-real-lines: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.MarkedSupports.Space :=
    TopologyByExample.MarkedSupports.embed
-- punctured-sigma-product-real-lines: normal = false
example : ¬(NormalSpace TopologyByExample.MarkedSupports.Space) :=
    TopologyByExample.MarkedSupports.not_normal
-- Condition nonempty of punctured-sigma-product-real-lines
example : Nonempty TopologyByExample.MarkedSupports.Space :=
    inferInstance
-- Condition nontrivial of punctured-sigma-product-real-lines
example : Nontrivial TopologyByExample.MarkedSupports.Space :=
    inferInstance
-- real-indexed-sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.ContinuumSequentialFan := inferInstance
-- real-indexed-sequential-fan: cardinality-c = true
example : Cardinal.mk TopologyByExample.ContinuumSequentialFan = Cardinal.continuum :=
    TopologyByExample.ContinuumSequentialFan.card_eq_continuum
-- real-indexed-sequential-fan: p-space = false
example : ¬(TopologyByExample.PSpace TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.ContinuumSequentialFan.not_pSpace
-- real-indexed-sequential-fan: t2 = true
example : T2Space TopologyByExample.ContinuumSequentialFan :=
    inferInstance
-- real-indexed-sequential-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.ContinuumSequentialFan.not_weightAtMostContinuum
-- real-indexed-sequential-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ContinuumSequentialFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.real_cellularity))
-- real-indexed-sequential-fan: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.ContinuumSequentialFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.real_extent))
-- real-indexed-sequential-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.ContinuumSequentialFan) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.LargeFans.real_character.ge))
-- real-indexed-sequential-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.real_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- real-indexed-sequential-fan: gdelta-points = true
example : ∀ x : TopologyByExample.ContinuumSequentialFan, IsGδ ({x} : Set TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.LargeFans.real_pseudocharacter)
-- real-indexed-sequential-fan: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.real_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- Condition nonempty of real-indexed-sequential-fan
example : Nonempty TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.ContinuumSequentialFan.instNonempty
-- Condition nontrivial of real-indexed-sequential-fan
example : Nontrivial TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.ContinuumSequentialFan.instNontrivial
-- real-projective-plane
noncomputable example : TopologicalSpace TopologyByExample.RealProjectivePlane := inferInstance
-- real-projective-plane: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
-- real-projective-plane: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
-- real-projective-plane: bihomogeneous = true
example : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
-- real-projective-plane: compact = true
example : CompactSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.compactSpace
-- real-projective-plane: contractible = false
example : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
-- real-projective-plane: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
-- real-projective-plane: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
-- real-projective-plane: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
-- real-projective-plane: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.euclideanEmbeddable
-- real-projective-plane: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
-- real-projective-plane: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
-- real-projective-plane: finite = false
example : ¬(Finite TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.RealProjectivePlane.not_finite
-- real-projective-plane: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_finitelyGeneratedHomology
-- real-projective-plane: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
-- real-projective-plane: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
-- real-projective-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
-- real-projective-plane: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
-- real-projective-plane: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.locallyInjectivelyPathConnectedSpace
-- real-projective-plane: locally-n-euclidean = true
example : TopologyByExample.LocalModels.Fixed false TopologyByExample.RealProjectivePlane :=
    TopologyByExample.LocalModels.projective
-- real-projective-plane: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.LocalOrder.projectivePlane
-- real-projective-plane: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.metrizableSpace
-- real-projective-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
-- real-projective-plane: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_rationallyAcyclic
-- real-projective-plane: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
-- real-projective-plane: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
-- real-projective-plane: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeHomology
-- real-projective-plane: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
-- real-projective-plane: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_trivialFirstHomology
-- Result real-projective-plane/sphere-quotient: The quotient of the sphere by antipodal points
noncomputable example := @TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
assert_standard_axioms TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
-- Condition nonempty of real-projective-plane
example : Nonempty TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nonempty
-- Condition nontrivial of real-projective-plane
example : Nontrivial TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nontrivial
-- reciprocal-deletion-plus-point
noncomputable example : TopologicalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit) := inferInstance
-- reciprocal-deletion-plus-point: linearly-orderable = false
example : ¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder) :=
    TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
-- rigid-real-power
noncomputable example : TopologicalSpace TopologyByExample.RigidRealPower := inferInstance
-- rigid-real-power: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
-- rigid-real-power: contractible = true
example : ContractibleSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.contractibleSpace
-- rigid-real-power: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_fixedPointProperty
-- rigid-real-power: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
-- rigid-real-power: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.locallyConnectedSpace
-- rigid-real-power: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
-- rigid-real-power: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.rigidSpace
-- rigid-real-power: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.separableSpace
-- rigid-real-power: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_sigmaCompactSpace
-- rigid-real-power: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of rigid-real-power
example : Nonempty TopologyByExample.RigidRealPower :=
    @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
-- Condition nontrivial of rigid-real-power
example : Nontrivial TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.nontrivial
-- scattered-double-interval
noncomputable example : TopologicalSpace TopologyByExample.ScatteredDoubleInterval := inferInstance
-- scattered-double-interval: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_biconnectedSpace
-- scattered-double-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.ScatteredDoubleInterval = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.mk_eq_continuum
-- scattered-double-interval: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.coherentSpace
-- scattered-double-interval: connected = true
example : PreconnectedSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.ScatteredDoubleInterval.preconnectedSpace
-- scattered-double-interval: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ScatteredDoubleInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_ccc
-- scattered-double-interval: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_countablyMetacompactSpace
-- scattered-double-interval: first-countable = true
example : FirstCountableTopology TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.firstCountableTopology
-- scattered-double-interval: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_hasCountableDispersionSet
-- scattered-double-interval: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.ScatteredDoubleInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_limitPointCompact
-- scattered-double-interval: lindelof = false
example : ¬(LindelofSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_lindelofSpace
-- scattered-double-interval: normal = false
example : ¬(NormalSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_normalSpace
-- scattered-double-interval: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.pseudocompactSpace
-- scattered-double-interval: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.ScatteredDoubleInterval.scatteredSpace
-- scattered-double-interval: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_semiregularSpace
-- scattered-double-interval: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_sigmaLocallyFiniteBase
-- scattered-double-interval: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_stronglyConnectedSpace
-- scattered-double-interval: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-double-interval
example : Nonempty TopologyByExample.ScatteredDoubleInterval :=
    inferInstance
-- Condition nontrivial of scattered-double-interval
example : Nontrivial TopologyByExample.ScatteredDoubleInterval :=
    inferInstance
-- scattered-plane-two-line-quotient
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHScattered.Double required_pos_ch) := inferInstance
-- scattered-plane-two-line-quotient: first-countable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHScattered.Double required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_not_firstCountableTopology required_pos_ch
-- scattered-plane-two-line-quotient: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: scattered = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_separableSpace required_pos_ch
-- scattered-plane-two-line-quotient: sequential = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_sequentialSpace required_pos_ch
-- scattered-plane-two-line-quotient: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: totally-separated = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.CHScattered.Double required_pos_ch)) :=
    TopologyByExample.CHScattered.Double.not_totallySeparatedSpace required_pos_ch
-- Condition nonempty of scattered-plane-two-line-quotient
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- Condition nontrivial of scattered-plane-two-line-quotient
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scheduled-line
noncomputable example : TopologicalSpace TopologyByExample.ScheduledLine.Space := inferInstance
-- scheduled-line: countable-dimensional = false
example : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ScheduledLine.Space) :=
    TopologyByExample.ScheduledLine.not_countableDimensional
-- scheduled-line: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.ScheduledLine.Space ℝ :=
    TopologyByExample.ScheduledLine.charts
-- scheduled-line: t1 = true
example : T1Space TopologyByExample.ScheduledLine.Space :=
    inferInstance
-- Result scheduled-line/branches: Each branch is an open line
noncomputable example := @TopologyByExample.ScheduledLine.embedding
assert_standard_axioms TopologyByExample.ScheduledLine.embedding
-- Result scheduled-line/no-hausdorff-cover: An obstruction to countable covers by Hausdorff subspaces
noncomputable example := @TopologyByExample.ScheduledLine.no_cover
assert_standard_axioms TopologyByExample.ScheduledLine.no_cover
-- Condition nonempty of scheduled-line
example : Nonempty TopologyByExample.ScheduledLine.Space :=
    inferInstance
-- Condition nontrivial of scheduled-line
example : Nontrivial TopologyByExample.ScheduledLine.Space :=
    inferInstance
-- sequential-fan-times-rationals
noncomputable example : TopologicalSpace (TopologyByExample.SequentialFan × ℚ) := inferInstance
-- sequential-fan-times-rationals: sequential = false
example : ¬(SequentialSpace (TopologyByExample.SequentialFan × ℚ)) :=
    TopologyByExample.CoreProductTransfers.sequentialFanTimesRationals_not_sequentialSpace
-- sequential-fan-times-rationals: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.SequentialFan × ℚ)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_rat.ge))
-- Condition nonempty of sequential-fan-times-rationals
example : Nonempty (TopologyByExample.SequentialFan × ℚ) :=
    inferInstance
-- sierpinski-square
noncomputable example : TopologicalSpace (Prop × Prop) := inferInstance
-- sierpinski-square: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
-- sierpinski-square: completely-normal = false
example : ¬(CompletelyNormalSpace (Prop × Prop)) :=
    TopologyByExample.SierpinskiSquare.not_completelyNormalSpace
-- sierpinski-square: door = false
example : ¬(TopologyByExample.DoorSpace (Prop × Prop)) :=
    TopologyByExample.SierpinskiSquare.not_door
-- sierpinski-square: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
-- sierpinski-square: rigid = false
example : ¬(TopologyByExample.RigidSpace (Prop × Prop)) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
-- sierpinski-square: at-least-four-points = true
example : 4 ≤ Cardinal.mk (Prop × Prop) :=
    by rw [TopologyByExample.Cardinals.Sizes.sierpinskiSquare]
-- Result sierpinski-square/diamond-poset: The Alexandrov topology of the diamond
noncomputable example := @TopologyByExample.SierpinskiSquare.isUpperSet
assert_standard_axioms TopologyByExample.SierpinskiSquare.isUpperSet
-- single-ultrafilter-square
noncomputable example : TopologicalSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) := inferInstance
-- single-ultrafilter-square: extremally-disconnected = false
example : ¬(ExtremallyDisconnected (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    TopologyByExample.CoreProductTransfers.singleUltrafilterSquare_not_extremallyDisconnected
-- single-ultrafilter-square: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.singleSquare_character.ge))
-- Condition nonempty of single-ultrafilter-square
example : Nonempty (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    ⟨(none, none)⟩
-- sphere-cross-three-sphere
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := inferInstance
-- sphere-cross-three-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
    TopologyByExample.SphereManifolds.ThreeSphere.eulerProduct
-- sphere-cross-three-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
    TopologyByExample.SphereManifolds.ThreeSphere.productHomology
-- suslin-parovicenko-interval
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-parovicenko-interval: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.compactSpace
-- suslin-parovicenko-interval: connected = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_preconnectedSpace
-- suslin-parovicenko-interval: hereditarily-paracompact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.hereditarilyParacompactSpace
-- suslin-parovicenko-interval: hereditarily-separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_hereditarilySeparableSpace
-- suslin-parovicenko-interval: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.perfectlyNormalSpace
-- suslin-parovicenko-interval: scattered = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_scatteredSpace
-- suslin-parovicenko-interval: separable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.separableSpace
-- suslin-parovicenko-interval: t2 = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.t2Space
-- suslin-parovicenko-interval: zero-dimensional = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_zeroDimensionalSpace
-- Condition nonempty of suslin-parovicenko-interval
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.nonempty
-- Condition nontrivial of suslin-parovicenko-interval
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.nontrivial
-- swingle-scott-local
noncomputable example : TopologicalSpace TopologyByExample.SwingleScottLocal := inferInstance
-- swingle-scott-local: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.biconnectedSpace
-- swingle-scott-local: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwingleScottLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.cardinalityAtMostTwoToContinuum
-- swingle-scott-local: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwingleScottLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_cardinalityContinuum
-- swingle-scott-local: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwingleScottLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.countableChainCondition
-- swingle-scott-local: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_countablyTightSpace
-- swingle-scott-local: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_countablyMetacompactSpace
-- swingle-scott-local: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_functionallyHausdorffSpace
-- swingle-scott-local: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_hasDispersionPoint
-- swingle-scott-local: lindelof = false
example : ¬(LindelofSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_lindelofSpace
-- swingle-scott-local: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_pseudocompactSpace
-- swingle-scott-local: regular = false
example : ¬(RegularSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_regularSpace
-- swingle-scott-local: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleScottLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_secondCategory
-- swingle-scott-local: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_semiregularSpace
-- swingle-scott-local: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_sequentiallyDiscreteSpace
-- swingle-scott-local: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_stronglyConnectedSpace
-- swingle-scott-local: urysohn = true
example : T25Space TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.t25Space
-- Condition nonempty of swingle-scott-local
example : Nonempty TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.nonempty
-- Condition nontrivial of swingle-scott-local
example : Nontrivial TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.nontrivial
-- three-point-discrete
noncomputable example : TopologicalSpace TopologyByExample.ThreePointDiscrete := inferInstance
-- three-point-discrete: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) :=
    TopologyByExample.ThreePointDiscrete.not_abelian
-- three-point-discrete: discrete = true
example : DiscreteTopology TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-point-discrete: finite = true
example : Finite TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-point-discrete: at-least-three-points = true
example : 3 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete :=
    by rw [TopologyByExample.SmallCardinalities.fin_three]
-- three-point-discrete: at-least-four-points = false
example : ¬(4 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete) :=
    by rw [TopologyByExample.SmallCardinalities.fin_three]; norm_num
-- Condition nonempty of three-point-discrete
example : Nonempty TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- Condition nontrivial of three-point-discrete
example : Nontrivial TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WThree := inferInstance
-- three-sphere-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.compact
-- three-sphere-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.connected
-- three-sphere-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.cw
-- three-sphere-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.euler
-- three-sphere-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree) :=
    TopologyByExample.Wild.WThree.orbits
-- three-sphere-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree) :=
    TopologyByExample.Wild.WThree.fpp
-- three-sphere-oscillating-wedge: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hspace
-- three-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hfpp
-- three-sphere-oscillating-wedge: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.simply
-- three-sphere-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hom
-- Condition nonempty of three-sphere-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WThree :=
    inferInstance
-- two-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
-- two-rigid-dendrites: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
-- two-rigid-dendrites: finite-homeomorphism-group = true
example : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
-- two-rigid-dendrites: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
-- two-rigid-dendrites: rigid = false
example : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
-- ultrafilter-corkscrew-tree-irregular-lattice
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice := inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.biconnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- ultrafilter-corkscrew-tree-irregular-lattice: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_ccc
-- ultrafilter-corkscrew-tree-irregular-lattice: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: countable = false
example : ¬(Countable TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.DispersionCardinality.irregularTree_not_countable
-- ultrafilter-corkscrew-tree-irregular-lattice: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-irregular-lattice: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-irregular-lattice: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-irregular-lattice: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_metacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: regular = false
example : ¬(RegularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_regularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_secondCategory
-- ultrafilter-corkscrew-tree-irregular-lattice: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_semiregularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_subsingleton
-- ultrafilter-corkscrew-tree-irregular-lattice: urysohn = true
example : T25Space TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.t25Space
-- Result ultrafilter-corkscrew-tree-irregular-lattice/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.irregularTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.irregularTree_card
-- Condition nonempty of ultrafilter-corkscrew-tree-irregular-lattice
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-irregular-lattice
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    inferInstance
-- ultrafilter-levels
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterLevels.Space := inferInstance
-- ultrafilter-levels: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.UltrafilterLevels.Space :=
    TopologyByExample.UltrafilterLevels.anticompact
-- ultrafilter-levels: countable = false
example : ¬(Countable TopologyByExample.UltrafilterLevels.Space) :=
    TopologyByExample.UltrafilterLevels.not_countable
-- ultrafilter-levels: rothberger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.UltrafilterLevels.Space) :=
    TopologyByExample.UltrafilterLevels.not_rothberger
-- ultrafilter-levels: sigma-relatively-compact = true
example : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.UltrafilterLevels.Space :=
    TopologyByExample.UltrafilterLevels.relative
-- ultrafilter-levels: t1 = true
example : T1Space TopologyByExample.UltrafilterLevels.Space :=
    inferInstance
-- Result ultrafilter-levels/interval: A map onto a real interval
noncomputable example := @TopologyByExample.UltrafilterLevels.interval
assert_standard_axioms TopologyByExample.UltrafilterLevels.interval
-- Result ultrafilter-levels/bounded: Relatively compact sets have bounded height
noncomputable example := @TopologyByExample.UltrafilterLevels.bounded
assert_standard_axioms TopologyByExample.UltrafilterLevels.bounded
-- Result ultrafilter-levels/separation: Separating the compact cover games
noncomputable example := @TopologyByExample.UltrafilterLevels.separation
assert_standard_axioms TopologyByExample.UltrafilterLevels.separation
-- Condition nonempty of ultrafilter-levels
example : Nonempty TopologyByExample.UltrafilterLevels.Space :=
    inferInstance
-- Condition nontrivial of ultrafilter-levels
example : Nontrivial TopologyByExample.UltrafilterLevels.Space :=
    inferInstance
-- uniform-cone-bing-example-h
noncomputable example : TopologicalSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) := inferInstance
-- uniform-cone-bing-example-h: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space)) :=
    TopologyByExample.BingExampleHCone.not_countablyTightSpace
-- uniform-cone-bing-example-h: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space)) :=
    TopologyByExample.BingExampleHCone.not_metacompactSpace
-- Condition nonempty of uniform-cone-bing-example-h
example : Nonempty (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) :=
    inferInstance
-- Condition nontrivial of uniform-cone-bing-example-h
example : Nontrivial (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.UniformCone.nontrivial
-- wheel-detached-spokes
noncomputable example : TopologicalSpace TopologyByExample.WheelDetachedSpokes := inferInstance
-- wheel-detached-spokes: connected = true
example : PreconnectedSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.preconnectedSpace
-- wheel-detached-spokes: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.CutMore.wheelEnd
-- wheel-detached-spokes: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.EuclideanEmbeddable.planar
-- wheel-detached-spokes: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.wheelDetachedSpokes_hasCountableDispersionSet
-- wheel-detached-spokes: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.CutMore.wheel
-- wheel-detached-spokes: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace
-- wheel-detached-spokes: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.WheelDetachedSpokes :=
    inferInstance
-- wheel-detached-spokes: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace
-- wheel-detached-spokes: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.WheelDetachedSpokes)) :=
    TopologyByExample.WheelDetachedSpokes.not_not_isMeagre_univ
-- wheel-detached-spokes: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.sigmaCompactSpace
-- wheel-detached-spokes: sigma-connected = false
example : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.RadialMore.wheel
-- wheel-detached-spokes: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_totallyPathDisconnectedSpace
-- Result wheel-detached-spokes/spoke-nowhere-dense: Each spoke is nowhere dense
noncomputable example := @TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
assert_standard_axioms TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
-- Condition nonempty of wheel-detached-spokes
example : Nonempty TopologyByExample.WheelDetachedSpokes :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces13
