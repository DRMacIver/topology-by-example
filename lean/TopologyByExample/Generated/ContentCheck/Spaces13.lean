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
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FedorchukSpine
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
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ScatteredDoubleInterval
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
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
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRP2Antipodal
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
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
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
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

namespace TopologyByExample.Generated.ContentCheck.Spaces13

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- bridge-tree-plank-ordinal
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.PlankOrdinal := inferInstance
-- bridge-tree-plank-ordinal: biconnected = true
public theorem certb3d7f2ee05a43076 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.biconnectedSpace
-- bridge-tree-plank-ordinal: cardinality-c = true
public theorem certe12692bcba50a879 : Cardinal.mk TopologyByExample.BridgeProfiles.PlankOrdinal = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.treeCard
-- bridge-tree-plank-ordinal: closed-discrete-continuum = true
public theorem cert63b8941d647e81f8 : ∃ s : Set TopologyByExample.BridgeProfiles.PlankOrdinal, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank-ordinal: completely-normal = false
public theorem cert2b85e67210998f4f : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_completelyNormalSpace
-- bridge-tree-plank-ordinal: countable-chain-condition = false
public theorem certa74de30c8e5ae69d : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.PlankOrdinal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank-ordinal: countable-tightness = false
public theorem cert971775b893fefca7 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_tightness
-- bridge-tree-plank-ordinal: countably-metacompact = true
public theorem cert3e23a05db80f2ab7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.countablyMetacompactSpace
-- bridge-tree-plank-ordinal: fully-t4 = false
public theorem cert410ebeb031b73f4f : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_fullyT4Space
-- bridge-tree-plank-ordinal: has-countable-dispersion-set = true
public theorem cert346298947b82d9f5 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank-ordinal: has-dispersion-point = false
public theorem cert8dc886d9c01fd263 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_hasDispersionPoint
-- bridge-tree-plank-ordinal: has-nontrivial-convergent-sequence = true
public theorem cert2db627524bccfe9f : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank-ordinal: homeomorphism-fixed-point-property = true
public theorem cert4a9b49a7c786c92d : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank-ordinal: metacompact = false
public theorem cert829b921969c35fe0 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_metacompactSpace
-- bridge-tree-plank-ordinal: normal = true
public theorem cert5a9458e085daa92f : NormalSpace TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.normalSpace
-- bridge-tree-plank-ordinal: paracompact = false
public theorem certb2ca5041f4911d3a : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_paracompactSpace
-- bridge-tree-plank-ordinal: radial = false
public theorem certa108572540011632 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank-ordinal: second-category = false
public theorem cert1779330042c0dbb2 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.PlankOrdinal)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank-ordinal: sequentially-discrete = false
public theorem certaa3dbf0c9f995281 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.PlankOrdinal) :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.not_sequentiallyDiscreteSpace
-- bridge-tree-plank-ordinal: t2 = true
public theorem cert2fa36afce35c8856 : T2Space TopologyByExample.BridgeProfiles.PlankOrdinal :=
    TopologyByExample.BridgeProfiles.PlankOrdinal.t2Space
-- Condition nonempty of bridge-tree-plank-ordinal
public theorem cert1bc7c89a5c4b6f6e : Nonempty TopologyByExample.BridgeProfiles.PlankOrdinal :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank-ordinal
public theorem certf139eb5a0066ef2e : Nontrivial TopologyByExample.BridgeProfiles.PlankOrdinal :=
    inferInstance
-- circle-cross-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTube := inferInstance
-- circle-cross-sphere-oscillating-wedge: abelian-fundamental-group = true
public theorem cert0fcef5fda8bc72f4 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.abelian
-- circle-cross-sphere-oscillating-wedge: aspherical = false
public theorem certdb212522cdc84343 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.asph
-- circle-cross-sphere-oscillating-wedge: compact = true
public theorem certdd4b1e83d0b12ae8 : CompactSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.compact
-- circle-cross-sphere-oscillating-wedge: connected = true
public theorem cert619ba41e0556b0f7 : PreconnectedSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.connected
-- circle-cross-sphere-oscillating-wedge: cw-complex = true
public theorem certe9355b955d46eda5 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.cw
-- circle-cross-sphere-oscillating-wedge: euler-characteristic-zero = true
public theorem cert3f45e6c94d6d4532 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.euler
-- circle-cross-sphere-oscillating-wedge: finite-fundamental-group = false
public theorem certb0e55fe6de7529ce : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.finite
-- circle-cross-sphere-oscillating-wedge: finitely-many-orbits = false
public theorem cert41f26a716d6e97de : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.orbits
-- circle-cross-sphere-oscillating-wedge: fixed-point-property = false
public theorem cert4e2f7c5711d6e937 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.fpp
-- circle-cross-sphere-oscillating-wedge: h-space = false
public theorem cert9033b59918f8fe53 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube) :=
    TopologyByExample.Wild.WTube.hspace
-- circle-cross-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem certf8ad534333d0e896 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.hfpp
-- circle-cross-sphere-oscillating-wedge: torsion-free-fundamental-group = true
public theorem certd78341bbc1584403 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.torsion
-- circle-cross-sphere-oscillating-wedge: torsion-free-homology = true
public theorem certe00bb0a2c559e89a : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube :=
    TopologyByExample.Wild.WTube.hom
-- Condition nonempty of circle-cross-sphere-oscillating-wedge
public theorem certe2c55439a67a81f0 : Nonempty TopologyByExample.Wild.WTube :=
    inferInstance
-- circle-cross-tailed-figure-eight-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WLoops := inferInstance
-- circle-cross-tailed-figure-eight-oscillating-wedge: abelian-fundamental-group = false
public theorem cert79d4c79d290a15bd : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.abelian
-- circle-cross-tailed-figure-eight-oscillating-wedge: aspherical = true
public theorem cert8c05948260b4c49d : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.asph
-- circle-cross-tailed-figure-eight-oscillating-wedge: compact = true
public theorem certfa80bd0bbde6d450 : CompactSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.compact
-- circle-cross-tailed-figure-eight-oscillating-wedge: connected = true
public theorem cert0081c6acab30cf70 : PreconnectedSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.connected
-- circle-cross-tailed-figure-eight-oscillating-wedge: cw-complex = true
public theorem certe69cd5880b6a01a5 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.cw
-- circle-cross-tailed-figure-eight-oscillating-wedge: euler-characteristic-zero = true
public theorem cert93953ac6fdb234c2 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.euler
-- circle-cross-tailed-figure-eight-oscillating-wedge: finitely-many-orbits = false
public theorem cert1b34baecfec7b0f3 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.orbits
-- circle-cross-tailed-figure-eight-oscillating-wedge: fixed-point-property = false
public theorem cert443e7f6e4e198ae0 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.fpp
-- circle-cross-tailed-figure-eight-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert816f6b483bb62614 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.hfpp
-- circle-cross-tailed-figure-eight-oscillating-wedge: torsion-free-fundamental-group = true
public theorem cert72b21e56b1a310db : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.torsion
-- circle-cross-tailed-figure-eight-oscillating-wedge: torsion-free-homology = true
public theorem cert8480e7fa8d18a638 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops :=
    TopologyByExample.Wild.WLoops.hom
-- circle-cross-tailed-figure-eight-oscillating-wedge: trivial-first-homology = false
public theorem certc74bbcb1320cf2c7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops) :=
    TopologyByExample.Wild.WLoops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-oscillating-wedge
public theorem cert3b7d601aa9cf6a42 : Nonempty TopologyByExample.Wild.WLoops :=
    inferInstance
-- closed-half-plane
noncomputable example : TopologicalSpace (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
-- closed-half-plane: contractible = true
public theorem certcc9228330e6e0349 : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_contractible
-- closed-half-plane: countable-dense-homogeneous = false
public theorem certefbac3648936ca17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
-- closed-half-plane: dim-at-most-one = false
public theorem certc6e7c0e570bd1b48 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_closedHalfPlane
-- closed-half-plane: embeddable-in-real-line = false
public theorem cert89ad969e6ab8212e : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_embeddableInRealLine
-- closed-half-plane: finite-dimensional = true
public theorem certd9f120202d9c2eb7 : TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_finiteDimensional
-- closed-half-plane: fixed-point-property = false
public theorem certc283c224fbd91c21 : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
-- closed-half-plane: has-countable-dispersion-set = false
public theorem cert71fa706ce7579fd6 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_hasCountableDispersionSet
-- closed-half-plane: homogeneous = false
public theorem cert04431b2b3cfe0fc0 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
-- closed-half-plane: locally-euclidean = false
public theorem cert0e820cd34e0733a6 : ¬(TopologyByExample.LocalModels.Variable false (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.LocalMore.closedPlane
-- closed-half-plane: locally-orderable = false
public theorem cert692bc356804d8d96 : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.LocalOrder.halfPlane
-- Result closed-half-plane/homeomorphic-to-half-plane: Homeomorphic to a closed half-plane
noncomputable example := @TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
assert_standard_axioms TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
-- closed-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ClosedTopologistsSineCurve := inferInstance
-- closed-topologists-sine-curve: compact = true
public theorem certdbe315cecd07c7bd : CompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
-- closed-topologists-sine-curve: completely-metrizable = true
public theorem cert84c551fad49547ce : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
-- closed-topologists-sine-curve: connected = true
public theorem cert9b9fc9856d45e176 : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
-- closed-topologists-sine-curve: embeddable-in-euclidean-space = true
public theorem certa9ad639f709cee1e : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- closed-topologists-sine-curve: embeddable-in-real-line = false
public theorem cert0427cad272576842 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
-- closed-topologists-sine-curve: finitely-generated-homology = true
public theorem certd27cff0e650c023a : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_finitelyGeneratedHomologySpace
-- closed-topologists-sine-curve: finitely-many-orbits = true
public theorem cert92422dc5682f006a : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.HomeoGroups.SineOrbits.closed_finitelyManyOrbits
-- closed-topologists-sine-curve: fixed-point-property = true
public theorem cert9cccf3eea17d2256 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
-- closed-topologists-sine-curve: has-countable-dispersion-set = true
public theorem cert519bcac0d2c972d0 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
-- closed-topologists-sine-curve: has-cut-point = true
public theorem cert39a690a846c799e6 : TopologyByExample.HasCutPoint TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.CutMore.closedSine
-- closed-topologists-sine-curve: homogeneous = false
public theorem cert3a68303179fd1e3b : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
-- closed-topologists-sine-curve: locally-connected = false
public theorem cert9b4295049845d204 : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
-- closed-topologists-sine-curve: open-path-components = false
public theorem certefbd156abe94a78b : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ClosedTopologistsSineCurve)) :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_not_openPathComponents
-- closed-topologists-sine-curve: path-connected = false
public theorem cert98b994c0af42d4ef : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
-- closed-topologists-sine-curve: rigid = false
public theorem certcba236a73bccb189 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
-- closed-topologists-sine-curve: semilocally-simply-connected = true
public theorem cert1bfdfafbfa3fec7a : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.closedSine
-- closed-topologists-sine-curve: torsion-free-homology = true
public theorem certc2072b8f8b19378b : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_torsionFreeHomologySpace
-- closed-topologists-sine-curve: totally-path-disconnected = false
public theorem cert430e69fa77f50cc0 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
-- closed-topologists-sine-curve: trivial-first-homology = true
public theorem certc295828b5c22cc18 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.SatW1SineCurve.closedSineCurve_trivialFirstHomologySpace
-- Result closed-topologists-sine-curve/closure-of-the-graph: The closed sine curve is the closure of the graph
noncomputable example := @TopologyByExample.SineCurves.closure_graph
assert_standard_axioms TopologyByExample.SineCurves.closure_graph
-- Result closed-topologists-sine-curve/path-components: The path components are the graph and the segment
noncomputable example := @TopologyByExample.ClosedTopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.ClosedTopologistsSineCurve.joined_iff
-- Condition nonempty of closed-topologists-sine-curve
public theorem certc780ceffcd17763f : Nonempty TopologyByExample.ClosedTopologistsSineCurve :=
    inferInstance
-- compact-cubes
noncomputable example : TopologicalSpace TopologyByExample.CompactCubes := inferInstance
-- compact-cubes: compact = true
public theorem cert7dbc0953c2b658bb : CompactSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.compactSpace
-- compact-cubes: completely-metrizable = true
public theorem certf9463e154cb9ce8f : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
-- compact-cubes: connected = false
public theorem cert8ffcca9866bea534 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_preconnectedSpace
-- compact-cubes: countable-dense-homogeneous = false
public theorem cert04b667060eed2593 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
-- compact-cubes: countable-dimensional = true
public theorem cert19bc21f64e04bd61 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.countableDimensionalSpace
-- compact-cubes: embeddable-in-real-line = false
public theorem certe5479229fec1e039 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_embeddableInRealLine
-- compact-cubes: finite-dimensional = false
public theorem cert2247960732b1bf42 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
-- compact-cubes: has-countable-dispersion-set = false
public theorem cert912ba1a19af87afb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_hasCountableDispersionSet
-- compact-cubes: has-isolated-point = false
public theorem certb5c54e9c8b401a2a : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_hasIsolatedPoint
-- compact-cubes: homogeneous = false
public theorem cert59c07d22760058df : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_homogeneousSpace
-- compact-cubes: locally-connected = false
public theorem certcf6041336d928f17 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_locallyConnectedSpace
-- compact-cubes: punctiform = false
public theorem cert188e2f90592173f5 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_punctiformSpace
-- compact-cubes: rigid = false
public theorem certa98526c62f684caa : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.CompactCubes.not_rigidSpace
-- compact-cubes: second-countable = true
public theorem cert8eb833a82253769d : SecondCountableTopology TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.secondCountableTopology
-- compact-cubes: t2 = true
public theorem cert002df9b7a989dc16 : T2Space TopologyByExample.CompactCubes :=
    TopologyByExample.CompactCubes.t2Space
-- compact-cubes: totally-path-disconnected = false
public theorem cert80d6847cd1d84067 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) :=
    TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
-- Condition nonempty of compact-cubes
public theorem cert04c9cb7abc959964 : Nonempty TopologyByExample.CompactCubes :=
    inferInstance
-- Condition nontrivial of compact-cubes
public theorem certe41f27c3070f7614 : Nontrivial TopologyByExample.CompactCubes :=
    inferInstance
-- connected-lexicographic-cube-kappa
noncomputable example : TopologicalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := inferInstance
-- connected-lexicographic-cube-kappa: cardinality-at-most-c = false
public theorem cert568762ef678c76f9 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
-- connected-lexicographic-cube-kappa: compact = true
public theorem cert4314d316667c21fe : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
-- connected-lexicographic-cube-kappa: connected = true
public theorem cert52d92e4b43e15cab : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
-- connected-lexicographic-cube-kappa: has-countable-dispersion-set = false
public theorem cert074ed7232857af6f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.connectedLexicographicCubeKappa_not_hasCountableDispersionSet
-- connected-lexicographic-cube-kappa: has-nontrivial-convergent-sequence = true
public theorem certb5bf1db43bc07d77 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
-- connected-lexicographic-cube-kappa: linearly-orderable = true
public theorem certb2276606c5bdab33 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder :=
    TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
-- connected-lexicographic-cube-kappa: t2 = true
public theorem certd28379ce4bf4e064 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
-- connected-lexicographic-cube-kappa: totally-path-disconnected = true
public theorem certdda109a5419cb59e : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.connectedLexicographicCubeKappa_totallyPathDisconnectedSpace
-- connected-lexicographic-cube-kappa: weight-at-most-c = true
public theorem cert11154e10c1b417ce : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
-- Condition nonempty of connected-lexicographic-cube-kappa
public theorem certb46c5d1d142ed327 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
-- Condition nontrivial of connected-lexicographic-cube-kappa
public theorem cert4ad7258437e656ef : Nontrivial TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
    TopologyByExample.ConnectedLexicographicCubeKappa.nontrivial
-- countable-box-product-reals
noncomputable example : TopologicalSpace TopologyByExample.BoxRealPower.Space := inferInstance
-- countable-box-product-reals: admits-topological-group-structure = true
public theorem certb0e9a72c074752da : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- countable-box-product-reals: alpha-4 = false
public theorem cert4092db63b76a25ad : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.Alpha.box
-- countable-box-product-reals: baire = true
public theorem cert795f4bb4245ec27f : BaireSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.baire
-- countable-box-product-reals: cardinality-c = true
public theorem cert8d5b1b70c7985bda : Cardinal.mk TopologyByExample.BoxRealPower.Space = Cardinal.continuum :=
    TopologyByExample.BoxRealPower.cardinality
-- countable-box-product-reals: closed-discrete-continuum = true
public theorem cert4fdfef9391b47250 : ∃ s : Set TopologyByExample.BoxRealPower.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BoxRealPower.closedDiscreteContinuum
-- countable-box-product-reals: compact-open-homeo-group = false
public theorem cert698575497cebd62b : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_compactOpenHomeoGroup
-- countable-box-product-reals: completely-normal = false
public theorem cert834aeaedafc55b7d : ¬(CompletelyNormalSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_completelyNormal
-- countable-box-product-reals: completely-regular = true
public theorem cert61c8164b694b5e31 : CompletelyRegularSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.completelyRegular
-- countable-box-product-reals: connected = false
public theorem certb74a60ff7fce6990 : ¬(PreconnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_preconnected
-- countable-box-product-reals: countable-chain-condition = false
public theorem cert1870d5e028b9a965 : ¬(∀ S : Set (Set TopologyByExample.BoxRealPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BoxRealPower.not_countableChainCondition
-- countable-box-product-reals: countable-tightness = false
public theorem cert101170afa257f399 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_tight
-- countable-box-product-reals: first-countable = false
public theorem certae457791692f525c : ¬(FirstCountableTopology TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_firstCountable
-- countable-box-product-reals: locally-connected = false
public theorem cert27503dbb76ccd029 : ¬(LocallyConnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_locallyConnected
-- countable-box-product-reals: locally-orderable = false
public theorem cert3b8bb70e7cf7b829 : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.LocalOrder.boxRealPower
-- countable-box-product-reals: open-components = false
public theorem certbfae153cb0786171 : ¬(TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.BoxRealPower.Space)) :=
    fun h ↦ TopologyByExample.BoxRealPower.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)
-- countable-box-product-reals: pseudocompact = false
public theorem certbd2cd7d2443b0f1b : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_pseudocompact
-- countable-box-product-reals: separable-compression = true
public theorem certd20d8b50adad4c88 : TopologyByExample.SeparableCompression TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.SeparableCompression.box
-- countable-box-product-reals: sequential = false
public theorem certeab7f312959cfa50 : ¬(SequentialSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.CompactTests.box_not_sequential
-- countable-box-product-reals: strongly-choquet = true
public theorem cert6c6285df6e7daa7d : TopologyByExample.StronglyChoquetSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.StronglyChoquetSpace.box
-- countable-box-product-reals: submetrizable = true
public theorem certd6243f4ebb755980 : TopologyByExample.SubmetrizableSpace TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.submetrizable
-- countable-box-product-reals: totally-path-disconnected = false
public theorem cert71e57c76560a8d0b : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_totallyPathDisconnected
-- countable-box-product-reals: weakly-locally-compact = false
public theorem certa00501eb8dc179ad : ¬(WeaklyLocallyCompactSpace TopologyByExample.BoxRealPower.Space) :=
    TopologyByExample.BoxRealPower.not_weaklyLocallyCompact
-- countable-box-product-reals: weight-at-most-c = true
public theorem certfd6f72f0e30f80fb : TopologyByExample.WeightAtMostContinuum TopologyByExample.BoxRealPower.Space :=
    TopologyByExample.BoxRealPower.weightAtMostContinuum
-- countable-box-product-reals: countable-pi-character = false
public theorem cert822dba684dedc638 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.BoxRealPower.Space) :=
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
public theorem certcb6f84e6ea2ed247 : Nonempty TopologyByExample.BoxRealPower.Space :=
    inferInstance
-- countable-sum-sierpinski
noncomputable example : TopologicalSpace (ℕ × Prop) := inferInstance
-- countable-sum-sierpinski: door = false
public theorem cert836d00fb60393081 : ¬(TopologyByExample.DoorSpace (ℕ × Prop)) :=
    TopologyByExample.CountableSumSierpinski.not_door
-- countable-sum-sierpinski: hereditarily-paracompact = true
public theorem cert4a0b41472a1870d9 : TopologyByExample.HereditarilyParacompactSpace (ℕ × Prop) :=
    TopologyByExample.CoverMore.sierpinski
-- countable-sum-sierpinski: limit-point-compact = false
public theorem certa022380259cc9a74 : ¬(∀ s : Set (ℕ × Prop), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CountableSumSierpinski.not_limitPointCompact
-- Result countable-sum-sierpinski/integers: The topology on $\mathbb{N}$ of the pairs $\{2k, 2k + 1\}$
noncomputable example := @TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
-- duplicate-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) := inferInstance
-- Condition nonempty of duplicate-cofinite-left-ray-rationals
public theorem certd5d6810390acb937 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-left-ray-rationals
public theorem cert8450ccdacac27777 : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- duplicate-cofinite-point-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) := inferInstance
-- Condition nonempty of duplicate-cofinite-point-cofinite-left-ray-rationals
public theorem cert934672e70e976969 : Nonempty (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-point-cofinite-left-ray-rationals
public theorem cert8053bc14b905485f : Nontrivial (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- efimov-non-tight-sep-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-sep-cone: cardinality-at-most-c = false
public theorem cert51648d26bea6fe55 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightSepCone.not_cardinalityAtMostContinuum
-- efimov-non-tight-sep-cone: compact = true
public theorem cert488c08f2e04a5081 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.compactSpace
-- efimov-non-tight-sep-cone: completely-normal = false
public theorem certe43f514af26c6ed7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_completelyNormalSpace
-- efimov-non-tight-sep-cone: connected = true
public theorem certf44326e21af68472 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.preconnectedSpace
-- efimov-non-tight-sep-cone: contains-beta-nat = false
public theorem certd537e09d353acc42 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_containsBetaNat
-- efimov-non-tight-sep-cone: countable-tightness = false
public theorem certa488729e9a5bbdb8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_countablyTightSpace
-- efimov-non-tight-sep-cone: has-nontrivial-convergent-sequence = false
public theorem certe9e40a86d0e4816f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-sep-cone: separable = true
public theorem certf6a367285c529107 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.separableSpace
-- efimov-non-tight-sep-cone: t2 = true
public theorem cert1ebc397b0bed7afc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.t2Space
-- efimov-non-tight-sep-cone: weight-at-most-c = true
public theorem cert3fd6f31ce5008a6b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-sep-cone
public theorem cert7f6c2aa6f8277cc2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.nonempty
-- Condition nontrivial of efimov-non-tight-sep-cone
public theorem certb065fccbf13414e1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightSepCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepCone.nontrivial
-- efimov-non-tight-sep-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-sep-zd: cardinality-at-most-c = false
public theorem cert98c04b2efbcc3405 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightSepZd.not_cardinalityAtMostContinuum
-- efimov-non-tight-sep-zd: compact = true
public theorem cert3bf1699b8474b736 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.compactSpace
-- efimov-non-tight-sep-zd: completely-normal = false
public theorem certc473daa87e99491d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_completelyNormalSpace
-- efimov-non-tight-sep-zd: contains-beta-nat = false
public theorem certd3c50117c7c8ea1b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_containsBetaNat
-- efimov-non-tight-sep-zd: countable-tightness = false
public theorem certe384009e5ebf749b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_countablyTightSpace
-- efimov-non-tight-sep-zd: has-nontrivial-convergent-sequence = false
public theorem certe936b2a2ef3e9d89 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightSepZd.not_hasNontrivialConvergentSequence
-- efimov-non-tight-sep-zd: separable = true
public theorem cert00b2bbcee9347cc4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.separableSpace
-- efimov-non-tight-sep-zd: t2 = true
public theorem cert8b4d2791b0408586 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.t2Space
-- efimov-non-tight-sep-zd: weight-at-most-c = true
public theorem cert8ed6031096bb33d2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.weightAtMostContinuum
-- efimov-non-tight-sep-zd: zero-dimensional = true
public theorem cert23c0372b08b8ac02 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-sep-zd
public theorem cert4f6b2684ff268e41 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.nonempty
-- Condition nontrivial of efimov-non-tight-sep-zd
public theorem cert709cfa9c53079024 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightSepZd.nontrivial
-- everywhere-doubled-line
noncomputable example : TopologicalSpace TopologyByExample.EverywhereDoubledLine := inferInstance
-- everywhere-doubled-line: arc-connected = false
public theorem cert609b89082ecbbbd7 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
-- everywhere-doubled-line: baire = true
public theorem cert93851d658e6e9c27 : BaireSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.baireSpace
-- everywhere-doubled-line: cardinality-c = true
public theorem cert7bb212b490cfe9ff : Cardinal.mk TopologyByExample.EverywhereDoubledLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.everywhereDoubled
-- everywhere-doubled-line: closed-discrete-continuum = true
public theorem certe7573233f478f352 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
-- everywhere-doubled-line: closed-retracts = false
public theorem cert16f6cd8aef672762 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_closedRetracts
-- everywhere-doubled-line: countably-metacompact = false
public theorem cert026ca1175ae9a236 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
-- everywhere-doubled-line: cozero-complemented = true
public theorem cert952b6d5c22e49ac1 : TopologyByExample.CozeroComplementedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.CozeroMore.doubled
-- everywhere-doubled-line: cut-point-space = false
public theorem certae9478865f14584d : ¬(TopologyByExample.CutPointSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.CutMore.doubled
-- everywhere-doubled-line: first-countable = true
public theorem cert1e10feb0fd796380 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.firstCountableTopology
-- everywhere-doubled-line: fixed-point-property = false
public theorem cert84a84ffe1210148f : ¬(TopologyByExample.FixedPointProperty TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_fixedPointProperty
-- everywhere-doubled-line: gdelta-diagonal = true
public theorem cert24451f54d12df188 : IsGδ (Set.diagonal TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.gdeltaDiagonal
-- everywhere-doubled-line: has-countable-dispersion-set = true
public theorem cert65d72bf4746cb13d : TopologyByExample.HasCountableDispersionSet TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.everywhereDoubledLine_hasCountableDispersionSet
-- everywhere-doubled-line: homogeneous = true
public theorem certe692e8879c617b00 : TopologyByExample.HomogeneousSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.homogeneous
-- everywhere-doubled-line: locally-arc-connected = true
public theorem certdc229f8599de2deb : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
-- everywhere-doubled-line: locally-compact = true
public theorem cert07ff35da95679f1a : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
-- everywhere-doubled-line: locally-one-euclidean = true
public theorem certe8433d82393d06ed : TopologyByExample.LocalModels.Charts TopologyByExample.EverywhereDoubledLine ℝ :=
    TopologyByExample.LocalModels.everywhere
-- everywhere-doubled-line: locally-relatively-compact = false
public theorem cert1bb933d9490118c6 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
-- everywhere-doubled-line: path-connected = true
public theorem certfe2577ff71c81ec3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
-- everywhere-doubled-line: pseudocompact = false
public theorem cert4c7a2b4b457339ac : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
-- everywhere-doubled-line: semi-hausdorff = false
public theorem certe5ed4c5247a6d4cb : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_semiHausdorff
-- everywhere-doubled-line: semiregular = false
public theorem cert1c10e360b8055839 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
-- everywhere-doubled-line: separable = true
public theorem cert51965f84a69a97b2 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.separableSpace
-- everywhere-doubled-line: sigma-locally-finite-k-network = false
public theorem cert097a6253bcf86f94 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
-- everywhere-doubled-line: sigma-locally-finite-network = true
public theorem certfde2a29c226c4665 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.sigmaLocallyFiniteNetwork
-- everywhere-doubled-line: simply-connected = false
public theorem cert2e3c58932d0057fb : ¬(SimplyConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.HomotopyMore.doubled
-- everywhere-doubled-line: symmetrizable = false
public theorem cert529d88f1bb84afd2 : ¬(TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.Develop.doubled
-- everywhere-doubled-line: t1 = true
public theorem certf430eb2208206ee2 : T1Space TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.t1Space
-- Result everywhere-doubled-line/locally-homeomorphic-to-the-line: Every point has a neighbourhood homeomorphic to the line
noncomputable example := @TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
assert_standard_axioms TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
-- Condition nonempty of everywhere-doubled-line
public theorem cert1b0928955cbba865 : Nonempty TopologyByExample.EverywhereDoubledLine :=
    inferInstance
-- fedorchuk-cone-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-duplicate: cardinality-at-most-2-to-c = true
public theorem cert3428780d26b2634e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_cardinality_le_two_pow_c required_pos_diamond
-- fedorchuk-cone-duplicate: compact = true
public theorem cert80a857dfd588fa0b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.compactSpace
-- fedorchuk-cone-duplicate: completely-normal = false
public theorem cert7d87e54b048b1a9f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_completelyNormalSpace
-- fedorchuk-cone-duplicate: connected = true
public theorem cert1b99460d96f29f81 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.preconnectedSpace
-- fedorchuk-cone-duplicate: countable-chain-condition = false
public theorem cert0e40316709528a34 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukConeDuplicate.not_ccc
-- fedorchuk-cone-duplicate: countable-tightness = true
public theorem certebd28859ee8cbcc0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.countablyTightSpace
-- fedorchuk-cone-duplicate: has-countable-dispersion-set = false
public theorem certe51221ebfe857fc8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-cone-duplicate: has-nontrivial-convergent-sequence = false
public theorem certbe35e4ea7331695c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-duplicate: locally-connected = false
public theorem cert615dab53dc3b30d6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConeDuplicate_not_locallyConnectedSpace required_pos_diamond
-- fedorchuk-cone-duplicate: t2 = true
public theorem certf52db1754deb23dc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.t2Space
-- fedorchuk-cone-duplicate: weight-at-most-c = false
public theorem cert81106632c9d18dfb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeDuplicate.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-duplicate
public theorem cert3c27a5bc97e9105d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.nonempty
-- Condition nontrivial of fedorchuk-cone-duplicate
public theorem certbe020c7ef4b8498d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeDuplicate.nontrivial
-- fedorchuk-spine
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) := inferInstance
-- fedorchuk-spine: cardinality-at-most-2-to-c = true
public theorem cert2f64f2c1a0045ea8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_card_le_two_to_c required_pos_diamond
-- fedorchuk-spine: cardinality-c = false
public theorem cert72598748bb349ecc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_eq_c required_pos_diamond
-- fedorchuk-spine: cardinality-less-than-c = false
public theorem cert1e174e595b91ec1a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukSpine.Space required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_card_lt_c required_pos_diamond
-- fedorchuk-spine: compact = true
public theorem cert034fdc602c5f4ce7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.compactSpace required_pos_diamond
-- fedorchuk-spine: countable-tightness = true
public theorem cert67146cc7cfd5107c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.countablyTightSpace required_pos_diamond
-- fedorchuk-spine: extremally-disconnected = false
public theorem certebc14b8e0ecd4bda (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_not_extremallyDisconnected required_pos_diamond
-- fedorchuk-spine: kc-space = true
public theorem cert2ce283b995ac9f2e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.kcSpace required_pos_diamond
-- fedorchuk-spine: second-category = true
public theorem certbe01d53728049891 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_secondCategory required_pos_diamond
-- fedorchuk-spine: separable = true
public theorem cert1d273f956613f9f9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_separableSpace required_pos_diamond
-- fedorchuk-spine: sequentially-discrete = true
public theorem cert0e91a7953fb13876 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace required_pos_diamond
-- fedorchuk-spine: t2 = false
public theorem cert778be1ce2db51fe6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukSpine.not_t2Space required_pos_diamond
-- fedorchuk-spine: totally-disconnected = true
public theorem certf536a8cb3343d8f3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.FedorchukSpine.Space required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_totallyDisconnectedSpace required_pos_diamond
-- figure-eight-cross-rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := inferInstance
-- figure-eight-cross-rp3-stick: abelian-fundamental-group = false
public theorem cert0e194676e42ee42a : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonabelian
-- figure-eight-cross-rp3-stick: aspherical = false
public theorem cert960c96c70ecde89a : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.asph
-- figure-eight-cross-rp3-stick: compact = true
public theorem cert870d4ad1e978a88f : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.compact
-- figure-eight-cross-rp3-stick: connected = true
public theorem certfd834f88bf76b73d : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.connected
-- figure-eight-cross-rp3-stick: cw-complex = true
public theorem certad25fd4d95cbbfbc : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.cw
-- figure-eight-cross-rp3-stick: euler-characteristic-zero = true
public theorem certbb9208d2589f2861 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.euler
-- figure-eight-cross-rp3-stick: finite-fundamental-group = false
public theorem certa8e130317b6d4048 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.infiniteGroup
-- figure-eight-cross-rp3-stick: finitely-many-orbits = true
public theorem cert553b76fff5dc1cf8 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.orbits
-- figure-eight-cross-rp3-stick: fixed-point-property = false
public theorem certa2c6caf66bc4c73a : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.noFpp
-- figure-eight-cross-rp3-stick: homeomorphism-fixed-point-property = true
public theorem cert4639aa7b4909bd72 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.hfpp
-- figure-eight-cross-rp3-stick: homogeneous = false
public theorem certeb4bc48d5a5fb741 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonhomogeneous
-- figure-eight-cross-rp3-stick: torsion-free-fundamental-group = false
public theorem certd24d44b54e4412f1 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.torsion
-- figure-eight-cross-rp3-stick: torsion-free-homology = false
public theorem cert32c959954f2f4ee3 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.homology
-- figure-eight-cross-rp3-stick: trivial-first-homology = false
public theorem cert36595cfbdb007765 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.first
-- Condition nonempty of figure-eight-cross-rp3-stick
public theorem cert97486d154f32938d : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
    inferInstance
-- fortissimo-sierpinski
noncomputable example : TopologicalSpace TopologyByExample.FortissimoSierpinski := inferInstance
-- fortissimo-sierpinski: almost-discrete = true
public theorem cert508f9e84b56de031 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
-- fortissimo-sierpinski: anticompact = true
public theorem certe839e3ddd555749b : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.anticompactSpace
-- fortissimo-sierpinski: cardinality-aleph-one = true
public theorem cert2cc47856e262efc3 : Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: cardinality-at-most-2-to-c = true
public theorem cert74111380b97e7a7a : Cardinal.mk TopologyByExample.FortissimoSierpinski ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: cardinality-at-most-c = true
public theorem cert937da361a14748de : Cardinal.mk TopologyByExample.FortissimoSierpinski ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of fortissimo-sierpinski/cardinality-c: ch → cardinality-c = true
public theorem cert4c30fa08758e7485 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-c: ~ch → cardinality-c = false
public theorem certce08e74077fcc18a : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of fortissimo-sierpinski/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert1d8e14679393594c : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert06f2d313d7998970 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: connected = false
public theorem cert182e8d7e1e592451 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
-- fortissimo-sierpinski: countable-tightness = false
public theorem cert35afad79bdb54a6e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.TailCleanupMainClosures.fortissimoSierpinski_not_countablyTightSpace
-- fortissimo-sierpinski: countable = false
public theorem cert4efc921dd535293a : ¬(Countable TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_countable
-- fortissimo-sierpinski: has-countable-dispersion-set = true
public theorem certd9b6c2688c406cf1 : TopologyByExample.HasCountableDispersionSet TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.TailCleanupMainClosures.fortissimoSierpinski_hasCountableDispersionSet
-- fortissimo-sierpinski: limit-point-compact = false
public theorem certb481f6e81048bc71 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FortissimoSierpinski.not_limitPointCompact
-- fortissimo-sierpinski: lindelof = true
public theorem cert0b74560a62b9640b : LindelofSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.lindelofSpace
-- fortissimo-sierpinski: locally-connected = false
public theorem certc4af37044ef03acf : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
-- fortissimo-sierpinski: open-components = false
public theorem cert9aec0a47456184f2 : ¬(TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.FortissimoSierpinski)) :=
    fun h ↦ TopologyByExample.FortissimoSierpinski.not_open_components (TopologyByExample.LocalHomotopy.components_iff.mp h)
-- fortissimo-sierpinski: p-space = true
public theorem cert5e771be60ecde1f8 : TopologyByExample.PSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.p_space
-- fortissimo-sierpinski: paracompact = true
public theorem cert83960e88018ea075 : ParacompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.paracompactSpace
-- fortissimo-sierpinski: r0 = false
public theorem cert137ffe5478e3a8fa : ¬(R0Space TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_r0Space
-- fortissimo-sierpinski: semiregular = true
public theorem certa6d12cc9fd7cad5f : TopologyByExample.SemiregularSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.semiregularSpace
-- fortissimo-sierpinski: sequential = false
public theorem certebdb612fc6b7781e : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_sequentialSpace
-- fortissimo-sierpinski: weight-at-most-c = true
public theorem certcecd2f8da0f03c14 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.weightAtMostContinuum
-- fortissimo-sierpinski: well-based = true
public theorem cert7bf857f94da2e2b5 : TopologyByExample.RadialMore.WellBased TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.RadialMore.fortS
-- fortissimo-sierpinski: countable-pi-character = true
public theorem cert73ae1379150264d9 : TopologyByExample.CountablePiCharacter TopologyByExample.FortissimoSierpinski :=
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
public theorem cert6c99b80860aa1582 : Nonempty TopologyByExample.FortissimoSierpinski :=
    inferInstance
-- four-point-crown
noncomputable example : TopologicalSpace TopologyByExample.FourPointCrown := inferInstance
-- four-point-crown: abelian-homeomorphism-group = true
public theorem certcd28f27cb2568a50 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.abelian
-- four-point-crown: connected = true
public theorem certfc494735afc596d6 : PreconnectedSpace TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.preconnectedSpace
-- four-point-crown: finite = true
public theorem certc3d4ed0591891990 : Finite TopologyByExample.FourPointCrown :=
    inferInstance
-- four-point-crown: homeomorphism-fixed-point-property = false
public theorem cert093372f7be96da18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_hfpp
-- four-point-crown: rigid = false
public theorem certbf5c174276e654e5 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_rigid
-- four-point-crown: semiregular = false
public theorem cert6812be9c115170c6 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FourPointCrown) :=
    TopologyByExample.MediumCluster1MainClosures.FourPointCrown.not_semiregularSpace
-- four-point-crown: t0 = true
public theorem cert81edabcc1c9aaa30 : T0Space TopologyByExample.FourPointCrown :=
    TopologyByExample.FourPointCrown.t0Space
-- four-point-crown: t1 = false
public theorem certecae8b76231dad71 : ¬(T1Space TopologyByExample.FourPointCrown) :=
    TopologyByExample.FourPointCrown.not_t1Space
-- four-point-crown: at-least-four-points = true
public theorem cert806a8e5606c71429 : 4 ≤ Cardinal.mk TopologyByExample.FourPointCrown :=
    by rw [TopologyByExample.Cardinals.Sizes.fourPointCrown]
-- Condition nonempty of four-point-crown
public theorem cert814d1749883e8257 : Nonempty TopologyByExample.FourPointCrown :=
    inferInstance
-- Condition nontrivial of four-point-crown
public theorem cert9dbf71a12b4a3a12 : Nontrivial TopologyByExample.FourPointCrown :=
    inferInstance
-- gillman-jerison-lambda
noncomputable example : TopologicalSpace TopologyByExample.GillmanJerisonLambda := inferInstance
-- gillman-jerison-lambda: cardinality-c = false
public theorem certc2c50b57c579b565 : ¬(Cardinal.mk TopologyByExample.GillmanJerisonLambda = Cardinal.continuum) :=
    TopologyByExample.GillmanJerisonLambda.not_cardinalityContinuum
-- gillman-jerison-lambda: connected = true
public theorem certf423d48d43593701 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: countable-tightness = false
public theorem certe506fd0c2cc84c2a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.TailCleanup2MainClosures.gillmanJerisonLambda_not_countablyTightSpace
-- gillman-jerison-lambda: countably-metacompact = true
public theorem cert66a0ca049b2707c2 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: countably-paracompact = false
public theorem cert46ebd46146aebecf : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
-- gillman-jerison-lambda: first-countable = false
public theorem cert677fd25adffe8de0 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
-- gillman-jerison-lambda: has-countable-dispersion-set = false
public theorem certa88066c4ba030774 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.TailCleanup2MainClosures.gillmanJerisonLambda_not_hasCountableDispersionSet
-- gillman-jerison-lambda: homeomorphism-fixed-point-property = false
public theorem cert04af3171c1824c5d : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_homeomorphismFixedPointProperty
-- gillman-jerison-lambda: locally-compact = true
public theorem cert264e7cdb9705eb7a : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: locally-connected = false
public theorem cert4f014bbb1d8d13ab : ¬(LocallyConnectedSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
-- gillman-jerison-lambda: path-connected = false
public theorem cert37e25550396ff84b : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
    TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
-- gillman-jerison-lambda: pseudocompact = true
public theorem cert1602c16d15cf36e1 : TopologyByExample.PseudocompactSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: separable = true
public theorem certf38800fcf9e76f3a : TopologicalSpace.SeparableSpace TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: t2 = true
public theorem cert5f92a3687bc8e91b : T2Space TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- gillman-jerison-lambda: totally-path-disconnected = false
public theorem cert4a16152997e8cff1 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) :=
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
public theorem cert83e10383fcbed018 : Nonempty TopologyByExample.GillmanJerisonLambda :=
    inferInstance
-- he-dcpo
noncomputable example : TopologicalSpace TopologyByExample.HeDcpo := inferInstance
-- he-dcpo: baire = false
public theorem cert469af54c273391ba : ¬(BaireSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_baireSpace
-- he-dcpo: cardinality-at-most-2-to-c = false
public theorem cert1e75ad72190d92c8 : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.HeDcpo.not_cardinalityAtMostPowerContinuum
-- he-dcpo: coherent = false
public theorem cert6a74a1507304290d : ¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_coherentSpace
-- he-dcpo: compact = false
public theorem certaf32a7c560a1dc73 : ¬(CompactSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_compactSpace
-- he-dcpo: countably-metacompact = false
public theorem cert4f0370db6b06a7a6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_countablyMetacompactSpace
-- he-dcpo: d-space = true
public theorem cert9a92fb21ed1560e0 : TopologyByExample.DSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: first-countable = false
public theorem certfbdcc442e9ed6290 : ¬(FirstCountableTopology TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_firstCountableTopology
-- he-dcpo: has-countable-dispersion-set = false
public theorem certd4c7d989b715c7b9 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_hasCountableDispersionSet
-- he-dcpo: hyperconnected = true
public theorem cert6cce60561c86b5ae : PreirreducibleSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: limit-point-compact = true
public theorem certb1962696432319a7 : ∀ s : Set TopologyByExample.HeDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.HeDcpo.limitPointCompact
-- he-dcpo: locally-compact = true
public theorem cert56446749da7e6e64 : LocallyCompactSpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: scott = true
public theorem cert51260ffbdc2fdf07 : TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo :=
    inferInstance
-- he-dcpo: separable = true
public theorem certc196f3e1d9607725 : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo :=
    TopologyByExample.HeDcpo.separableSpace
-- he-dcpo: sigma-compact = true
public theorem cert56f5c5888c6aa6de : SigmaCompactSpace TopologyByExample.HeDcpo :=
    TopologyByExample.HeDcpo.sigmaCompactSpace
-- he-dcpo: sober = false
public theorem cert70fd58fcdd5bb04f : ¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo) :=
    TopologyByExample.HeDcpo.not_soberSpace
-- Condition nonempty of he-dcpo
public theorem certfe75aee6bb0caa39 : Nonempty TopologyByExample.HeDcpo :=
    inferInstance
-- interlocking-interval
noncomputable example : TopologicalSpace TopologyByExample.InterlockingInterval := inferInstance
-- interlocking-interval: alexandrov = true
public theorem cert1abf834da40d32aa : AlexandrovDiscrete TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
-- interlocking-interval: arc-connected = true
public theorem cert67911138275e0355 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.arcConnectedSpace
-- interlocking-interval: biconnected = false
public theorem certa3884e75ef7aba1f : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_biconnected
-- interlocking-interval: cardinality-c = true
public theorem cert026b2880874e11d2 : Cardinal.mk TopologyByExample.InterlockingInterval = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.interlockingInterval
-- interlocking-interval: coherent = true
public theorem certaa9c87cc95062480 : TopologyByExample.CoherentSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.TailCleanup2MainClosures.interlockingInterval_coherentSpace
-- interlocking-interval: contractible = true
public theorem cert1aac8cadd80db4dc : ContractibleSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.HomotopyMore.interlocking
-- interlocking-interval: countable = false
public theorem cert674b3c7fee39ce43 : ¬(Countable TopologyByExample.InterlockingInterval) :=
    TopologyByExample.CardinalitySpaceCoverage.interlocking_not_countable
-- interlocking-interval: countably-compact = false
public theorem cert4eb830531b9038b4 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_countablyCompactSpace
-- interlocking-interval: has-countable-dispersion-set = false
public theorem cert125b6bdb5458df32 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.InterlockingInterval) :=
    TopologyByExample.TailCleanupMainClosures.interlockingInterval_not_hasCountableDispersionSet
-- interlocking-interval: homogeneous = false
public theorem cert6d3c7da57b35d16a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_homogeneous
-- interlocking-interval: hyperconnected = true
public theorem cert8e6f971e7ea8903e : PreirreducibleSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instPreirreducibleSpace
-- interlocking-interval: limit-point-compact = true
public theorem certc74768032b4157ff : ∀ s : Set TopologyByExample.InterlockingInterval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.InterlockingInterval.limitPointCompact
-- interlocking-interval: locally-arc-connected = true
public theorem cert7b7b0f012ef230a5 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
-- interlocking-interval: metacompact = true
public theorem certfe65c21b0edb0d1d : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.metacompactSpace
-- interlocking-interval: pseudonormal = true
public theorem certd981b9419f6ff148 : TopologyByExample.PseudonormalSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.pseudonormal
-- interlocking-interval: second-category = false
public theorem cert62bf18e89be6761b : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.InterlockingInterval)) :=
    TopologyByExample.InterlockingInterval.not_not_isMeagre_univ
-- interlocking-interval: second-countable = true
public theorem cert793e1432652addeb : SecondCountableTopology TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instSecondCountableTopology
-- interlocking-interval: t0 = false
public theorem cert13999455b1009922 : ¬(T0Space TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_t0Space
-- interlocking-interval: ultraconnected = false
public theorem certb53d04797a44a80c : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) :=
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
public theorem certaef1835267f36276 : Nonempty TopologyByExample.InterlockingInterval :=
    inferInstance
-- knaster-tychonoff-corkscrew-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet := inferInstance
-- knaster-tychonoff-corkscrew-bouquet: baire = true
public theorem cert318de4319a1110a9 : BaireSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-tychonoff-corkscrew-bouquet: cardinality-c = true
public theorem cert3fd0822956da7f6b : Cardinal.mk TopologyByExample.KnasterTychonoffCorkscrewBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.cork_card
-- knaster-tychonoff-corkscrew-bouquet: countable-chain-condition = false
public theorem certf01f1b91863336c1 : ¬(∀ S : Set (Set TopologyByExample.KnasterTychonoffCorkscrewBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-tychonoff-corkscrew-bouquet: countable-dimensional = true
public theorem cert97fe2a97b958de27 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.BouquetClassical.cork_bouquet_dim
-- knaster-tychonoff-corkscrew-bouquet: countable-extent = false
public theorem cert3904fc87b9b077b8 : ¬(∀ s : Set TopologyByExample.KnasterTychonoffCorkscrewBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-tychonoff-corkscrew-bouquet: countable-tightness = false
public theorem cert2c421e4f2c2da82b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.cork_not_tight
-- knaster-tychonoff-corkscrew-bouquet: countably-metacompact = true
public theorem cert9726567bc7e441a7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.countablyMetacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: countably-paracompact = false
public theorem certb262d4824ca7c232 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_countablyParacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: functionally-hausdorff = false
public theorem cert2c1962cf710d7b86 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_functionallyHausdorffSpace
-- knaster-tychonoff-corkscrew-bouquet: has-dispersion-point = true
public theorem certc5d11cf2cee04466 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.hasDispersionPoint
-- knaster-tychonoff-corkscrew-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert8750b239f6f6eb26 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-tychonoff-corkscrew-bouquet: metacompact = false
public theorem certb3f348f9415c0756 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_metacompactSpace
-- knaster-tychonoff-corkscrew-bouquet: pseudocompact = false
public theorem cert829ec370867eb855 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_pseudocompactSpace
-- knaster-tychonoff-corkscrew-bouquet: radial = false
public theorem cert8c71c4e35a136077 : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.cork_not_radial
-- knaster-tychonoff-corkscrew-bouquet: regular = true
public theorem certc869a8c59cd3f277 : RegularSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.regularSpace
-- knaster-tychonoff-corkscrew-bouquet: second-category = true
public theorem certbe4c7d5896027485 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.secondCategory
-- knaster-tychonoff-corkscrew-bouquet: sequentially-discrete = false
public theorem cert52d1e379b98086d4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterTychonoffCorkscrewBouquet.not_sequentiallyDiscreteSpace
-- knaster-tychonoff-corkscrew-bouquet: strongly-connected = false
public theorem cert941223cca32bb2d6 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterTychonoffCorkscrewBouquet) :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_stronglyConnectedSpace
-- knaster-tychonoff-corkscrew-bouquet: t2 = true
public theorem cert9b6cff03a7cf5608 : T2Space TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    TopologyByExample.KnasterTychonoffCorkscrewBouquet.t2Space
-- Condition nonempty of knaster-tychonoff-corkscrew-bouquet
public theorem cert54313413a77a032f : Nonempty TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    inferInstance
-- Condition nontrivial of knaster-tychonoff-corkscrew-bouquet
public theorem cert89b07fc34a941420 : Nontrivial TopologyByExample.KnasterTychonoffCorkscrewBouquet :=
    inferInstance
-- l1-supercontinuum
noncomputable example : TopologicalSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := inferInstance
-- l1-supercontinuum: abelian-homeomorphism-group = false
public theorem cert1b4cb2f368895b1c : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_not_abelianHomeo
-- l1-supercontinuum: admits-topological-group-structure = true
public theorem certfe205e6bc8c4cc69 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_admitsTopologicalGroupStructure
-- l1-supercontinuum: arc-connected = true
public theorem cert2f1a5507aba9a2f9 : TopologyByExample.ArcConnectedSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_arcConnected
-- l1-supercontinuum: cardinality-at-most-2-to-c = false
public theorem cert36b785604e8fdc21 : ¬(Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_not_cardinalityAtMostTwoToC
-- l1-supercontinuum: completely-metrizable = true
public theorem cert3081cefc1a632cbb : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_completelyMetrizable
-- l1-supercontinuum: contractible = true
public theorem certe1d7c157dec1f920 : ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_contractible
-- l1-supercontinuum: locally-arc-connected = true
public theorem cert993f765aeeafdca2 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_locallyArcConnected
-- l1-supercontinuum: torsion-homeomorphism-group = false
public theorem certd706bcd49d365eeb : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) :=
    TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_not_torsionHomeo
-- Condition nonempty of l1-supercontinuum
public theorem cert2aa82f8e07b2e91c : Nonempty TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum :=
    ⟨0⟩
-- list-wedge-stone-cech-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Beta := inferInstance
-- list-wedge-stone-cech-bouquet: contains-beta-nat = true
public theorem cert9db9a088b694d9e5 : TopologyByExample.ContainsBetaNat TopologyByExample.ListWedge.Beta :=
    inferInstance
-- list-wedge-stone-cech-bouquet: fixed-point-property = false
public theorem certfc4dec23b471002d : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Beta) :=
    TopologyByExample.ListWedge.Beta.not_fixedPointProperty
-- list-wedge-stone-cech-bouquet: has-dispersion-point = true
public theorem cert153fa619a31a798d : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Beta :=
    inferInstance
-- list-wedge-stone-cech-bouquet: t1 = true
public theorem cert243b299ad77532d7 : T1Space TopologyByExample.ListWedge.Beta :=
    inferInstance
-- Condition nonempty of list-wedge-stone-cech-bouquet
public theorem certd36a69de72e7e28a : Nonempty TopologyByExample.ListWedge.Beta :=
    inferInstance
-- measure-fedorchuk-zd-prod
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) := inferInstance
-- measure-fedorchuk-zd-prod: cardinality-at-most-c = false
public theorem cert4125a5f58eb33590 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.MeasureFedorchukZdProd.not_cardinalityAtMostContinuum
-- measure-fedorchuk-zd-prod: compact = true
public theorem cert17002d25b8225835 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.compactSpace
-- measure-fedorchuk-zd-prod: completely-normal = false
public theorem certe2a482335b322099 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_completelyNormalSpace
-- measure-fedorchuk-zd-prod: contains-beta-nat = false
public theorem cert2cebca3d1a032afb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_containsBetaNat
-- measure-fedorchuk-zd-prod: countable-chain-condition = true
public theorem cert6da07e1d79a226d1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureFedorchukZdProd.ccc
-- measure-fedorchuk-zd-prod: countable-tightness = true
public theorem certfa7798a38ecef678 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.countablyTightSpace
-- measure-fedorchuk-zd-prod: has-nontrivial-convergent-sequence = false
public theorem cert1f575f8877c0913e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_hasNontrivialConvergentSequence
-- measure-fedorchuk-zd-prod: separable = false
public theorem certfe57d1b1c528704e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukZdProd.not_separableSpace
-- measure-fedorchuk-zd-prod: t2 = true
public theorem cert88200180df5d2b1d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.t2Space
-- measure-fedorchuk-zd-prod: weight-at-most-c = true
public theorem certe4a4b830e559b2e0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.weightAtMostContinuum
-- measure-fedorchuk-zd-prod: zero-dimensional = true
public theorem certa81595ccf7bca3f4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.zeroDimensionalSpace
-- Condition nonempty of measure-fedorchuk-zd-prod
public theorem cert6dfeb3cbb32b160a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.nonempty
-- Condition nontrivial of measure-fedorchuk-zd-prod
public theorem cert59532371ca370758 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukZdProd.nontrivial
-- metric-port-bouquet-balogh-cube
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) := inferInstance
-- metric-port-bouquet-balogh-cube: biconnected = true
public theorem cert684027fa40ed4d1f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.biconnectedSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: cardinality-c = false
public theorem certb80af6bb10530b4b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_cardinal_eq_continuum required_pos_ch
-- metric-port-bouquet-balogh-cube: completely-normal = false
public theorem cert86ea0ebc2a3f9cfb (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_completelyNormalSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: countable-chain-condition = false
public theorem certad4fa6389d377745 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_ccc required_pos_ch
-- metric-port-bouquet-balogh-cube: countable-tightness = false
public theorem certdc9c96207b625cf2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_countablyTightSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: countably-metacompact = false
public theorem cert1de9e057e5e4395c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: has-dispersion-point = false
public theorem cert3e20563a7b1a394c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghCube.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-balogh-cube: normal = true
public theorem cert397d1057210ceb35 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.normalSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: second-category = true
public theorem cert3d7e72f61d033efe (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-balogh-cube: sequentially-discrete = false
public theorem cert78c0d11c23509766 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.BaloghCube required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghCube_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-balogh-cube: t2 = true
public theorem cert83d5d0e166fd6ed3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-balogh-cube
public theorem cert55913413a722358c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-balogh-cube
public theorem certf9fdc9553cb9ab0c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.BaloghCube required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghCube.nontrivial required_pos_ch
-- metric-port-bouquet-ordinal
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) := inferInstance
-- metric-port-bouquet-ordinal: baire = true
public theorem cert8bcae37f54f840a9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.baireSpace required_pos_ch
-- metric-port-bouquet-ordinal: biconnected = true
public theorem certbac4dee98a663eef (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.biconnectedSpace required_pos_ch
-- metric-port-bouquet-ordinal: completely-normal = true
public theorem cert8d65976d1fa8dc3a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.completelyNormalSpace required_pos_ch
-- metric-port-bouquet-ordinal: countable-chain-condition = false
public theorem certc79d5a9e107ae70b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_ccc required_pos_ch
-- metric-port-bouquet-ordinal: countably-metacompact = true
public theorem cert49215de8a40e93d0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: first-countable = false
public theorem cert36e4d42bb1738649 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_firstCountableTopology required_pos_ch
-- metric-port-bouquet-ordinal: has-countable-dispersion-set = true
public theorem certea2a79f1116401c6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.hasCountableDispersionSet required_pos_ch
-- metric-port-bouquet-ordinal: has-dispersion-point = false
public theorem cert2661b04e2e81a3c1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-ordinal: homogeneous = false
public theorem cert5851e66ea6dacb6b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_homogeneousSpace required_pos_ch
-- metric-port-bouquet-ordinal: limit-point-compact = false
public theorem cert3bbd3b30ba650ac9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ s : Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_limitPointCompact required_pos_ch
-- metric-port-bouquet-ordinal: metacompact = false
public theorem cert28526283270e1607 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_metacompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: paracompact = false
public theorem certaceebb167c4a529e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_paracompactSpace required_pos_ch
-- metric-port-bouquet-ordinal: perfectly-normal = false
public theorem cert5f5107388f772760 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_perfectlyNormalSpace required_pos_ch
-- metric-port-bouquet-ordinal: second-category = true
public theorem certc59899cb72b96b27 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-ordinal: separable = false
public theorem cert62d78cbc1c5df513 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.CHBouquet.Ordinal.not_separableSpace required_pos_ch
-- metric-port-bouquet-ordinal: sequentially-discrete = false
public theorem certeaceffc895fa1d05 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.Ordinal required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetOrdinal_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-ordinal: t2 = true
public theorem certf11a5397839bbcb2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-ordinal
public theorem cert3ad66f75ac32b551 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-ordinal
public theorem cert34099c1974359f48 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.Ordinal required_pos_ch) :=
    TopologyByExample.CHBouquet.Ordinal.nontrivial required_pos_ch
-- miller-nyikos-cantor-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-cantor-blowup: biconnected = true
public theorem cert14d4ea37e3dd84ea (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: cardinality-c = false
public theorem cert747e3e0acc9f5486 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_cardinalityContinuum required_pos_diamond
-- miller-nyikos-cantor-blowup: completely-normal = false
public theorem cert3dab46f258421085 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_completelyNormalSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: countable-tightness = false
public theorem cert742f7baab48f392a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_countablyTightSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: countably-metacompact = false
public theorem cert9c87098cbbb731ca (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: has-countable-dispersion-set = true
public theorem cert558639cb5d77a6e2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-cantor-blowup: has-dispersion-point = false
public theorem cert694815889baba9a9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCantorBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-cantor-blowup: normal = true
public theorem certf66e8fbdc15126c3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.normalSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: separable = true
public theorem certafae54ac190183a4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: sequentially-discrete = false
public theorem cert106e1d29d999e96e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_sequentiallyDiscreteSpace required_pos_diamond
-- miller-nyikos-cantor-blowup: t2 = true
public theorem cert3cfeced5dc7d01d9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-cantor-blowup
public theorem cert006151c661b9c2e4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-cantor-blowup
public theorem cert783263dd45704e05 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosCantorBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCantorBlowUp.nontrivial required_pos_diamond
-- miller-scott-arens-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) := inferInstance
-- miller-scott-arens-attachment: biconnected = true
public theorem cert360d0154047394be (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.biconnectedSpace required_pos_ch
-- miller-scott-arens-attachment: countably-metacompact = true
public theorem certf267f8922afa6b8d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.countablyMetacompactSpace required_pos_ch
-- miller-scott-arens-attachment: functionally-hausdorff = false
public theorem cert152f38e73436b22b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_functionallyHausdorffSpace required_pos_ch
-- miller-scott-arens-attachment: has-countable-dispersion-set = true
public theorem cert30e6a4ddc2a04820 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_hasCountableDispersionSet required_pos_ch
-- miller-scott-arens-attachment: has-dispersion-point = false
public theorem certf6c17b3d1ca0b5f4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_hasDispersionPoint required_pos_ch
-- miller-scott-arens-attachment: pseudocompact = false
public theorem certfc9cd2b46959ad55 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_not_pseudocompactSpace required_pos_ch
-- miller-scott-arens-attachment: regular = false
public theorem certe8663be99f040783 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_regularSpace required_pos_ch
-- miller-scott-arens-attachment: second-countable = true
public theorem certe35f86275be3a92a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_secondCountableTopology required_pos_ch
-- miller-scott-arens-attachment: semiregular = true
public theorem cert14e0e63f26dc85a5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_semiregularSpace required_pos_ch
-- miller-scott-arens-attachment: sigma-compact = false
public theorem certe54860a213c41543 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerScottArens_not_sigmaCompactSpace required_pos_ch
-- miller-scott-arens-attachment: strongly-connected = false
public theorem cert08f3e67282de19ff (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.not_stronglyConnectedSpace required_pos_ch
-- miller-scott-arens-attachment: urysohn = true
public theorem certceb78b2867f48fc2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T25Space (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.t25Space required_pos_ch
-- Condition nonempty of miller-scott-arens-attachment
public theorem cert66e57da1ec642a2f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.nonempty required_pos_ch
-- Condition nontrivial of miller-scott-arens-attachment
public theorem certa5eb868ec5761a5b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerScottArens required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerScottArens.nontrivial required_pos_ch
-- mysior-plane
noncomputable example : TopologicalSpace TopologyByExample.MysiorPlane := inferInstance
-- mysior-plane: cardinality-c = true
public theorem certa962379837d0c63a : Cardinal.mk TopologyByExample.MysiorPlane = Cardinal.continuum :=
    TopologyByExample.MysiorPlane.cardinality_continuum
-- mysior-plane: cech-complete = true
public theorem cert0f43665a687775a9 : TopologyByExample.CechCompleteSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.MysiorPlane.cechComplete
-- mysior-plane: closed-discrete-continuum = true
public theorem certbe5dfd67151e01df : ∃ s : Set TopologyByExample.MysiorPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.MysiorPlane.closedDiscreteContinuum
-- mysior-plane: countable-chain-condition = false
public theorem cert98e4b0a37c327a16 : ¬(∀ S : Set (Set TopologyByExample.MysiorPlane), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MysiorPlane.not_countableChainCondition
-- mysior-plane: countably-paracompact = false
public theorem cert87fb1c766eac82bf : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_countablyParacompactSpace
-- mysior-plane: cozero-complemented = true
public theorem cert0a0a542b29f0b240 : TopologyByExample.CozeroComplementedSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.CozeroMore.mysior
-- mysior-plane: developable = true
public theorem cert3b4a6ac98063b871 : TopologyByExample.Develop.Developable TopologyByExample.MysiorPlane :=
    TopologyByExample.Develop.mysior
-- mysior-plane: discrete = false
public theorem cert050ab4f18d230d08 : ¬(DiscreteTopology TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_discreteTopology
-- mysior-plane: first-countable = true
public theorem certb58af858eaa1bf7d : FirstCountableTopology TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: has-isolated-point = true
public theorem cert3acf08ee7d157c28 : TopologyByExample.HasIsolatedPoint TopologyByExample.MysiorPlane :=
    TopologyByExample.MysiorPlane.hasIsolatedPoint
-- mysior-plane: locally-countable = false
public theorem certde46aab5697e1469 : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_locallyCountable
-- mysior-plane: locally-orderable = true
public theorem cert751c323b05f59d6c : TopologyByExample.LocallyOrderableSpace TopologyByExample.MysiorPlane :=
    TopologyByExample.LocalMore.mysior
-- mysior-plane: metacompact = true
public theorem certd7a6beb6a0949ce0 : TopologyByExample.MetacompactSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: normal = false
public theorem certcae2ec75a841daf9 : ¬(NormalSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_normalSpace
-- mysior-plane: para-lindelof = false
public theorem certadf61b79c4cf1ebe : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_para
-- mysior-plane: pseudocompact = false
public theorem cert2e0efc3e628a45c3 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_pseudocompactSpace
-- mysior-plane: realcompact = false
public theorem cert074f12aa7e4c12cc : ¬(TopologyByExample.RealcompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.CoverMore.mysior
-- mysior-plane: scattered = true
public theorem cert3a34f9f485643b29 : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: t1 = true
public theorem cert6414794de828bb5c : T1Space TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: weakly-lindelof = false
public theorem cert7d89d9c9c770f470 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_weaklyLindelof
-- mysior-plane: weakly-locally-compact = false
public theorem cert8aafb4bd818f056c : ¬(WeaklyLocallyCompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_weaklyLocallyCompactSpace
-- mysior-plane: zero-dimensional = true
public theorem certf3af11743b7edfac : ZeroDimensionalSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- Result mysior-plane/closures-on-the-axis: Closures of open sets on the horizontal axis
noncomputable example := @TopologyByExample.MysiorPlane.eventually_axis_mem_closure
assert_standard_axioms TopologyByExample.MysiorPlane.eventually_axis_mem_closure
-- Condition nonempty of mysior-plane
public theorem cert0410bf2d7b9da755 : Nonempty TopologyByExample.MysiorPlane :=
    inferInstance
-- omega-one-tail-open-nat-hewitt-star
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailOpenNatHewittStar := inferInstance
-- omega-one-tail-open-nat-hewitt-star: arc-connected = true
public theorem cert23ee26ae52face5f : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.arcConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: biconnected = false
public theorem certe51af9830f73aa4d : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_biconnectedSpace
-- omega-one-tail-open-nat-hewitt-star: cardinality-c = true
public theorem cert5ba1c766b2affb86 : Cardinal.mk TopologyByExample.OmegaOneTailOpenNatHewittStar = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.card_c
-- omega-one-tail-open-nat-hewitt-star: coherent = false
public theorem certa768949f0f279060 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_coherent
-- omega-one-tail-open-nat-hewitt-star: compact = false
public theorem cert2061b64a15653ee8 : ¬(CompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_compactSpace
-- omega-one-tail-open-nat-hewitt-star: completely-normal = false
public theorem certb16fcdd027c85629 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_completelyNormalSpace
-- omega-one-tail-open-nat-hewitt-star: contractible = true
public theorem cert342bb22fed7d366d : ContractibleSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-open-nat-hewitt-star: countable-chain-condition = false
public theorem certa787af0db60e91ca : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailOpenNatHewittStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_ccc
-- omega-one-tail-open-nat-hewitt-star: countably-compact = true
public theorem cert4bf0d9061fd87052 : CountablyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.countablyCompactSpace
-- omega-one-tail-open-nat-hewitt-star: extremally-disconnected = false
public theorem cert08a59343497f0625 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_extremallyDisconnected
-- omega-one-tail-open-nat-hewitt-star: finitely-many-orbits = false
public theorem cert13d490aa54de046c : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-open-nat-hewitt-star: frechet-urysohn = false
public theorem cert4a32b061d06b985a : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_frechetUrysohn
-- omega-one-tail-open-nat-hewitt-star: h-space = true
public theorem certea87c6af393bb64e : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-open-nat-hewitt-star: has-countable-dispersion-set = false
public theorem cert7f366caa9902c717 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-open-nat-hewitt-star: homeomorphism-fixed-point-property = true
public theorem cert1160402da3aeb036 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-open-nat-hewitt-star: locally-arc-connected = false
public theorem certf53b0e04f842091f : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.not_locallyArcConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: locally-compact = false
public theorem certdd8099df42dd1d5a : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_locallyCompact
-- omega-one-tail-open-nat-hewitt-star: locally-path-connected = true
public theorem certf9fd3bad1a6d9171 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.locallyPathConnectedSpace
-- omega-one-tail-open-nat-hewitt-star: locally-relatively-compact = false
public theorem cert55d46dae3c2b0626 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-open-nat-hewitt-star: omega-bounded = false
public theorem certb2f4eaf49ba24f60 : ¬(∀ s : Set TopologyByExample.OmegaOneTailOpenNatHewittStar, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-open-nat-hewitt-star: second-category = false
public theorem certb77511f0c5e99fdf : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailOpenNatHewittStar)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.not_secondCategory
-- omega-one-tail-open-nat-hewitt-star: semiregular = false
public theorem certf3398639f406d5b3 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-open-nat-hewitt-star: sequential = true
public theorem cert57a13496dc530a95 : SequentialSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOpenNatHewittStar.sequential
-- omega-one-tail-open-nat-hewitt-star: sequentially-compact = true
public theorem certc22e8c0604f33a44 : SeqCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-open-nat-hewitt-star: t0 = true
public theorem cert403620b11e64118d : T0Space TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.t0Space
-- omega-one-tail-open-nat-hewitt-star: ultraconnected = true
public theorem cert7ba995d402f17e4f : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.ultraconnectedSpace
-- omega-one-tail-open-nat-hewitt-star: weakly-locally-compact = true
public theorem certff937cb777324f77 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-open-nat-hewitt-star: lindelof = false
public theorem cert1fac271a50293b7c : ¬(LindelofSpace TopologyByExample.OmegaOneTailOpenNatHewittStar) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-open-nat-hewitt-star
public theorem certeb13359acf4ceeb3 : Nonempty TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.nonempty
-- Condition nontrivial of omega-one-tail-open-nat-hewitt-star
public theorem certc2e0c5b7494e4cfe : Nontrivial TopologyByExample.OmegaOneTailOpenNatHewittStar :=
    TopologyByExample.OmegaOneTailOpenNatHewittStar.nontrivial
-- opc-arens-fort
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.ArensFort) := inferInstance
-- opc-arens-fort: alpha-1 = true
public theorem certc5a7c64b8338f228 : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.Alpha.opcArensFort
-- opc-arens-fort: basically-disconnected = false
public theorem cert7da0f1fb95aac4f5 : ¬(TopologyByExample.BasicallyDisconnectedSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_basic
-- opc-arens-fort: closed-retracts = false
public theorem cert41c16faa7a56ce6e : ¬(TopologyByExample.ClosedRetracts (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_closedRetracts
-- opc-arens-fort: countable-endomorphisms = false
public theorem cert39ce761941dc4d6f : ¬(TopologyByExample.CountableEndomorphisms (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.MoreEndomorphisms.arens
-- opc-arens-fort: countable-k-network = true
public theorem cert1d9cb8ce439e7557 : TopologyByExample.CountableKNetwork (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.OpcArensFort.countableKNetwork
-- opc-arens-fort: cozero-complemented = true
public theorem cert5720b2d28dbd9336 : TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CozeroMore.opc
-- opc-arens-fort: hereditarily-paracompact = true
public theorem cert1fd673cc0af695ad : TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CoverMore.arens
-- opc-arens-fort: k2-hausdorff = true
public theorem cert7ed6d2193f3f61e9 : TopologyByExample.CompactTests.KTwoHausdorff (OnePoint TopologyByExample.ArensFort) :=
    TopologyByExample.CompactTests.arens_k2h
-- opc-arens-fort: kc-space = false
public theorem cert6f7def80f3709e17 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
-- opc-arens-fort: semi-hausdorff = false
public theorem cert80ad00a8a0de55ab : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_semiHausdorff
-- opc-arens-fort: semiregular = false
public theorem certe88c6a59433b0d04 : ¬(TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_semiregularSpace
-- opc-arens-fort: weak-hausdorff = false
public theorem certa5f1cc7e953629d6 : ¬(TopologyByExample.WeakHausdorffSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_weakHausdorff
-- opc-arens-fort: first-countable = false
public theorem cert0507f84017ac8149 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.opc_arensFort_character.ge))
-- Result opc-arens-fort/compact-sets-finite: Compact subsets of the Arens–Fort space are finite
noncomputable example := @TopologyByExample.ArensFort.finite_of_isCompact
assert_standard_axioms TopologyByExample.ArensFort.finite_of_isCompact
-- Result opc-arens-fort/regular-open-sets-contain-p: Regular open sets containing $\infty$ contain $p$
noncomputable example := @TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
assert_standard_axioms TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
-- Condition nonempty of opc-arens-fort
public theorem certabf6edf7a9604877 : Nonempty (OnePoint TopologyByExample.ArensFort) :=
    inferInstance
-- opc-hewitt-condensed-comb
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittCondensedComb := inferInstance
-- opc-hewitt-condensed-comb: arc-connected = true
public theorem cert55eb369c870baf15 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.arcConnectedSpace
-- opc-hewitt-condensed-comb: strongly-connected = true
public theorem cert5ce989224aedd719 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-condensed-comb
public theorem cert25ab8e6ee75a1d9d : Nonempty TopologyByExample.OpcHewittCondensedComb :=
    inferInstance
-- Condition nontrivial of opc-hewitt-condensed-comb
public theorem cert3bc0875bb3d602da : Nontrivial TopologyByExample.OpcHewittCondensedComb :=
    TopologyByExample.OpcHewittCondensedComb.nontrivial
-- open-nat-bernstein-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OpenNatBernsteinIndiscrete := inferInstance
-- open-nat-bernstein-indiscrete: arc-connected = false
public theorem certd33fc0e0eadf976b : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_arcConnectedSpace
-- open-nat-bernstein-indiscrete: biconnected = false
public theorem cert9285ae33be91dd0d : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_biconnectedSpace
-- open-nat-bernstein-indiscrete: cardinality-c = true
public theorem cert2354ca26a385272d : Cardinal.mk TopologyByExample.OpenNatBernsteinIndiscrete = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.open_bernstein
-- open-nat-bernstein-indiscrete: coherent = true
public theorem certc4be843b3cc81ba4 : TopologyByExample.CoherentSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.coherentSpace
-- open-nat-bernstein-indiscrete: completely-normal = true
public theorem certbf02b1cdfb2d0100 : CompletelyNormalSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.completelyNormalSpace
-- open-nat-bernstein-indiscrete: contractible = true
public theorem cert54f5211c3fe7f600 : ContractibleSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-bernstein-indiscrete: countably-metacompact = false
public theorem cert2ee156b09bc75fbe : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_countablyMetacompactSpace
-- open-nat-bernstein-indiscrete: h-space = true
public theorem certa586f718055cbf93 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-bernstein-indiscrete: has-countable-dispersion-set = false
public theorem cert10e73c9147c03ff1 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_hasCountableDispersionSet
-- open-nat-bernstein-indiscrete: locally-compact = false
public theorem cert10737b8d7bc14925 : ¬(LocallyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_locallyCompactSpace
-- open-nat-bernstein-indiscrete: locally-connected = true
public theorem cert9565f6fd60074cb6 : LocallyConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.locallyConnectedSpace
-- open-nat-bernstein-indiscrete: locally-path-connected = false
public theorem cert20666f2e840b69c6 : ¬(LocallyPathConnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_locallyPathConnectedSpace
-- open-nat-bernstein-indiscrete: locally-relatively-compact = false
public theorem cert3edf98c503e4c8be : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_locallyRelativelyCompactSpace
-- open-nat-bernstein-indiscrete: second-category = false
public theorem cert996d1d25e4bca899 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatBernsteinIndiscrete)) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_secondCategory
-- open-nat-bernstein-indiscrete: second-countable = true
public theorem certd2364ba9e8c8a0d3 : SecondCountableTopology TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.secondCountableTopology
-- open-nat-bernstein-indiscrete: semiregular = false
public theorem cert722ea21e4f4a3ccf : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatBernsteinIndiscrete.not_semiregularSpace
-- open-nat-bernstein-indiscrete: t0 = false
public theorem cert07af20c296cfa05f : ¬(T0Space TopologyByExample.OpenNatBernsteinIndiscrete) :=
    TopologyByExample.OpenNatBernsteinIndiscrete.not_t0Space
-- open-nat-bernstein-indiscrete: ultraconnected = true
public theorem cert830ece0592e01559 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.ultraconnectedSpace
-- open-nat-bernstein-indiscrete: weakly-locally-compact = true
public theorem certa87f597cf2345527 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-bernstein-indiscrete
public theorem cert8bd77fc52f9154ba : Nonempty TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.nonempty
-- Condition nontrivial of open-nat-bernstein-indiscrete
public theorem certa303a8c443c70243 : Nontrivial TopologyByExample.OpenNatBernsteinIndiscrete :=
    TopologyByExample.OpenNatBernsteinIndiscrete.nontrivial
-- poset-two-zeros
noncomputable example : TopologicalSpace TopologyByExample.PosetTwoZeros := inferInstance
-- poset-two-zeros: alexandrov = true
public theorem certa60615634972396e : AlexandrovDiscrete TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: artinian = true
public theorem cert08c3dbea10a18e4e : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.artinian
-- poset-two-zeros: biconnected = false
public theorem certd99437b78f91f319 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_biconnected
-- poset-two-zeros: coherent = false
public theorem cert3b7fc7f542630aef : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
-- poset-two-zeros: compact = true
public theorem cert2941809879e27453 : CompactSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.compactSpace
-- poset-two-zeros: completely-normal = false
public theorem certeb8a8a542952c1a8 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
-- poset-two-zeros: countable = true
public theorem certd884b3c1fa2191a4 : Countable TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: d-space = true
public theorem cert0399000630f93224 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
-- poset-two-zeros: finite = false
public theorem cert3a4145299bbd5ca5 : ¬(Finite TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
-- poset-two-zeros: has-cut-point = false
public theorem cert3f47c86f4575ffea : ¬(TopologyByExample.HasCutPoint TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.CutMore.twoZeros
-- poset-two-zeros: hyperconnected = true
public theorem certd67b87f5a661a9b6 : PreirreducibleSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.preirreducibleSpace
-- poset-two-zeros: normal = true
public theorem cert740188f64039a0dc : NormalSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.normalSpace
-- poset-two-zeros: scattered = true
public theorem cert6f73f1bf0e0c179a : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.scatteredSpace
-- Condition nonempty of poset-two-zeros
public theorem certf753263c9c82deba : Nonempty TopologyByExample.PosetTwoZeros :=
    inferInstance
-- punctured-open-interval-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (ℝ ⊕ ℝ)) := inferInstance
-- punctured-open-interval-open-extension: arc-connected = true
public theorem cert271438f72970885a : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ ⊕ ℝ)) :=
    TopologyByExample.arcConnectedSpace_openExtension_realSum
-- real-indexed-sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.ContinuumSequentialFan := inferInstance
-- real-indexed-sequential-fan: cardinality-c = true
public theorem certb82b58c1aea2628f : Cardinal.mk TopologyByExample.ContinuumSequentialFan = Cardinal.continuum :=
    TopologyByExample.ContinuumSequentialFan.card_eq_continuum
-- real-indexed-sequential-fan: p-space = false
public theorem cert48896dbdb2e35604 : ¬(TopologyByExample.PSpace TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.ContinuumSequentialFan.not_pSpace
-- real-indexed-sequential-fan: t2 = true
public theorem certae42431eb295fdfe : T2Space TopologyByExample.ContinuumSequentialFan :=
    inferInstance
-- real-indexed-sequential-fan: weight-at-most-c = false
public theorem cert2f95a40a0a6c29cd : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.ContinuumSequentialFan.not_weightAtMostContinuum
-- real-indexed-sequential-fan: countable-chain-condition = false
public theorem cert71b026b5914ba51b : ¬(∀ S : Set (Set TopologyByExample.ContinuumSequentialFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.real_cellularity))
-- real-indexed-sequential-fan: countable-extent = false
public theorem certe0bbb1fb64cd077d : ¬(∀ s : Set TopologyByExample.ContinuumSequentialFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.real_extent))
-- real-indexed-sequential-fan: first-countable = false
public theorem cert4270073808cd029e : ¬(FirstCountableTopology TopologyByExample.ContinuumSequentialFan) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.LargeFans.real_character.ge))
-- real-indexed-sequential-fan: countable-pi-character = true
public theorem cert59917ba7705bf081 : TopologyByExample.CountablePiCharacter TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.real_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- real-indexed-sequential-fan: gdelta-points = true
public theorem certca9a0a134868acc2 : ∀ x : TopologyByExample.ContinuumSequentialFan, IsGδ ({x} : Set TopologyByExample.ContinuumSequentialFan) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.LargeFans.real_pseudocharacter)
-- real-indexed-sequential-fan: countable-tightness = true
public theorem cert5a938bd940a11c39 : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.real_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- Condition nonempty of real-indexed-sequential-fan
public theorem certf060838db9c75133 : Nonempty TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.ContinuumSequentialFan.instNonempty
-- Condition nontrivial of real-indexed-sequential-fan
public theorem certb0ccbba179bcfdf3 : Nontrivial TopologyByExample.ContinuumSequentialFan :=
    TopologyByExample.ContinuumSequentialFan.instNontrivial
-- real-projective-plane
noncomputable example : TopologicalSpace TopologyByExample.RealProjectivePlane := inferInstance
-- real-projective-plane: abelian-fundamental-group = true
public theorem cert6f1a76637a08541c : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
-- real-projective-plane: aspherical = false
public theorem certc5ec402c5d21088d : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
-- real-projective-plane: bihomogeneous = true
public theorem cert005874962f27acbe : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
-- real-projective-plane: compact = true
public theorem cert597a3fd91a2ecf92 : CompactSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.compactSpace
-- real-projective-plane: contractible = false
public theorem certd89a433031c64ee3 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
-- real-projective-plane: countable-dense-homogeneous = true
public theorem certb17f0ed3a4dfc0cd : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
-- real-projective-plane: cw-complex = true
public theorem certd489b2c05d983f06 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
-- real-projective-plane: dim-at-most-one = false
public theorem certb9f989d4ec6ef43e : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
-- real-projective-plane: finite-dimensional = true
public theorem cert6f55d61b5d7c3378 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
-- real-projective-plane: finite-fundamental-group = true
public theorem cert37bcceea7231c265 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
-- real-projective-plane: finite = false
public theorem cert1d5870ea6e354555 : ¬(Finite TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.RealProjectivePlane.not_finite
-- real-projective-plane: finitely-generated-homology = true
public theorem certbe3cfe3eb80790fb : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_finitelyGeneratedHomology
-- real-projective-plane: fixed-point-property = true
public theorem certa64568a72c5249b3 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
-- real-projective-plane: h-space = false
public theorem cert31ee1c783c0913c7 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
-- real-projective-plane: has-countable-dispersion-set = false
public theorem cert5e9e2712ecdcf913 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
-- real-projective-plane: linearly-orderable = false
public theorem cert00a77e3efb54dc46 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
-- real-projective-plane: locally-arc-connected = true
public theorem cert777947b1bc8af283 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
-- real-projective-plane: locally-n-euclidean = true
public theorem cert786ee93d9e348a3f : TopologyByExample.LocalModels.Fixed false TopologyByExample.RealProjectivePlane :=
    TopologyByExample.LocalModels.projective
-- real-projective-plane: locally-orderable = false
public theorem certb18ab2dea2284cad : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.LocalOrder.projectivePlane
-- real-projective-plane: metrizable = true
public theorem certabce031ac0a1a18a : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.metrizableSpace
-- real-projective-plane: path-connected = true
public theorem cert235c6b7beead13b8 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
-- real-projective-plane: rationally-acyclic = true
public theorem certb222937875f9ad56 : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_rationallyAcyclic
-- real-projective-plane: strongly-locally-homogeneous = true
public theorem certef9da794a37f735f : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
-- real-projective-plane: torsion-free-fundamental-group = false
public theorem certb8b27597f384f1b6 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
-- real-projective-plane: torsion-free-homology = false
public theorem cert270a06513d1aa43d : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeHomology
-- real-projective-plane: torsion-homeomorphism-group = false
public theorem certee287ddf3d1f7c3e : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
-- real-projective-plane: trivial-first-homology = false
public theorem cert1192a1eb90482e3a : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CWManifolds.realProjectivePlane_not_trivialFirstHomology
-- Result real-projective-plane/sphere-quotient: The quotient of the sphere by antipodal points
noncomputable example := @TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
assert_standard_axioms TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
-- Condition nonempty of real-projective-plane
public theorem cert6a75f12a4cea9e6d : Nonempty TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nonempty
-- Condition nontrivial of real-projective-plane
public theorem certa37f2a14af3d66fd : Nontrivial TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nontrivial
-- reciprocal-deletion-plus-point
noncomputable example : TopologicalSpace (TopologyByExample.PolishLineGap.Space ⊕ Unit) := inferInstance
-- reciprocal-deletion-plus-point: linearly-orderable = false
public theorem certf5926310ba0faee8 : ¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ Unit), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ Unit) _ o.toPreorder) :=
    TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
-- rigid-real-power
noncomputable example : TopologicalSpace TopologyByExample.RigidRealPower := inferInstance
-- rigid-real-power: completely-metrizable = true
public theorem certaa7007514c128050 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
-- rigid-real-power: contractible = true
public theorem cert2043b895cf64efdb : ContractibleSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.contractibleSpace
-- rigid-real-power: fixed-point-property = false
public theorem certfebad959c1c99988 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_fixedPointProperty
-- rigid-real-power: has-countable-dispersion-set = false
public theorem cert247eb2b826daaabb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
-- rigid-real-power: locally-connected = true
public theorem certf07a0825808489e9 : LocallyConnectedSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.locallyConnectedSpace
-- rigid-real-power: nowhere-locally-compact = false
public theorem cert16b05d3607303f50 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
-- rigid-real-power: rigid = true
public theorem cert83ae80bb25281006 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.rigidSpace
-- rigid-real-power: separable = true
public theorem cert59d2c86b1e6c5e54 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.separableSpace
-- rigid-real-power: sigma-compact = false
public theorem certbdc580c8585f74f7 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_sigmaCompactSpace
-- rigid-real-power: weakly-infinite-dimensional = false
public theorem certd0d52ce86dc7d408 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
    TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of rigid-real-power
public theorem cert9e05043685cb17aa : Nonempty TopologyByExample.RigidRealPower :=
    @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
-- Condition nontrivial of rigid-real-power
public theorem certcaba6cccea7a0055 : Nontrivial TopologyByExample.RigidRealPower :=
    TopologyByExample.RigidRealPower.nontrivial
-- scattered-double-interval
noncomputable example : TopologicalSpace TopologyByExample.ScatteredDoubleInterval := inferInstance
-- scattered-double-interval: biconnected = false
public theorem cert2881c456533a0ea3 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_biconnectedSpace
-- scattered-double-interval: cardinality-c = true
public theorem cert9344427f632b940e : Cardinal.mk TopologyByExample.ScatteredDoubleInterval = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.mk_eq_continuum
-- scattered-double-interval: coherent = true
public theorem cert80076dda3449c800 : TopologyByExample.CoherentSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.coherentSpace
-- scattered-double-interval: connected = true
public theorem certd07bbc3b54686776 : PreconnectedSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.ScatteredDoubleInterval.preconnectedSpace
-- scattered-double-interval: countable-chain-condition = false
public theorem cert478fba6f0f69b324 : ¬(∀ S : Set (Set TopologyByExample.ScatteredDoubleInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_ccc
-- scattered-double-interval: countably-metacompact = false
public theorem certa16a14b090e910cd : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_countablyMetacompactSpace
-- scattered-double-interval: first-countable = true
public theorem cert1b0692650aa7c9a2 : FirstCountableTopology TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.firstCountableTopology
-- scattered-double-interval: has-countable-dispersion-set = false
public theorem cert2487434e43d75ed7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_hasCountableDispersionSet
-- scattered-double-interval: limit-point-compact = false
public theorem cert83afbc17359accfd : ¬(∀ s : Set TopologyByExample.ScatteredDoubleInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_limitPointCompact
-- scattered-double-interval: lindelof = false
public theorem cert3bd0209389389281 : ¬(LindelofSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_lindelofSpace
-- scattered-double-interval: normal = false
public theorem certec3bed8174397b8f : ¬(NormalSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_normalSpace
-- scattered-double-interval: pseudocompact = true
public theorem certd555332159e6fc87 : TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.pseudocompactSpace
-- scattered-double-interval: scattered = true
public theorem cert49c5f5a87071e271 : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleInterval :=
    TopologyByExample.ScatteredDoubleInterval.scatteredSpace
-- scattered-double-interval: semiregular = false
public theorem cert4e2ec1937d02f49f : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_semiregularSpace
-- scattered-double-interval: sigma-locally-finite-base = false
public theorem cert3f20affffc6caa19 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_sigmaLocallyFiniteBase
-- scattered-double-interval: strongly-connected = false
public theorem certe4e81fc035a0aa71 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.ScatteredDoubleInterval.not_stronglyConnectedSpace
-- scattered-double-interval: weakly-locally-compact = false
public theorem certd02aec7672c74d3c : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredDoubleInterval) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredDoubleIntervalClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-double-interval
public theorem certd4a15e7c122bacf7 : Nonempty TopologyByExample.ScatteredDoubleInterval :=
    inferInstance
-- Condition nontrivial of scattered-double-interval
public theorem cert16c63a4b0c6c9392 : Nontrivial TopologyByExample.ScatteredDoubleInterval :=
    inferInstance
-- scattered-plane-two-line-quotient
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHScattered.Double required_pos_ch) := inferInstance
-- scattered-plane-two-line-quotient: first-countable = false
public theorem cert18f2314e0d9269ef (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHScattered.Double required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_not_firstCountableTopology required_pos_ch
-- scattered-plane-two-line-quotient: perfectly-normal = true
public theorem certd9ba32abf632876a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: scattered = true
public theorem cert805f7c813e95dec5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: separable = true
public theorem cert3212a2cb48b7a48d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_separableSpace required_pos_ch
-- scattered-plane-two-line-quotient: sequential = true
public theorem certb109e45685069a6f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.CHScattered.Double required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.double_sequentialSpace required_pos_ch
-- scattered-plane-two-line-quotient: t2 = true
public theorem cert0ce3dc63ab3fcfd0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- scattered-plane-two-line-quotient: totally-separated = false
public theorem certfae289cc8fd654f5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.CHScattered.Double required_pos_ch)) :=
    TopologyByExample.CHScattered.Double.not_totallySeparatedSpace required_pos_ch
-- Condition nonempty of scattered-plane-two-line-quotient
public theorem certf743b8b198e2ea3b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- Condition nontrivial of scattered-plane-two-line-quotient
public theorem cert5367feebfaee5df0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHScattered.Double required_pos_ch) :=
    inferInstance
-- sequential-fan-times-rationals
noncomputable example : TopologicalSpace (TopologyByExample.SequentialFan × ℚ) := inferInstance
-- sequential-fan-times-rationals: sequential = false
public theorem certa2c21760e343524f : ¬(SequentialSpace (TopologyByExample.SequentialFan × ℚ)) :=
    TopologyByExample.CoreProductTransfers.sequentialFanTimesRationals_not_sequentialSpace
-- sequential-fan-times-rationals: first-countable = false
public theorem certdbbb64dbeb453ff5 : ¬(FirstCountableTopology (TopologyByExample.SequentialFan × ℚ)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_rat.ge))
-- Condition nonempty of sequential-fan-times-rationals
public theorem certa678f4a3cb6e5db0 : Nonempty (TopologyByExample.SequentialFan × ℚ) :=
    inferInstance
-- sierpinski-square
noncomputable example : TopologicalSpace (Prop × Prop) := inferInstance
-- sierpinski-square: abelian-homeomorphism-group = true
public theorem certd1109238c8e3744a : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
-- sierpinski-square: completely-normal = false
public theorem cert4c98c50cc562d97c : ¬(CompletelyNormalSpace (Prop × Prop)) :=
    TopologyByExample.SierpinskiSquare.not_completelyNormalSpace
-- sierpinski-square: door = false
public theorem cert8d782a14991419e2 : ¬(TopologyByExample.DoorSpace (Prop × Prop)) :=
    TopologyByExample.SierpinskiSquare.not_door
-- sierpinski-square: homeomorphism-fixed-point-property = true
public theorem cert0fbacd60a1cede60 : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
-- sierpinski-square: rigid = false
public theorem certf05f43a3fb40b265 : ¬(TopologyByExample.RigidSpace (Prop × Prop)) :=
    TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
-- sierpinski-square: at-least-four-points = true
public theorem cert80e0d01ab621ad19 : 4 ≤ Cardinal.mk (Prop × Prop) :=
    by rw [TopologyByExample.Cardinals.Sizes.sierpinskiSquare]
-- Result sierpinski-square/diamond-poset: The Alexandrov topology of the diamond
noncomputable example := @TopologyByExample.SierpinskiSquare.isUpperSet
assert_standard_axioms TopologyByExample.SierpinskiSquare.isUpperSet
-- single-ultrafilter-square
noncomputable example : TopologicalSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) := inferInstance
-- single-ultrafilter-square: extremally-disconnected = false
public theorem cert700d071b3012a2c2 : ¬(ExtremallyDisconnected (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    TopologyByExample.CoreProductTransfers.singleUltrafilterSquare_not_extremallyDisconnected
-- single-ultrafilter-square: first-countable = false
public theorem certc385f50fa1f696f1 : ¬(FirstCountableTopology (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.singleSquare_character.ge))
-- Condition nonempty of single-ultrafilter-square
public theorem cert01d5f46c793250d4 : Nonempty (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    ⟨(none, none)⟩
-- sphere-cross-three-sphere
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := inferInstance
-- sphere-cross-three-sphere: euler-characteristic-zero = true
public theorem certf25870c1742e13a4 : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
    TopologyByExample.SphereManifolds.ThreeSphere.eulerProduct
-- sphere-cross-three-sphere: torsion-free-homology = true
public theorem cert150c843062d4addd : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
    TopologyByExample.SphereManifolds.ThreeSphere.productHomology
-- suslin-parovicenko-interval
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-parovicenko-interval: compact = true
public theorem certf7fd17af9047e547 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.compactSpace
-- suslin-parovicenko-interval: connected = false
public theorem cert74ed87c4065f8917 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_preconnectedSpace
-- suslin-parovicenko-interval: hereditarily-paracompact = true
public theorem cert3989c273069d610c (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.hereditarilyParacompactSpace
-- suslin-parovicenko-interval: hereditarily-separable = false
public theorem cert723031c9b00dc578 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_hereditarilySeparableSpace
-- suslin-parovicenko-interval: perfectly-normal = true
public theorem cert9cb32fae048e775c (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.perfectlyNormalSpace
-- suslin-parovicenko-interval: scattered = false
public theorem cert5aed1dc8203f9dc5 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_scatteredSpace
-- suslin-parovicenko-interval: separable = true
public theorem cert5da7f1cc106928f8 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.SeparableSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.separableSpace
-- suslin-parovicenko-interval: t2 = true
public theorem cert111b4069169fb8c7 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.t2Space
-- suslin-parovicenko-interval: zero-dimensional = false
public theorem certdde7353d18d7bb88 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinParovicenkoInterval.not_zeroDimensionalSpace
-- Condition nonempty of suslin-parovicenko-interval
public theorem certb1a514730904c3a1 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.nonempty
-- Condition nontrivial of suslin-parovicenko-interval
public theorem certf326eedf53fe3f0b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinParovicenkoInterval.nontrivial
-- swingle-scott-local
noncomputable example : TopologicalSpace TopologyByExample.SwingleScottLocal := inferInstance
-- swingle-scott-local: biconnected = true
public theorem cert39cf41a26371e3e2 : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.biconnectedSpace
-- swingle-scott-local: cardinality-at-most-2-to-c = true
public theorem cert0cbfde319cf80ee8 : Cardinal.mk TopologyByExample.SwingleScottLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.cardinalityAtMostTwoToContinuum
-- swingle-scott-local: cardinality-c = false
public theorem cert46733cd924e7bb1a : ¬(Cardinal.mk TopologyByExample.SwingleScottLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_cardinalityContinuum
-- swingle-scott-local: countable-chain-condition = true
public theorem cert38f3a9ba762667cb : ∀ S : Set (Set TopologyByExample.SwingleScottLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.countableChainCondition
-- swingle-scott-local: countable-tightness = false
public theorem cert0b9b0c66e1dcd589 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_countablyTightSpace
-- swingle-scott-local: countably-metacompact = false
public theorem certd12206b0f1ec1399 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_countablyMetacompactSpace
-- swingle-scott-local: functionally-hausdorff = false
public theorem cert0c7b86bc670b1bfb : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_functionallyHausdorffSpace
-- swingle-scott-local: has-dispersion-point = false
public theorem cert06663019a39bacef : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_hasDispersionPoint
-- swingle-scott-local: lindelof = false
public theorem cert03591bb8470ab5a6 : ¬(LindelofSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_lindelofSpace
-- swingle-scott-local: pseudocompact = false
public theorem cert43b489cb47bec554 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_pseudocompactSpace
-- swingle-scott-local: regular = false
public theorem cert19395875e8584da0 : ¬(RegularSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_regularSpace
-- swingle-scott-local: second-category = false
public theorem certd08daa1fb317fe6b : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleScottLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_secondCategory
-- swingle-scott-local: semiregular = false
public theorem cert7167350f7f4441d5 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_semiregularSpace
-- swingle-scott-local: sequentially-discrete = false
public theorem cert45e7919ce372a631 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottLocal.not_sequentiallyDiscreteSpace
-- swingle-scott-local: strongly-connected = false
public theorem cert4414b1f0ef451b09 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleScottLocal) :=
    TopologyByExample.SwingleScottLocal.not_stronglyConnectedSpace
-- swingle-scott-local: urysohn = true
public theorem cert5342377dca6d1d3e : T25Space TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.t25Space
-- Condition nonempty of swingle-scott-local
public theorem certb08f8d7854a2027a : Nonempty TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.nonempty
-- Condition nontrivial of swingle-scott-local
public theorem certe8b56e2b7325192d : Nontrivial TopologyByExample.SwingleScottLocal :=
    TopologyByExample.SwingleScottLocal.nontrivial
-- three-point-discrete
noncomputable example : TopologicalSpace TopologyByExample.ThreePointDiscrete := inferInstance
-- three-point-discrete: abelian-homeomorphism-group = false
public theorem cert1f7fba0d668d4da3 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) :=
    TopologyByExample.ThreePointDiscrete.not_abelian
-- three-point-discrete: discrete = true
public theorem certa3e742ae99fb3eba : DiscreteTopology TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-point-discrete: finite = true
public theorem certd067eb6d2337378a : Finite TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-point-discrete: at-least-three-points = true
public theorem certb7b772f354c750e2 : 3 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete :=
    by rw [TopologyByExample.SmallCardinalities.fin_three]
-- three-point-discrete: at-least-four-points = false
public theorem cert51aa7a06d6444ffa : ¬(4 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete) :=
    by rw [TopologyByExample.SmallCardinalities.fin_three]; norm_num
-- Condition nonempty of three-point-discrete
public theorem certc599aaa2574a68ba : Nonempty TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- Condition nontrivial of three-point-discrete
public theorem certde5194cf3e9c81df : Nontrivial TopologyByExample.ThreePointDiscrete :=
    inferInstance
-- three-sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WThree := inferInstance
-- three-sphere-oscillating-wedge: compact = true
public theorem certb8380defb1ddf43a : CompactSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.compact
-- three-sphere-oscillating-wedge: connected = true
public theorem certaf8e335096b6519b : PreconnectedSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.connected
-- three-sphere-oscillating-wedge: cw-complex = true
public theorem cert21115152db8978cc : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.cw
-- three-sphere-oscillating-wedge: euler-characteristic-zero = true
public theorem certd0fc5aee5d8492e3 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.euler
-- three-sphere-oscillating-wedge: finitely-many-orbits = false
public theorem certc397fa354914a00d : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree) :=
    TopologyByExample.Wild.WThree.orbits
-- three-sphere-oscillating-wedge: fixed-point-property = false
public theorem cert78a788630cd5bf09 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree) :=
    TopologyByExample.Wild.WThree.fpp
-- three-sphere-oscillating-wedge: h-space = true
public theorem cert239fe286c0ff7b73 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hspace
-- three-sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert9c6fa4ce9290dd57 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hfpp
-- three-sphere-oscillating-wedge: simply-connected = true
public theorem certd0c48b76e213ef31 : SimplyConnectedSpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.simply
-- three-sphere-oscillating-wedge: torsion-free-homology = true
public theorem cert76a4849c4ee1eb0a : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree :=
    TopologyByExample.Wild.WThree.hom
-- Condition nonempty of three-sphere-oscillating-wedge
public theorem cert6e7ce93bcb5f52c0 : Nonempty TopologyByExample.Wild.WThree :=
    inferInstance
-- two-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
-- two-rigid-dendrites: abelian-homeomorphism-group = true
public theorem cert7323321b88bb078a : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
-- two-rigid-dendrites: finite-homeomorphism-group = true
public theorem cert223e448a055016d9 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
-- two-rigid-dendrites: homeomorphism-fixed-point-property = false
public theorem cert32fb47627d9fb039 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
-- two-rigid-dendrites: rigid = false
public theorem certfcc01a4f422c0f17 : ¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
-- ultrafilter-corkscrew-tree-irregular-lattice
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice := inferInstance
-- ultrafilter-corkscrew-tree-irregular-lattice: biconnected = true
public theorem cert2512ff632406a3b2 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.biconnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: cardinality-at-most-c = true
public theorem certb8a3e4e7b480060c : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-c: ch → cardinality-c = true
public theorem cert3fd223ad1e198fa9 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-c: ~ch → cardinality-c = false
public theorem certb76ae3aeef18d997 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 1 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert2a0a5de5887c81e7 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- Case 2 of ultrafilter-corkscrew-tree-irregular-lattice/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert8803fad8b77b8d42 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.irregularTree_card
-- ultrafilter-corkscrew-tree-irregular-lattice: countable-chain-condition = false
public theorem cert4d65b0d6689edad9 : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_ccc
-- ultrafilter-corkscrew-tree-irregular-lattice: countable-tightness = false
public theorem cert5f4c99dd6d4c505a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: countable = false
public theorem cert8ad96a20c753d988 : ¬(Countable TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.DispersionCardinality.irregularTree_not_countable
-- ultrafilter-corkscrew-tree-irregular-lattice: countably-metacompact = true
public theorem cert733dd17273bf19a3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: countably-paracompact = false
public theorem cert5349b8940221fae4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: has-countable-dispersion-set = true
public theorem cert2c5889b9b6d39369 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-irregular-lattice: has-dispersion-point = false
public theorem cert0d8e8d1dba49d964 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-irregular-lattice: homeomorphism-fixed-point-property = true
public theorem cert2a28fb25994c3aae : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-irregular-lattice: metacompact = false
public theorem cert25b7b4c3cc2cca4e : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_metacompactSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: regular = false
public theorem certf9bc1816199af522 : ¬(RegularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_regularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: second-category = false
public theorem cert76277f65fd3d907b : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_secondCategory
-- ultrafilter-corkscrew-tree-irregular-lattice: semiregular = true
public theorem cert50710abd55347b56 : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_semiregularSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: sequentially-discrete = false
public theorem cert429616642aedc0e1 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLattice_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: strongly-connected = true
public theorem cert797de3a7b6561506 : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-irregular-lattice: subsingleton = false
public theorem certe8fbe7c14feafd83 : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice) :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.not_subsingleton
-- ultrafilter-corkscrew-tree-irregular-lattice: urysohn = true
public theorem certfc1e9d27f3a6d68f : T25Space TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.t25Space
-- Result ultrafilter-corkscrew-tree-irregular-lattice/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.irregularTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.irregularTree_card
-- Condition nonempty of ultrafilter-corkscrew-tree-irregular-lattice
public theorem cert04bc7cb2977cfb51 : Nonempty TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-irregular-lattice
public theorem cert0afd234b80bb6b7b : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice :=
    inferInstance
-- uniform-cone-bing-example-h
noncomputable example : TopologicalSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) := inferInstance
-- uniform-cone-bing-example-h: countable-tightness = false
public theorem cert3aeb11bd1bb3ad6e : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space)) :=
    TopologyByExample.BingExampleHCone.not_countablyTightSpace
-- uniform-cone-bing-example-h: metacompact = false
public theorem cert285ad9328161a21f : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space)) :=
    TopologyByExample.BingExampleHCone.not_metacompactSpace
-- Condition nonempty of uniform-cone-bing-example-h
public theorem certb3e94b7d41f59e11 : Nonempty (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) :=
    inferInstance
-- Condition nontrivial of uniform-cone-bing-example-h
public theorem cert0cbae5aee9eed07a : Nontrivial (TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.UniformCone.nontrivial
-- wheel-detached-spokes
noncomputable example : TopologicalSpace TopologyByExample.WheelDetachedSpokes := inferInstance
-- wheel-detached-spokes: connected = true
public theorem cert75090b442e1d5a3e : PreconnectedSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.preconnectedSpace
-- wheel-detached-spokes: cut-point-space = false
public theorem cert9aff8af6d1cd4cd2 : ¬(TopologyByExample.CutPointSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.CutMore.wheelEnd
-- wheel-detached-spokes: embeddable-in-euclidean-space = true
public theorem certa8a151b55a5ced92 : TopologyByExample.EuclideanEmbeddable TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.EuclideanEmbeddable.planar
-- wheel-detached-spokes: has-countable-dispersion-set = true
public theorem certdccee797f06765e9 : TopologyByExample.HasCountableDispersionSet TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.wheelDetachedSpokes_hasCountableDispersionSet
-- wheel-detached-spokes: has-cut-point = true
public theorem cert8fd1197a1233f9ee : TopologyByExample.HasCutPoint TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.CutMore.wheel
-- wheel-detached-spokes: locally-connected = false
public theorem certb8845cc1822771ed : ¬(LocallyConnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace
-- wheel-detached-spokes: metrizable = true
public theorem certdee9e46f934773e3 : TopologicalSpace.MetrizableSpace TopologyByExample.WheelDetachedSpokes :=
    inferInstance
-- wheel-detached-spokes: path-connected = false
public theorem cert5bbe230c25055718 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace
-- wheel-detached-spokes: second-category = false
public theorem cert0e526dc4c8f2c591 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.WheelDetachedSpokes)) :=
    TopologyByExample.WheelDetachedSpokes.not_not_isMeagre_univ
-- wheel-detached-spokes: sigma-compact = true
public theorem cert5ebbf634bb5c31f6 : SigmaCompactSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.sigmaCompactSpace
-- wheel-detached-spokes: sigma-connected = false
public theorem cert63ac2ea9e4cd6ec3 : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.RadialMore.wheel
-- wheel-detached-spokes: totally-path-disconnected = false
public theorem cert041926240ae3cddd : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_totallyPathDisconnectedSpace
-- Result wheel-detached-spokes/spoke-nowhere-dense: Each spoke is nowhere dense
noncomputable example := @TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
assert_standard_axioms TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
-- Condition nonempty of wheel-detached-spokes
public theorem certde74e14054135132 : Nonempty TopologyByExample.WheelDetachedSpokes :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces13
