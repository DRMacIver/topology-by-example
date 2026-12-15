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
public import TopologyByExample.Cardinals.StandardExtraFort
public import TopologyByExample.Cardinals.StandardKhalimsky
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardStoneCofinite
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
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
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.CoCompact
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CombCylinderFixedPoint
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HausdorffBranchSpace
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KnasterNyikosBouquet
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
public import TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RudinTree
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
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
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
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
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.KatetovMetacompact
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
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
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalCardinalities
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

namespace TopologyByExample.Generated.ContentCheck.Spaces04

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- arcless-hereditarily-decomposable-continuum
noncomputable example : TopologicalSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
-- arcless-hereditarily-decomposable-continuum: biconnected = false
public theorem cert36b9eac2bdf20218 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.SineInsertionConstruction.not_biconnected
-- arcless-hereditarily-decomposable-continuum: compact = true
public theorem cert3b9c261275cde810 : CompactSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: connected = true
public theorem cert413792bce1facc80 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: embeddable-in-real-line = false
public theorem certb9649d2850675ef1 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
-- arcless-hereditarily-decomposable-continuum: has-countable-dispersion-set = true
public theorem certac33b3611fc170d2 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space :=
    TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
-- arcless-hereditarily-decomposable-continuum: locally-connected = false
public theorem cert98e1365da1b88c81 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
    TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
-- arcless-hereditarily-decomposable-continuum: metrizable = true
public theorem certac1634bf7171bf61 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- arcless-hereditarily-decomposable-continuum: second-countable = true
public theorem cert1c3b35330ec2c504 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
    TopologyByExample.SineInsertionConstruction.secondCountableTopology
-- arcless-hereditarily-decomposable-continuum: totally-path-disconnected = true
public theorem certccfda6960632fc1e : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space :=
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
public theorem cert27ccc3cca354f636 : Nonempty TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- Condition nontrivial of arcless-hereditarily-decomposable-continuum
public theorem certcf96a0d9e5e000dc : Nontrivial TopologyByExample.SineInsertionConstruction.Space :=
    inferInstance
-- bing-example-g
noncomputable example : TopologicalSpace TopologyByExample.BingExampleG.Space := inferInstance
-- bing-example-g: below-measurable = true
public theorem certc372cf9044138cb2 : TopologyByExample.BelowMeasurable TopologyByExample.BingExampleG.Space :=
    TopologyByExample.BelowMeasurable.bing
-- bing-example-g: cardinality-at-most-2-to-c = false
public theorem cert56a813429acbb7f7 : ¬(Cardinal.mk TopologyByExample.BingExampleG.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BingExampleG.not_cardinality_atMost
-- bing-example-g: closed-discrete-continuum = true
public theorem cert3655a13c33fe9833 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BingExampleG.closed_discrete_continuum
-- bing-example-g: collectionwise-hausdorff = false
public theorem cert74c2708f02c206cd : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_collectionwiseHausdorff
-- bing-example-g: completely-normal = true
public theorem cert44ce443cf701bbf7 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: countable-chain-condition = false
public theorem cert722e75b4d6683480 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleG.not_countableChainCondition
-- bing-example-g: countable-tightness = false
public theorem cert3ede98e46aad44fb : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingSupport.g_not_tight
-- bing-example-g: countably-paracompact = true
public theorem cert8733e9f0dede3959 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: extremally-disconnected = false
public theorem cert43ea328a342f8b52 : ¬(ExtremallyDisconnected TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_extremallyDisconnected
-- bing-example-g: first-countable = false
public theorem certc372cafa1954f507 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_firstCountableTopology
-- bing-example-g: fully-t4 = false
public theorem cert904b7ce1b00cc5a2 : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_fullyT4Space
-- bing-example-g: gdelta-points = false
public theorem cert31df82f6b0951144 : ¬(∀ x : TopologyByExample.BingExampleG.Space, IsGδ ({x} : Set TopologyByExample.BingExampleG.Space)) :=
    TopologyByExample.BingExampleG.not_gdeltaPoints
-- bing-example-g: metacompact = false
public theorem cert896c283ad88a2ac8 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_metacompactSpace
-- bing-example-g: p-space = false
public theorem certaedd3edce217ea44 : ¬(TopologyByExample.PSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_p_space
-- bing-example-g: perfectly-normal = false
public theorem cert8d114f00d62c7520 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_perfectlyNormalSpace
-- bing-example-g: radial = false
public theorem cert387283da642b10dd : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingSupport.g_not_radial
-- bing-example-g: scattered = true
public theorem cert5d49224e7af841da : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-example-g: sequentially-discrete = false
public theorem certf46acfda1f84a189 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingExampleG.not_sequentiallyDiscreteSpace
-- bing-example-g: shrinking = true
public theorem cert0b18a91584cfb605 : TopologyByExample.ShrinkingSpace TopologyByExample.BingExampleG.Space :=
    TopologyByExample.BingExampleG.shrinkingSpace
-- bing-example-g: weakly-locally-compact = false
public theorem cert483ff4254621abb5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) :=
    TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
-- bing-example-g: zero-dimensional = true
public theorem cert1800e5963b756fdb : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space :=
    inferInstance
-- Result bing-example-g/compatible-cylinders: Infinitely many assigned cylinders have a common point
noncomputable example := @TopologyByExample.BingExampleG.infinite_cylinders
assert_standard_axioms TopologyByExample.BingExampleG.infinite_cylinders
-- Condition nonempty of bing-example-g
public theorem cert64197f93d491d720 : Nonempty TopologyByExample.BingExampleG.Space :=
    inferInstance
-- Condition nontrivial of bing-example-g
public theorem certcb62a6c5bd0b342b : Nontrivial TopologyByExample.BingExampleG.Space :=
    inferInstance
-- bing-h-arc-space
noncomputable example : TopologicalSpace TopologyByExample.BingHArcSpace := inferInstance
-- bing-h-arc-space: cardinality-at-most-2-to-c = false
public theorem cert30c9f5ff252462d6 : ¬(Cardinal.mk TopologyByExample.BingHArcSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_cardinality_atMost
-- bing-h-arc-space: connected = true
public theorem cert5ca43cda123737ff : PreconnectedSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.preconnectedSpace
-- bing-h-arc-space: countable-chain-condition = false
public theorem certf73a5a10c7076ace : ¬(∀ S : Set (Set TopologyByExample.BingHArcSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_countableChainCondition
-- bing-h-arc-space: countable-tightness = false
public theorem cert1119d94300fd97bb : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingSupport.arc_not_tight
-- bing-h-arc-space: fully-t4 = false
public theorem certe285a4ffff16fc0e : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_fullyT4Space
-- bing-h-arc-space: has-countable-dispersion-set = false
public theorem cert182969b70390a1b6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_hasCountableDispersionSet
-- bing-h-arc-space: locally-path-connected = true
public theorem cert20aff533eb0276df : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
-- bing-h-arc-space: metacompact = false
public theorem cert96db9e9d75b39544 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_metacompactSpace
-- bing-h-arc-space: paracompact = false
public theorem certc6d3a07daac15172 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingHArcSpace.not_paracompactSpace
-- bing-h-arc-space: perfectly-normal = true
public theorem cert30f525296a35dbc2 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.perfectlyNormalSpace
-- bing-h-arc-space: radial = false
public theorem cert37181e93a7cb6346 : ¬(TopologyByExample.RadialSpace TopologyByExample.BingHArcSpace) :=
    TopologyByExample.BingSupport.arc_not_radial
-- bing-h-arc-space: second-category = true
public theorem cert30f99dddfe2ec847 : ¬ IsMeagre (Set.univ : Set TopologyByExample.BingHArcSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.secondCategory
-- bing-h-arc-space: t2 = true
public theorem cert18ae2e11c6ef8c4a : T2Space TopologyByExample.BingHArcSpace :=
    TopologyByExample.BingHArcSpace.t2Space
-- Condition nonempty of bing-h-arc-space
public theorem cert94c6cf98d449386a : Nonempty TopologyByExample.BingHArcSpace :=
    inferInstance
-- Condition nontrivial of bing-h-arc-space
public theorem certa97c15f6b0bb43e2 : Nontrivial TopologyByExample.BingHArcSpace :=
    inferInstance
-- brian-stack
noncomputable example : TopologicalSpace TopologyByExample.BrianStack.Space := inferInstance
-- brian-stack: cardinality-c = true
public theorem certb5d3e91d98b3b9b4 : Cardinal.mk TopologyByExample.BrianStack.Space = Cardinal.continuum :=
    TopologyByExample.BrianStack.cardinality
-- brian-stack: first-countable = true
public theorem cert8a39b5ae3c251a07 : FirstCountableTopology TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.first_countable
-- brian-stack: lindelof = true
public theorem certeb66f4313893a626 : LindelofSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.lindelof
-- brian-stack: pseudocompact = false
public theorem certee6938a858f73630 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BrianStack.Space) :=
    TopologyByExample.BrianStack.not_pseudocompact
-- brian-stack: scattered = true
public theorem cert305e0205f9d1e6d8 : TopologyByExample.ScatteredSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.scattered
-- brian-stack: submetrizable = true
public theorem cert672b34f9a90d5201 : TopologyByExample.SubmetrizableSpace TopologyByExample.BrianStack.Space :=
    TopologyByExample.BrianStack.submetrizable
-- Condition nonempty of brian-stack
public theorem certc28dd90b5719db85 : Nonempty TopologyByExample.BrianStack.Space :=
    inferInstance
-- Condition nontrivial of brian-stack
public theorem cert3a1fa769d0e7781c : Nontrivial TopologyByExample.BrianStack.Space :=
    inferInstance
-- butterfly-space
noncomputable example : TopologicalSpace TopologyByExample.Butterfly := inferInstance
-- butterfly-space: baire = true
public theorem cert110f7e0138cad5ef : BaireSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.baireSpace
-- butterfly-space: cardinality-c = true
public theorem certc9a121cb611deed5 : Cardinal.mk TopologyByExample.Butterfly = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.butterfly
-- butterfly-space: countable-network = true
public theorem cert0bb82bba75bba21e : TopologyByExample.CountableNetwork TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.countableNetwork
-- butterfly-space: first-countable = true
public theorem cert8b03dae5f528f4d3 : FirstCountableTopology TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.firstCountableTopology
-- butterfly-space: fixed-point-property = false
public theorem cert8492b9bd5c884013 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_fixedPointProperty
-- butterfly-space: has-countable-dispersion-set = false
public theorem cert9368fa6431a0d68c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Butterfly) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.butterfly_not_hasCountableDispersionSet
-- butterfly-space: hereditarily-lindelof = true
public theorem cert16b89436d6152786 : HereditarilyLindelofSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.hereditarilyLindelofSpace
-- butterfly-space: locally-arc-connected = true
public theorem certed68987cf8e585a8 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.locallyArcConnectedSpace
-- butterfly-space: monotonically-normal = true
public theorem certefcd57b9a6157217 : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Butterfly :=
    TopologyByExample.SatV2.monotonicallyNormal_butterfly
-- butterfly-space: path-connected = true
public theorem cert048da52ab47f82f4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.pathPreconnectedSpace
-- butterfly-space: regular = true
public theorem cert3c8c15aaed6bbbd4 : RegularSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.regularSpace
-- butterfly-space: second-countable = false
public theorem cert3f3f30e811452bb0 : ¬(SecondCountableTopology TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_secondCountableTopology
-- butterfly-space: semimetrizable = true
public theorem certc3b30e168a3cb846 : TopologyByExample.Develop.Semi TopologyByExample.Butterfly :=
    TopologyByExample.SatV2.semi_butterfly
-- butterfly-space: separable = true
public theorem certc31c03195375b06c : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.separableSpace
-- butterfly-space: sigma-compact = true
public theorem cert9ebc86db9d725b1f : SigmaCompactSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.sigmaCompactSpace
-- butterfly-space: sigma-locally-finite-k-network = false
public theorem cert4bf491bfa8fea0e5 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Butterfly) :=
    TopologyByExample.SatW1.not_sigmaLocallyFiniteKNetwork_butterfly
-- butterfly-space: simply-connected = false
public theorem certf0317d611661bdbf : ¬(SimplyConnectedSpace TopologyByExample.Butterfly) :=
    TopologyByExample.HomotopyMore.butterfly
-- butterfly-space: submetrizable = true
public theorem cert53fd92587c2fe3f0 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.submetrizableSpace
-- butterfly-space: weakly-locally-compact = false
public theorem cert46777e9c9f1e6034 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) :=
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
public theorem cert94f2c3040e15bc7d : Nonempty TopologyByExample.Butterfly :=
    inferInstance
-- ch-compact-s-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) := inferInstance
-- ch-compact-s-space: cardinality-c = true
public theorem cert175ecef7406da2ed (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.CHCompactSSpace.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.chCompactSSpace_cardinalityContinuum required_pos_ch
-- ch-compact-s-space: compact = true
public theorem certab82094cb6c5a590 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.compactSpace
-- ch-compact-s-space: completely-normal = false
public theorem certc338b4a921b6c0ac (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_completelyNormalSpace
-- ch-compact-s-space: connected = false
public theorem cert3c5513fe67179dc6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_preconnectedSpace
-- ch-compact-s-space: first-countable = true
public theorem certa67ccc857f71756f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.firstCountableTopology
-- ch-compact-s-space: hereditarily-separable = true
public theorem certe153ce1d49fac5f8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.hereditarilySeparableSpace
-- ch-compact-s-space: scattered = false
public theorem cert7ef98ad04e0c7a46 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch)) :=
    TopologyByExample.CHCompactSSpace.not_scatteredSpace
-- ch-compact-s-space: t2 = true
public theorem cert391a5056095b55b3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.t2Space
-- ch-compact-s-space: zero-dimensional = true
public theorem certd24b7908a835215a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.zeroDimensionalSpace
-- Condition nonempty of ch-compact-s-space
public theorem cert69c867af2d6f2f24 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.nonempty
-- Condition nontrivial of ch-compact-s-space
public theorem certf85240edf76bc921 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHCompactSSpace.Space required_pos_ch) :=
    TopologyByExample.CHCompactSSpace.nontrivial
-- circle-cross-tailed-figure-eight-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PLoops := inferInstance
-- circle-cross-tailed-figure-eight-paired-cylinders: abelian-fundamental-group = false
public theorem certce5d5e00a818a539 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.abelian
-- circle-cross-tailed-figure-eight-paired-cylinders: aspherical = true
public theorem certfb8c2d96cf331844 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.asph
-- circle-cross-tailed-figure-eight-paired-cylinders: compact = true
public theorem cert273f941617a1f847 : CompactSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.compact
-- circle-cross-tailed-figure-eight-paired-cylinders: connected = true
public theorem cert13ee25689bcd70e2 : PreconnectedSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.connected
-- circle-cross-tailed-figure-eight-paired-cylinders: cw-complex = true
public theorem certec4dfe86173d193e : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.cw
-- circle-cross-tailed-figure-eight-paired-cylinders: euler-characteristic-zero = true
public theorem cert6253e55be23b82a1 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.euler
-- circle-cross-tailed-figure-eight-paired-cylinders: finitely-many-orbits = false
public theorem certce9fc123098d7bea : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.orbits
-- circle-cross-tailed-figure-eight-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert7e5ee6d9ab11b6f7 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.hfpp
-- circle-cross-tailed-figure-eight-paired-cylinders: torsion-free-fundamental-group = true
public theorem cert84f717af4debc7e4 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.torsion
-- circle-cross-tailed-figure-eight-paired-cylinders: torsion-free-homology = true
public theorem cert3fb605b0ca3f2b1a : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops :=
    TopologyByExample.Wild.PLoops.hom
-- circle-cross-tailed-figure-eight-paired-cylinders: trivial-first-homology = false
public theorem cert79e3395eabd9d802 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops) :=
    TopologyByExample.Wild.PLoops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-paired-cylinders
public theorem certf5a4aa84d0e1ab87 : Nonempty TopologyByExample.Wild.PLoops :=
    inferInstance
-- co-punctured-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) := inferInstance
-- co-punctured-fedorchuk: biconnected = false
public theorem cert7cb2bb5473668305 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_biconnectedSpace required_pos_diamond
-- co-punctured-fedorchuk: cardinality-at-most-2-to-c = true
public theorem certc5d443d74ef7d06c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.PuncturedFedorchuk.coCardinalityAtMostPowerContinuum required_pos_diamond
-- co-punctured-fedorchuk: cardinality-c = false
public theorem cert7945cbc101058db9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.coNot_cardinality_continuum required_pos_diamond
-- co-punctured-fedorchuk: cardinality-less-than-c = false
public theorem certd997f91700996bfc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.coNot_cardinality_less_than_continuum required_pos_diamond
-- co-punctured-fedorchuk: coherent = true
public theorem cert661e77b676604b47 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCoherentSpace required_pos_diamond
-- co-punctured-fedorchuk: compact = true
public theorem certfcbbaa361967c65c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCompactSpace required_pos_diamond
-- co-punctured-fedorchuk: countable-tightness = true
public theorem cert4a2cd33b0d33bbad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace required_pos_diamond
-- co-punctured-fedorchuk: has-countable-dispersion-set = false
public theorem cert8bb7e37e831e84bd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_hasCountableDispersionSet required_pos_diamond
-- co-punctured-fedorchuk: hyperconnected = true
public theorem certbb417a3aae707554 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreirreducibleSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coPreirreducibleSpace required_pos_diamond
-- co-punctured-fedorchuk: kc-space = false
public theorem certd81ad08e3978f98d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_kcSpace required_pos_diamond
-- co-punctured-fedorchuk: locally-compact = true
public theorem cert60cb5312619ac403 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace required_pos_diamond
-- co-punctured-fedorchuk: second-category = true
public theorem cert8867716727d38bbd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.coNot_isMeagre_univ required_pos_diamond
-- co-punctured-fedorchuk: separable = true
public theorem certc6d40a7a85785a70 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coSeparableSpace required_pos_diamond
-- co-punctured-fedorchuk: sequentially-discrete = true
public theorem cert8049c9c6e91148d5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace required_pos_diamond
-- co-weak-p-point-deletion
noncomputable example : TopologicalSpace TopologyByExample.CoWeakPPointDeletion := inferInstance
-- co-weak-p-point-deletion: biconnected = false
public theorem cert34d3f7d42817caa5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_biconnectedSpace
-- co-weak-p-point-deletion: cardinality-at-most-2-to-c = true
public theorem cert5efc392671a0ce58 : Cardinal.mk TopologyByExample.CoWeakPPointDeletion ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.cardinality_at_most_2_to_c
-- co-weak-p-point-deletion: cardinality-c = false
public theorem cert8f5d11c19271fe75 : ¬(Cardinal.mk TopologyByExample.CoWeakPPointDeletion = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_cardinality_c
-- co-weak-p-point-deletion: cardinality-less-than-c = false
public theorem cert005eccfc5abb35d0 : ¬(Cardinal.mk TopologyByExample.CoWeakPPointDeletion < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_cardinality_less_than_continuum
-- co-weak-p-point-deletion: coherent = true
public theorem certe58a84a7063776f2 : TopologyByExample.CoherentSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.coherentSpace
-- co-weak-p-point-deletion: compact = true
public theorem certe5c65032af53d1fd : CompactSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.compactSpace
-- co-weak-p-point-deletion: countable-tightness = false
public theorem certe3bcd710bb01fe8a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.CoWeakPPointDeletion.not_countablyTightSpace
-- co-weak-p-point-deletion: has-countable-dispersion-set = false
public theorem cert7109fdd52140ea5c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_hasCountableDispersionSet
-- co-weak-p-point-deletion: hyperconnected = true
public theorem cert996ff0fc3514b6b6 : PreirreducibleSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.hyperconnectedSpace
-- co-weak-p-point-deletion: kc-space = false
public theorem cert16eb18fc1d1af6e2 : ¬(TopologyByExample.KCSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.CoWeakPPointDeletion.not_kcSpace
-- co-weak-p-point-deletion: locally-compact = true
public theorem cert3c538d0ff50315c6 : LocallyCompactSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.locallyCompactSpace
-- co-weak-p-point-deletion: second-category = true
public theorem cert195bb4f8d9ab8dec : ¬ IsMeagre (Set.univ : Set TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.secondCategory
-- co-weak-p-point-deletion: separable = false
public theorem cert32c746d66091c5d3 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CoWeakPPointDeletion) :=
    TopologyByExample.MediumCluster8MainClosures.CoWeakPPointDeletion.not_separableSpace
-- co-weak-p-point-deletion: sequentially-discrete = true
public theorem cert229c62cc6fb77ca5 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoWeakPPointDeletion :=
    TopologyByExample.CoWeakPPointDeletion.sequentiallyDiscreteSpace
-- cofinite-point-cofinite-left-ray-rationals
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) := inferInstance
-- Condition nonempty of cofinite-point-cofinite-left-ray-rationals
public theorem certd92fd7c115e71bfd : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
    inferInstance
-- Condition nontrivial of cofinite-point-cofinite-left-ray-rationals
public theorem certa43d1ebdd573cac8 : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
    inferInstance
-- cone-kunen-line
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) := inferInstance
-- cone-kunen-line: arc-connected = true
public theorem cert90ddcaf4b25d473d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ArcConnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.arcConnectedSpace
-- cone-kunen-line: cardinality-at-most-c = true
public theorem certdd4a32e4e5a75241 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ConeKunenLine.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ConeKunenLine.cardinalityAtMostContinuum
-- cone-kunen-line: compact = true
public theorem cert6884b082423f9054 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.compactSpace
-- cone-kunen-line: completely-normal = true
public theorem certcaf78b9aed9bf984 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.completelyNormalSpace
-- cone-kunen-line: connected = true
public theorem cert777909909bb26795 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.preconnectedSpace
-- cone-kunen-line: first-countable = false
public theorem cert4a8a70901a94d893 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.ConeKunenLine.not_firstCountableTopology
-- cone-kunen-line: frechet-urysohn = true
public theorem certc3f64e8c3509cb07 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.frechetUrysohnSpace
-- cone-kunen-line: has-countable-dispersion-set = false
public theorem cert15b2638d590ded0b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.not_hasCountableDispersionSet
-- cone-kunen-line: hereditarily-paracompact = false
public theorem certef36b7e6247e7f84 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.ConeKunenLine.not_hereditarilyParacompactSpace
-- cone-kunen-line: hereditarily-separable = true
public theorem certf6d14fd3df3f6aaa (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.hereditarilySeparableSpace
-- cone-kunen-line: locally-connected = false
public theorem cert513335c1f2018c1d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.ConeKunenLine.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.ConeKunenLineClosures.not_locallyConnectedSpace
-- cone-kunen-line: t2 = true
public theorem certfbac4f008435126c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.t2Space
-- cone-kunen-line: weight-at-most-c = true
public theorem certcf2270e33ba5396a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.weightAtMostContinuum
-- Condition nonempty of cone-kunen-line
public theorem certb67492b2048e2c5e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.nonempty
-- Condition nontrivial of cone-kunen-line
public theorem cert48932639101f2401 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.ConeKunenLine.Space required_pos_ch) :=
    TopologyByExample.ConeKunenLine.nontrivial
-- figure-eight-cross-three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := inferInstance
-- figure-eight-cross-three-sphere-stick: abelian-fundamental-group = false
public theorem cert2c1ef1a7fe3ace88 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.nonabelian
-- figure-eight-cross-three-sphere-stick: aspherical = false
public theorem certc079724a2054df01 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.asph
-- figure-eight-cross-three-sphere-stick: compact = true
public theorem cert65893f040f15f9fe : CompactSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.compact
-- figure-eight-cross-three-sphere-stick: connected = true
public theorem cert740a07bcb650fb0f : PreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.connected
-- figure-eight-cross-three-sphere-stick: cw-complex = true
public theorem cert24e04c7b9e3717c7 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.cw
-- figure-eight-cross-three-sphere-stick: euler-characteristic-zero = true
public theorem cert7820f921861d877f : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.euler
-- figure-eight-cross-three-sphere-stick: finitely-many-orbits = true
public theorem cert2da5a8146f89654d : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.orbits
-- figure-eight-cross-three-sphere-stick: fixed-point-property = false
public theorem cert7d9fddb38721c34b : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.noFpp
-- figure-eight-cross-three-sphere-stick: homeomorphism-fixed-point-property = true
public theorem certd07e7e50ad3e053e : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.hfpp
-- figure-eight-cross-three-sphere-stick: homogeneous = false
public theorem certae4111da56265567 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.nonhomogeneous
-- figure-eight-cross-three-sphere-stick: torsion-free-fundamental-group = true
public theorem certb90e3dc4e096d4d9 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.torsion
-- figure-eight-cross-three-sphere-stick: torsion-free-homology = true
public theorem cert8848e39e208c3cd4 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.homology
-- figure-eight-cross-three-sphere-stick: trivial-first-homology = false
public theorem cert0cc0e21fa08a2cdf : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
    TopologyByExample.GraphManifoldSticks.ThreeSphere.first
-- Condition nonempty of figure-eight-cross-three-sphere-stick
public theorem certc844ee824b1e4d30 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
    inferInstance
-- finite-support-extension-cocountable-reals
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.CocountableReals := inferInstance
-- finite-support-extension-cocountable-reals: anticompact = true
public theorem cert5bbaa5067e85a3ae : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- finite-support-extension-cocountable-reals: countable-tightness = false
public theorem certd6bb882cec2c0ad6 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FiniteSupportExtension.CocountableReals) :=
    TopologyByExample.FiniteSupportExtension.CocountableReals.not_countablyTightSpace
-- finite-support-extension-cocountable-reals: p-space = true
public theorem cert97ba8213f157be5e : TopologyByExample.PSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    TopologyByExample.FiniteSupportExtension.CocountableReals.pSpace
-- finite-support-extension-cocountable-reals: ultraconnected = true
public theorem certf6a90a37cd9f4b95 : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- Condition nonempty of finite-support-extension-cocountable-reals
public theorem cert875b01a5f00b5d08 : Nonempty TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- Condition nontrivial of finite-support-extension-cocountable-reals
public theorem cert2c2ae603e58e3816 : Nontrivial TopologyByExample.FiniteSupportExtension.CocountableReals :=
    inferInstance
-- fort-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.FortTwoToC.Space := inferInstance
-- fort-two-to-c: almost-discrete = true
public theorem cert604e131733fbd055 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
-- fort-two-to-c: cardinality-at-most-2-to-c = true
public theorem cert4f75e36c1fc5edf6 : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.fortTwoToC_cardinalityAtMostTwoToC
-- fort-two-to-c: eberlein-compact = true
public theorem cert50eb1a05c316a68e : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.eberleinCompactSpace
-- fort-two-to-c: hereditarily-paracompact = true
public theorem certe0af9eb9fabd68fe : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
-- fort-two-to-c: scattered = true
public theorem cert7cf21ece8f1688c0 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.scatteredSpace
-- fort-two-to-c: weight-at-most-c = false
public theorem certd8528891ca5fa4ff : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) :=
    TopologyByExample.FortTwoToC.not_weightAtMostContinuum
-- fort-two-to-c: cardinality-2-to-c = true
public theorem cert70ae900735b0912d : Cardinal.mk TopologyByExample.FortTwoToC.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.fortPower_size
-- Condition nonempty of fort-two-to-c
public theorem certdcdb475eb65d2c32 : Nonempty TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.nonempty
-- Condition nontrivial of fort-two-to-c
public theorem cert14e546a1f6569ead : Nontrivial TopologyByExample.FortTwoToC.Space :=
    TopologyByExample.FortTwoToC.nontrivial
-- free-ultrafilter-topology
noncomputable example : TopologicalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
-- free-ultrafilter-topology: anticompact = true
public theorem cert9f9b3fc2fc219ea1 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
-- free-ultrafilter-topology: biconnected = true
public theorem cert0b6d25b99976d812 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.biconnectedSpace
-- free-ultrafilter-topology: closed-retracts = false
public theorem cert042a1ebf8e4e2086 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_closedRetracts
-- free-ultrafilter-topology: countable-endomorphisms = false
public theorem certeafeb5497a7384f4 : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
-- free-ultrafilter-topology: countable-pi-weight = false
public theorem cert52cb73d46eadf785 : ¬(TopologyByExample.CountablePiWeight (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.SatX3.not_countablePiWeight_hyperfilter
-- free-ultrafilter-topology: countable = true
public theorem certb9e373395f5e2512 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    inferInstance
-- free-ultrafilter-topology: door = true
public theorem certff68dceb8b559ba0 : TopologyByExample.DoorSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.doorSpace
-- free-ultrafilter-topology: fixed-point-property = true
public theorem certeadc70945ca82d80 : TopologyByExample.FixedPointProperty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.fixedPointProperty
-- free-ultrafilter-topology: has-dispersion-point = false
public theorem certc4858631e8d2f393 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite
-- free-ultrafilter-topology: homogeneous = true
public theorem cert18d27b8d4e8f2f48 : TopologyByExample.HomogeneousSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.homogeneous_hyperfilter
-- free-ultrafilter-topology: hyperconnected = true
public theorem certe1d7677f561e10d4 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
-- free-ultrafilter-topology: sober = false
public theorem cert78f6bc1210adc31f : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
-- free-ultrafilter-topology: t1 = true
public theorem cert11884c1597807c65 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
-- free-ultrafilter-topology: weakly-locally-compact = false
public theorem certde7ee17d306bd69f : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
-- free-ultrafilter-topology: countable-pi-character = false
public theorem certd3d5b7036f4f03c5 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.free_piCharacter))
-- Condition nonempty of free-ultrafilter-topology
public theorem cert4654f9ceeab4c715 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
-- hausdorff-branch-space
noncomputable example : TopologicalSpace TopologyByExample.HausdorffBranchSpace := inferInstance
-- hausdorff-branch-space: hereditarily-lindelof = false
public theorem certdb8550f7b77f0855 : ¬(HereditarilyLindelofSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_hereditarilyLindelofSpace
-- hausdorff-branch-space: hereditarily-separable = true
public theorem certb54ab7c2ff3d2e4c : TopologyByExample.HereditarilySeparableSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: lindelof = false
public theorem cert96c4172582dd8516 : ¬(LindelofSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_lindelofSpace
-- hausdorff-branch-space: metacompact = false
public theorem certbd38752436630f1d : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HausdorffBranchSpace) :=
    TopologyByExample.HausdorffBranchSpace.not_metacompactSpace
-- hausdorff-branch-space: semiregular = true
public theorem cert2d160653e5f913b8 : TopologyByExample.SemiregularSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: separable = true
public theorem certb705b92711ca5d4e : TopologicalSpace.SeparableSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- hausdorff-branch-space: totally-separated = true
public theorem certf4b2c051c8b2a758 : TotallySeparatedSpace TopologyByExample.HausdorffBranchSpace :=
    inferInstance
-- indiscrete-pair-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-pair-open-extension: biconnected = true
public theorem certb899c20a80b7de94 : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.openExtensionPair_biconnected
-- indiscrete-pair-open-extension: countable = true
public theorem cert543e2fd0c20437e4 : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.openExtensionPair_countable
-- indiscrete-pair-open-extension: has-isolated-point = false
public theorem certf704ce73642b39c7 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
    TopologyByExample.IsolatedMore.extension
-- Condition nonempty of indiscrete-pair-open-extension
public theorem certc2605d27825e5a95 : Nonempty (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    inferInstance
-- interlaced-intervals-plus-baire-and-point
noncomputable example : TopologicalSpace ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) := inferInstance
-- interlaced-intervals-plus-baire-and-point: linearly-orderable = false
public theorem cert63b457b981f9c55a : ¬(∃ o : LinearOrder ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit), @OrderTopology ((TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder) :=
    TopologyByExample.PolishInterlace.not_orderable_point
-- irregular-lattice
noncomputable example : TopologicalSpace TopologyByExample.IrregularLattice := inferInstance
-- irregular-lattice: locally-metrizable = true
public theorem cert2f3834056934a5b4 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrregularLattice :=
    TopologyByExample.LocalOrder.irregular
-- irregular-lattice: pseudocompact = false
public theorem cert3b778c9b4ca52dd2 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_pseudocompactSpace
-- irregular-lattice: scattered = true
public theorem cert34b7b6b51062e480 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice :=
    TopologyByExample.IrregularLattice.instScatteredSpace
-- irregular-lattice: second-countable = true
public theorem cert6ba06a98b0a46fac : SecondCountableTopology TopologyByExample.IrregularLattice :=
    inferInstance
-- irregular-lattice: semiregular = false
public theorem certf38bb07e44e9eed5 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_semiregularSpace
-- irregular-lattice: totally-separated = true
public theorem certc73d276822583c7d : TotallySeparatedSpace TopologyByExample.IrregularLattice :=
    inferInstance
-- Condition nonempty of irregular-lattice
public theorem cert1194e0d3cdb60e4d : Nonempty TopologyByExample.IrregularLattice :=
    ⟨TopologyByExample.IrregularLattice.corner⟩
-- katetov-subspace
noncomputable example : TopologicalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := inferInstance
-- katetov-subspace: anticompact = true
public theorem cert5a88185cac375c90 : TopologyByExample.AnticompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.katetovSubspace_anticompactSpace
-- katetov-subspace: cardinality-c = true
public theorem certbb525076f1c08622 : Cardinal.mk (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) = Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.katetov (Filter.hyperfilter ℕ) Filter.hyperfilter_le_cofinite
-- katetov-subspace: closed-discrete-continuum = true
public theorem cert8b54e62678f36fd4 : ∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KatetovSubspace.exists_closed_discrete_continuum_le_hyperfilter
-- katetov-subspace: countable-pi-weight = true
public theorem cert9963e3725a344c2c : TopologyByExample.CountablePiWeight (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.CountablePiWeight.katetov
-- katetov-subspace: countable-tightness = true
public theorem cert17e8ee510a59cd44 : TopologyByExample.CountablyTightSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.katetovSubspace_countablyTightSpace
-- katetov-subspace: countably-metacompact = true
public theorem cert5979e27949bfd32f : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.countablyMetacompactSpace_hyperfilter
-- katetov-subspace: extremally-disconnected = true
public theorem cert3aeffeebcf366403 : ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.extremallyDisconnected_hyperfilter
-- katetov-subspace: pseudocompact = false
public theorem certe9af1551f4be119d : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_pseudocompactSpace_hyperfilter
-- katetov-subspace: scattered = true
public theorem certcae0173b301ac6e0 : TopologyByExample.ScatteredSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.scatteredSpace_hyperfilter
-- katetov-subspace: separable = true
public theorem certcc75a639a2278f3a : TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.separableSpace_hyperfilter
-- katetov-subspace: submetrizable = true
public theorem certdc90a63220b4527c : TopologyByExample.SubmetrizableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.submetrizable
-- katetov-subspace: totally-separated = true
public theorem cert122d70e3deaf6664 : TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.totallySeparatedSpace_hyperfilter
-- katetov-subspace: weakly-locally-compact = false
public theorem cert7179eef4cf44d2b3 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_weaklyLocallyCompactSpace_hyperfilter
-- katetov-subspace: zero-dimensional = true
public theorem cert8098c09185f2c6d8 : ZeroDimensionalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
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
public theorem cert8978a7f93afba1a3 : Nonempty (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    inferInstance
-- khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyOmegaOne := inferInstance
-- khalimsky-omega-one: alexandrov = false
public theorem certfdd79bee1b52f5e2 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
-- khalimsky-omega-one: biconnected = false
public theorem cert59f4134e0de8de2b : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
-- khalimsky-omega-one: cardinality-at-most-2-to-c = true
public theorem cert3747561d8df94d01 : Cardinal.mk TopologyByExample.KhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_card_le_two_pow_continuum
-- khalimsky-omega-one: coherent = true
public theorem certc449566685cdeb38 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_coherentSpace
-- khalimsky-omega-one: compact-open-basis = true
public theorem cert1875f9a41ec215ba : PrespectralSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_prespectralSpace
-- khalimsky-omega-one: compact = true
public theorem cert4ae81d7c3f53d47a : CompactSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
-- khalimsky-omega-one: connected = true
public theorem cert90c0d55b6ec49ff4 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
-- khalimsky-omega-one: countable-chain-condition = false
public theorem cert8f2d679a9d542459 : ¬(∀ S : Set (Set TopologyByExample.KhalimskyOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_ccc
-- khalimsky-omega-one: countable-tightness = false
public theorem cert4dc0e5344af84ec3 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_countablyTightSpace
-- khalimsky-omega-one: countable = false
public theorem cert8122b8c7ff397362 : ¬(Countable TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_countable
-- khalimsky-omega-one: countably-compact = true
public theorem certa22ea8a5b2b82f6b : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
-- khalimsky-omega-one: has-closed-point = true
public theorem cert967974cccc98128a : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.hasClosedPoint
-- khalimsky-omega-one: has-countable-dispersion-set = false
public theorem cert5dba62b3d9e4b333 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_hasCountableDispersionSet
-- khalimsky-omega-one: locally-connected = true
public theorem cert7a7deae577b034b8 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
-- khalimsky-omega-one: noetherian = false
public theorem certbc2761c49d0f7c67 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_noetherianSpace
-- khalimsky-omega-one: normal = false
public theorem cert81e30d04d540df66 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_normalSpace
-- khalimsky-omega-one: path-connected = false
public theorem cert871008bbed2e7567 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
-- khalimsky-omega-one: scattered = true
public theorem certb70f0f4130215ff0 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.KhalimskyOmegaOne.scatteredSpace
-- khalimsky-omega-one: scott = false
public theorem certaa1f56d354a2371e : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_scottTopologySpace
-- khalimsky-omega-one: semiregular = false
public theorem certdf65a632f6a431f8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster10.khalimskyOmegaOne_not_semiregularSpace
-- khalimsky-omega-one: sober = true
public theorem cert98dcd0c897cf64f3 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_soberSpace
-- khalimsky-omega-one: t-d = true
public theorem certd47c07cb48efcfb5 : TopologyByExample.TDSpace TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_tdSpace
-- khalimsky-omega-one: totally-path-disconnected = false
public theorem certf91174d3e638f70c : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
    TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
-- khalimsky-omega-one: cardinality-aleph-one = true
public theorem certdb17b79b717e3c5f : Cardinal.mk TopologyByExample.KhalimskyOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_khalimsky
-- khalimsky-omega-one: weight-at-most-c = true
public theorem cert475403e6191d8434 : TopologyByExample.WeightAtMostContinuum TopologyByExample.KhalimskyOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_khalimsky.trans Cardinal.aleph_one_le_continuum)
-- khalimsky-omega-one: countable-pi-character = false
public theorem certba49b9af5d4dafdc : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.KhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_khalimsky))
-- Condition nonempty of khalimsky-omega-one
public theorem certfcfdb09cfc1475b7 : Nonempty TopologyByExample.KhalimskyOmegaOne :=
    inferInstance
-- Condition nontrivial of khalimsky-omega-one
public theorem certbe0edd1e9985bb2c : Nontrivial TopologyByExample.KhalimskyOmegaOne :=
    inferInstance
-- knaster-nyikos-bouquet
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) := inferInstance
-- knaster-nyikos-bouquet: baire = true
public theorem cert404749ff5d0f285f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : BaireSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-nyikos-bouquet: cardinality-c = true
public theorem cert4e38a507c4cbf279 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.nyikos_card required_pos_diamond
-- knaster-nyikos-bouquet: closed-discrete-continuum = true
public theorem cert312da84819343917 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∃ s : Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete (TopologyByExample.NyikosDowker.cardinal_space_continuum required_pos_diamond).ge
-- knaster-nyikos-bouquet: completely-normal = true
public theorem cert6c9cb647664d987e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- knaster-nyikos-bouquet: countable-chain-condition = false
public theorem cert712af8ba094b0a68 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.nyikos_un required_pos_diamond; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-nyikos-bouquet: countable-dimensional = true
public theorem cert44e0edcb762d7f07 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountableDimensionalSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-nyikos-bouquet: countably-metacompact = false
public theorem certf5397707cf4060b5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)) :=
    by exact TopologyByExample.KnasterNyikosBouquet.not_countablyMetacompactSpace required_pos_diamond
-- knaster-nyikos-bouquet: first-countable = true
public theorem certfe0055c4c3e502cd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.first
-- knaster-nyikos-bouquet: has-dispersion-point = true
public theorem cert6a9626328f236c6f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasDispersionPoint (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    by exact TopologyByExample.KnasterNyikosBouquet.hasDispersionPoint required_pos_diamond
-- knaster-nyikos-bouquet: has-nontrivial-convergent-sequence = true
public theorem certbbddc084fa52cf1d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-nyikos-bouquet: second-category = true
public theorem certe025d8f4a7e78af7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.KnasterNyikosBouquet required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.knasterNyikosBouquet_not_isMeagre_univ required_pos_diamond
-- knaster-nyikos-bouquet: t2 = true
public theorem certdfbd92b5c8600ba9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- Condition nonempty of knaster-nyikos-bouquet
public theorem cert15f7e90d872f2348 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of knaster-nyikos-bouquet
public theorem certbb8801890275a47c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.KnasterNyikosBouquet required_pos_diamond) :=
    inferInstance
-- knaster-omega-one-plus-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet := inferInstance
-- knaster-omega-one-plus-one-bouquet: baire = true
public theorem cert53a8f80a75fa0a07 : BaireSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-plus-one-bouquet: cardinality-c = true
public theorem cert40978a36d3207cd8 : Cardinal.mk TopologyByExample.KnasterOmegaOnePlusOneBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.closed_card
-- knaster-omega-one-plus-one-bouquet: completely-normal = true
public theorem certc4efe05ebd6812b5 : CompletelyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.completelyNormalSpace
-- knaster-omega-one-plus-one-bouquet: countable-chain-condition = false
public theorem certf05593dbd7c62622 : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOnePlusOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-plus-one-bouquet: countable-dimensional = true
public theorem cert79c6fc20e07dd14c : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-plus-one-bouquet: countable-extent = false
public theorem cert74b796e80580b37b : ¬(∀ s : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-plus-one-bouquet: countable-tightness = false
public theorem certead4492b98f25e94 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.BouquetClassical.closed_not_tight
-- knaster-omega-one-plus-one-bouquet: has-dispersion-point = true
public theorem certc2838a12f69cd058 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.hasDispersionPoint
-- knaster-omega-one-plus-one-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert88914e0b352fc10e : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-plus-one-bouquet: lindelof = false
public theorem cert788f2aa75b6a2dd5 : ¬(LindelofSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_lindelofSpace
-- knaster-omega-one-plus-one-bouquet: paracompact = true
public theorem cert853c907e9b7138eb : ParacompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.paracompactSpace
-- knaster-omega-one-plus-one-bouquet: perfectly-normal = false
public theorem certada1aba7a130c205 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.not_perfectlyNormalSpace
-- knaster-omega-one-plus-one-bouquet: radial = false
public theorem cert726361f5e44c08cc : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.BouquetClassical.closed_not_radial
-- knaster-omega-one-plus-one-bouquet: second-category = true
public theorem cert6d73ce9b770a7ccc : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_isMeagre_univ
-- knaster-omega-one-plus-one-bouquet: sequentially-discrete = false
public theorem cert6cf430eb3865a392 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
    TopologyByExample.MainClosures.knasterOmegaOnePlusOneBouquet_not_sequentiallyDiscreteSpace
-- knaster-omega-one-plus-one-bouquet: t2 = true
public theorem cert79c738bd3e00ccf6 : T2Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.t2Space
-- Condition nonempty of knaster-omega-one-plus-one-bouquet
public theorem cert80558664e453a6f8 : Nonempty TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.nonempty
-- Condition nontrivial of knaster-omega-one-plus-one-bouquet
public theorem cert432c01b7e9fa45d0 : Nontrivial TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
    TopologyByExample.KnasterOmegaOnePlusOneBouquet.nontrivial
-- large-rigid-tree-continuum
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) := inferInstance
-- large-rigid-tree-continuum: anticompact = true
public theorem cert68ce5ea4ee48a26e : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: cardinality-c = true
public theorem cert66ba161ac08a1780 : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ)) = Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.real_cardinality
-- large-rigid-tree-continuum: countable-chain-condition = false
public theorem cert5e2ba337e86588bd : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc (ℝ)
-- large-rigid-tree-continuum: countable-tightness = false
public theorem cert76211f2f73c09891 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight (ℝ)
-- large-rigid-tree-continuum: extremally-disconnected = true
public theorem certa961652ad8e467e3 : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: hereditarily-paracompact = true
public theorem cert3f5c6154c87947be : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: lindelof = false
public theorem cert89715adacd7090b5 : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_lindelof (ℝ)
-- large-rigid-tree-continuum: perfectly-normal = true
public theorem cert08e40c7400c73049 : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: radial = false
public theorem cert29a3884fd79f44c0 : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ))) :=
    TopologyByExample.LargeRigidTree.not_radial (ℝ)
-- large-rigid-tree-continuum: rigid = true
public theorem cert78eb892c10b729a1 : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: second-category = false
public theorem cert5e22a1f273a81dbc : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ)))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre ℝ)
-- large-rigid-tree-continuum: submetrizable = true
public theorem cert65335b0a73c0d061 : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- large-rigid-tree-continuum: zero-dimensional = true
public theorem cert7d1179c403b18557 : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-continuum
public theorem cert79adffe8e41ae62f : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ)) :=
    inferInstance
-- long-line
noncomputable example : TopologicalSpace TopologyByExample.LongLine := inferInstance
-- long-line: cardinality-c = true
public theorem cert39e3ebcce463079d : Cardinal.mk TopologyByExample.LongLine = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longLine
-- long-line: compact = false
public theorem certbe769baf767c7bbc : ¬(CompactSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_compactSpace
-- long-line: contractible = false
public theorem certbf3043965f27106c : ¬(ContractibleSpace TopologyByExample.LongLine) :=
    TopologyByExample.HomotopyMore.longLine
-- long-line: countable-chain-condition = false
public theorem certdfac2d98ae19f20b : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongLine.not_countableChainCondition
-- long-line: cozero-complemented = true
public theorem certc2907e605746f70a : TopologyByExample.CozeroComplementedSpace TopologyByExample.LongLine :=
    TopologyByExample.CozeroMore.longLine
-- long-line: embeds-in-w-group = true
public theorem certd625d27017d53ecd : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine :=
    TopologyByExample.PointGames.longLine.2
-- long-line: first-countable = true
public theorem certc3f97a859c14d1f7 : FirstCountableTopology TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instFirstCountableTopology
-- long-line: has-countable-dispersion-set = false
public theorem cert8ec4837e34a68019 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLine) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longLine_not_hasCountableDispersionSet
-- long-line: linearly-orderable = true
public theorem certf2153953586c4c72 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder :=
    TopologyByExample.LongLine.exists_linearOrder_orderTopology
-- long-line: locally-arc-connected = true
public theorem cert110873761aa0f62b : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.locallyArcConnectedSpace
-- long-line: locally-one-euclidean = true
public theorem cert32f13251c61c94f4 : TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ :=
    TopologyByExample.LocalModels.long_line
-- long-line: omega-bounded = true
public theorem cert2cf06fad11b069d9 : ∀ s : Set TopologyByExample.LongLine, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLine.omegaBounded
-- long-line: path-connected = true
public theorem cert49ee54f1e1e900c5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instPathPreconnectedSpace
-- long-line: perfectly-normal = false
public theorem certba9399921452a6fa : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_perfectlyNormalSpace
-- long-line: proximal = true
public theorem cert612bf9969bea9cd3 : TopologyByExample.ProximalSpace TopologyByExample.LongLine :=
    TopologyByExample.PointGames.longLine.1
-- long-line: sequentially-compact = true
public theorem cert9e9d1dc3572d560e : SeqCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instSeqCompactSpace
-- long-line: weakly-lindelof = false
public theorem cert7a75d6497efcd21d : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
-- long-line: weakly-locally-compact = true
public theorem cert375c653fdec63de1 : WeaklyLocallyCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
-- long-line: weight-at-most-c = true
public theorem cert5d627ad65e3cdfec : TopologyByExample.WeightAtMostContinuum TopologyByExample.LongLine :=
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
public theorem cert4018ad1d57379c81 : Nonempty TopologyByExample.LongLine :=
    inferInstance
-- Condition nontrivial of long-line
public theorem cert4708947bbe7e49d6 : Nontrivial TopologyByExample.LongLine :=
    inferInstance
-- miller-two-limit-mad-psi
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) := inferInstance
-- miller-two-limit-mad-psi: biconnected = true
public theorem cert134a587eb4a38790 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.biconnectedSpace required_pos_ch
-- miller-two-limit-mad-psi: cardinality-c = true
public theorem certbae5c74f36a08030 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.cardinality_c required_pos_ch
-- miller-two-limit-mad-psi: coherent = false
public theorem certe47198296d454c75 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_coherentSpace required_pos_ch
-- miller-two-limit-mad-psi: countably-metacompact = true
public theorem cert009c49daaecdb40d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.countablyMetacompactSpace required_pos_ch
-- miller-two-limit-mad-psi: countably-paracompact = false
public theorem certc6417be3119adaef (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_countablyParacompactSpace required_pos_ch
-- miller-two-limit-mad-psi: first-countable = true
public theorem certba99c2f32f432069 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.firstCountableTopology required_pos_ch
-- miller-two-limit-mad-psi: has-dispersion-point = false
public theorem cert595aed2036031fd9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_hasDispersionPoint required_pos_ch
-- miller-two-limit-mad-psi: lindelof = false
public theorem cert5a0010492b46c55d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_lindelofSpace required_pos_ch
-- miller-two-limit-mad-psi: paracompact = false
public theorem cert6302187d3b9aedc1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_paracompactSpace required_pos_ch
-- miller-two-limit-mad-psi: pseudocompact = false
public theorem certd4ce1e8bf9de64b1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_pseudocompactSpace required_pos_ch
-- miller-two-limit-mad-psi: separable = true
public theorem cert6ee27bc0539d11a6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.separableSpace required_pos_ch
-- miller-two-limit-mad-psi: strongly-connected = false
public theorem certc85f63c49a07b8c1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_stronglyConnectedSpace required_pos_ch
-- miller-two-limit-mad-psi: t2 = false
public theorem certa4b2023726e0eb5e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.MillerTwoLimitMadPsi.not_t2Space required_pos_ch
-- miller-two-limit-mad-psi: weakly-locally-compact = false
public theorem certe0c8581859734fc3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch)) :=
    TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_weaklyLocallyCompactSpace required_pos_ch
-- Condition nonempty of miller-two-limit-mad-psi
public theorem certa9bca41802878607 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.nonempty required_pos_ch
-- Condition nontrivial of miller-two-limit-mad-psi
public theorem cert895078871e06c16b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerTwoLimitMadPsi required_pos_ch) :=
    TopologyByExample.MillerTwoLimitMadPsi.nontrivial required_pos_ch
-- misra-sparse-limit
noncomputable example : TopologicalSpace TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
-- misra-sparse-limit: cardinality-at-most-2-to-c = true
public theorem cert3288933c18e092ac : Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- misra-sparse-limit: cardinality-at-most-c = true
public theorem cert2122fc59ff7f5559 : Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 1 of misra-sparse-limit/cardinality-c: ch → cardinality-c = true
public theorem cert1671012e41830081 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 2 of misra-sparse-limit/cardinality-c: ~ch → cardinality-c = false
public theorem cert0c5c79f8e98f5460 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 1 of misra-sparse-limit/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert65f64f8ac1e0f99a : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- Case 2 of misra-sparse-limit/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert4d9b54622479ab66 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraSparse.EnumeratedLimit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
-- misra-sparse-limit: countable-chain-condition = false
public theorem certb2e838b5dd786d7e : ¬(∀ S : Set (Set TopologyByExample.MisraSparse.EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_countableChainCondition
-- misra-sparse-limit: countably-paracompact = false
public theorem certf0fc4abb5bd71e9d : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_countablyParacompactSpace
-- misra-sparse-limit: locally-connected = false
public theorem cert186b5f50de569d02 : ¬(LocallyConnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_locallyConnectedSpace
-- misra-sparse-limit: metacompact = true
public theorem cert348c87e47c607abe : TopologyByExample.MetacompactSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: p-space = true
public theorem certef6eaf38500610da : TopologyByExample.PSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: pseudocompact = false
public theorem cert1a98c95aa5551313 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraSparse.EnumeratedLimit) :=
    TopologyByExample.MisraSparse.EnumeratedLimit.not_pseudocompactSpace
-- misra-sparse-limit: second-category = false
public theorem certb1a016fabd4617ae : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraSparse.EnumeratedLimit)) :=
    not_not_intro TopologyByExample.MisraSparse.EnumeratedLimit.isMeagre_univ
-- misra-sparse-limit: semiregular = true
public theorem cert3b96e8d1437316ff : TopologyByExample.SemiregularSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: t2 = true
public theorem cert7761205543d5bec4 : T2Space TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: totally-disconnected = true
public theorem cert763f1acac19da0c1 : TotallyDisconnectedSpace TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- misra-sparse-limit: urysohn = false
public theorem certd33939a0a12beb63 : ¬(T25Space TopologyByExample.MisraSparse.EnumeratedLimit) :=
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
public theorem certe8695f59f3e5c1fa : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit :=
    inferInstance
-- mysior-space
noncomputable example : TopologicalSpace TopologyByExample.Mysior := inferInstance
-- mysior-space: cardinality-c = true
public theorem cert4625892b2a6d45e3 : Cardinal.mk TopologyByExample.Mysior = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.mysior
-- mysior-space: completely-regular = false
public theorem cert89d26526c5634f3c : ¬(CompletelyRegularSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_completelyRegularSpace
-- mysior-space: countable-chain-condition = false
public theorem cert4a13ebab1d3009f6 : ¬(∀ S : Set (Set TopologyByExample.Mysior), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Mysior.not_countableChainCondition
-- mysior-space: countable-extent = false
public theorem certad286b609ce6ea59 : ¬(∀ s : Set TopologyByExample.Mysior, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Mysior.not_countableExtent
-- mysior-space: countably-paracompact = false
public theorem certc394423212a74159 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_countablyParacompactSpace
-- mysior-space: finite-cantor-bendixson-rank = true
public theorem certf65a2c99b4fffe36 : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.Mysior :=
    TopologyByExample.OpenProblemSpaceProperties.mysior_finiteCantorBendixsonRank
-- mysior-space: first-countable = false
public theorem cert55b9b91ad590d458 : ¬(FirstCountableTopology TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_firstCountableTopology
-- mysior-space: frechet-urysohn = true
public theorem cert7a1491f44365f639 : FrechetUrysohnSpace TopologyByExample.Mysior :=
    TopologyByExample.TailCleanupMainClosures.mysior_frechetUrysohnSpace
-- mysior-space: metacompact = true
public theorem certfe3439a05a0f98ea : TopologyByExample.MetacompactSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.metacompactSpace
-- mysior-space: pseudocompact = false
public theorem cert2df6ae25e9f22e42 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_pseudocompactSpace
-- mysior-space: regular = true
public theorem certc76d7f58072de9f8 : RegularSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instRegularSpace
-- mysior-space: scattered = true
public theorem certcb23d34b5294737e : TopologyByExample.ScatteredSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instScatteredSpace
-- mysior-space: separable = false
public theorem certf0b23e2f76b88b25 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_separableSpace
-- mysior-space: t1 = true
public theorem cert16ac98da349d530c : T1Space TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instT1Space
-- mysior-space: totally-separated = true
public theorem cert01f7dc2cc89b9e26 : TotallySeparatedSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instTotallySeparatedSpace
-- mysior-space: weakly-locally-compact = false
public theorem cert256e995e2086d300 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) :=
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
public theorem certcffb8ba224e895bc : Nonempty TopologyByExample.Mysior :=
    ⟨TopologyByExample.Mysior.infty⟩
-- omega-one-tail-khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := inferInstance
-- omega-one-tail-khalimsky-omega-one: biconnected = false
public theorem certd1b86073b478caa3 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
-- omega-one-tail-khalimsky-omega-one: cardinality-at-most-2-to-c = true
public theorem cert53775baa32fdc6be : Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.card_at_most_2_to_c
-- Case 1 of omega-one-tail-khalimsky-omega-one/cardinality-c: ch → cardinality-c = true
public theorem certca1822ad26ebc805 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-khalimsky-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert48f994a62cc3cd2f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 1 of omega-one-tail-khalimsky-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert17f2b8506bbf6a87 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-khalimsky-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certb1df4b24e8c4b752 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.cardinal_aleph_one
-- omega-one-tail-khalimsky-omega-one: coherent = true
public theorem certb46eb39374cae031 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.coherent
-- omega-one-tail-khalimsky-omega-one: compact = false
public theorem certec5e8e4eb7707b3c : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
-- omega-one-tail-khalimsky-omega-one: completely-normal = false
public theorem cert6165cfeaee937bb9 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
-- omega-one-tail-khalimsky-omega-one: contractible = true
public theorem cert29c2d6ec65fb6c32 : ContractibleSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-khalimsky-omega-one: countable-chain-condition = false
public theorem cert030ac7410a798df2 : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailKhalimskyOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.not_ccc
-- omega-one-tail-khalimsky-omega-one: countable-tightness = false
public theorem certfeaf523791c8757d : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.not_countablyTight
-- omega-one-tail-khalimsky-omega-one: countably-compact = true
public theorem cert42276284117a7492 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
-- omega-one-tail-khalimsky-omega-one: finitely-many-orbits = false
public theorem cert0146d4c1bd0a2e86 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-khalimsky-omega-one: h-space = true
public theorem cert49b39ca55cc19b6e : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-khalimsky-omega-one: has-countable-dispersion-set = false
public theorem cert502a0d307a6277bb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-khalimsky-omega-one: homeomorphism-fixed-point-property = true
public theorem cert9e2b06043332108d : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-khalimsky-omega-one: locally-compact = true
public theorem certbc0a1034b072c186 : LocallyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKhalimskyOmegaOne.locallyCompact
-- omega-one-tail-khalimsky-omega-one: locally-connected = true
public theorem cert0fc132757f748408 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
-- omega-one-tail-khalimsky-omega-one: locally-path-connected = false
public theorem cert1b8fc6a9eae2ca60 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
-- omega-one-tail-khalimsky-omega-one: locally-relatively-compact = false
public theorem cert3c3d554899301974 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-khalimsky-omega-one: omega-bounded = false
public theorem certb4a1bc21dfbb81e5 : ¬(∀ s : Set TopologyByExample.OmegaOneTailKhalimskyOmegaOne, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-khalimsky-omega-one: scattered = true
public theorem cert43919409ac298c7a : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
-- omega-one-tail-khalimsky-omega-one: semiregular = false
public theorem certa87340a04b0db728 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-khalimsky-omega-one: sequentially-compact = true
public theorem certce5ed492d52c5083 : SeqCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-khalimsky-omega-one: t0 = true
public theorem cert7d782475668ed53e : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
-- omega-one-tail-khalimsky-omega-one: ultraconnected = true
public theorem cert99d45dae5cd863b4 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
-- omega-one-tail-khalimsky-omega-one: weakly-locally-compact = true
public theorem certe4807e65672de550 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-khalimsky-omega-one: cardinality-aleph-one = true
public theorem cert9e8839305d5f13ca : Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_khalimsky
-- omega-one-tail-khalimsky-omega-one: weight-at-most-c = true
public theorem certcf0725a331593556 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_khalimsky.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-khalimsky-omega-one: countable-pi-character = false
public theorem certe4a0dff8aef3796b : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_tail_khalimsky))
-- omega-one-tail-khalimsky-omega-one: lindelof = false
public theorem certf10586c578b07755 : ¬(LindelofSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-khalimsky-omega-one
public theorem certccacebd7642f8ed2 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
-- Condition nontrivial of omega-one-tail-khalimsky-omega-one
public theorem cert0468bccaf72a07b8 : Nontrivial TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
    TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nontrivial
-- opc-baire-space
noncomputable example : TopologicalSpace (OnePoint (ℕ → ℕ)) := inferInstance
-- Condition nonempty of opc-baire-space
public theorem certac48f55654bbacef : Nonempty (OnePoint (ℕ → ℕ)) :=
    inferInstance
-- open-nat-hewitt-star
noncomputable example : TopologicalSpace TopologyByExample.OpenNatHewittStar := inferInstance
-- open-nat-hewitt-star: arc-connected = true
public theorem cert87f86976fda9ee6c : TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.arcConnectedSpace
-- open-nat-hewitt-star: cardinality-c = true
public theorem cert14014669491db407 : Cardinal.mk TopologyByExample.OpenNatHewittStar = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.mk_eq_continuum
-- open-nat-hewitt-star: coherent = false
public theorem certc76c8b8eef32e38c : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_coherentSpace
-- open-nat-hewitt-star: completely-normal = false
public theorem certd06002bde62513ea : ¬(CompletelyNormalSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_completelyNormalSpace
-- open-nat-hewitt-star: contractible = true
public theorem certae34cb6b963c77fc : ContractibleSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-hewitt-star: countable-chain-condition = false
public theorem certe46c16ba9f984d80 : ¬(∀ S : Set (Set TopologyByExample.OpenNatHewittStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_ccc
-- open-nat-hewitt-star: countably-metacompact = false
public theorem certdbc10af001336a90 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_countablyMetacompactSpace
-- open-nat-hewitt-star: frechet-urysohn = false
public theorem cert397cb5f0620b1974 : ¬(FrechetUrysohnSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_frechetUrysohnSpace
-- open-nat-hewitt-star: h-space = true
public theorem certe763c9ce6c8c25b0 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-hewitt-star: has-countable-dispersion-set = false
public theorem cert46a964efb2f2dfa6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_hasCountableDispersionSet
-- open-nat-hewitt-star: locally-arc-connected = false
public theorem cert32c46345063aca3f : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.OpenNatHewittStar.not_locallyArcConnectedSpace
-- open-nat-hewitt-star: locally-compact = false
public theorem certda44ac6a473b8197 : ¬(LocallyCompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_locallyCompactSpace
-- open-nat-hewitt-star: locally-path-connected = true
public theorem certd2a7e28a9f12aa69 : LocallyPathConnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.locallyPathConnectedSpace
-- open-nat-hewitt-star: locally-relatively-compact = false
public theorem cert122ebb4b728682d8 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_locallyRelativelyCompactSpace
-- open-nat-hewitt-star: second-category = false
public theorem cert6ae4e51b84c58e72 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatHewittStar)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.isMeagre_univ
-- open-nat-hewitt-star: semiregular = false
public theorem cert1ccd3615ea88e1ef : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatHewittStar) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.not_semiregularSpace
-- open-nat-hewitt-star: sequential = true
public theorem cert196fb7cc7e5aaa17 : SequentialSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.sequentialSpace
-- open-nat-hewitt-star: sigma-compact = true
public theorem cert948eb6454a86be6a : SigmaCompactSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatHewittStarClosures.sigmaCompactSpace
-- open-nat-hewitt-star: t0 = true
public theorem cert996802b20ef4ae35 : T0Space TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.t0Space
-- open-nat-hewitt-star: ultraconnected = true
public theorem cert3115ff1eb60e66f4 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.ultraconnectedSpace
-- open-nat-hewitt-star: weakly-locally-compact = true
public theorem cert173d6712d0e290a4 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-hewitt-star
public theorem certfbba5a36349644dc : Nonempty TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.nonempty
-- Condition nontrivial of open-nat-hewitt-star
public theorem cert1b9dfc7d6ef7f3fd : Nontrivial TopologyByExample.OpenNatHewittStar :=
    TopologyByExample.OpenNatHewittStar.nontrivial
-- open-orbits-infinitely-many-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point := inferInstance
-- open-orbits-infinitely-many-non-compact-open-space: compact-open-homeo-group = false
public theorem cert4e8e1e707dcbe984 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.not_compactOpenHomeoGroup
-- open-orbits-infinitely-many-non-compact-open-space: finitely-many-orbits = false
public theorem cert85b5984fc5374b86 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.not_finitelyManyOrbitsSpace
-- open-orbits-infinitely-many-non-compact-open-space: open-orbits = true
public theorem certf2eab2f7a62f776b : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.openOrbitsSpace
-- open-orbits-infinitely-many-non-compact-open-space: t2 = true
public theorem cert4df50ff3ea212bdd : T2Space TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.t2Space
-- Condition nonempty of open-orbits-infinitely-many-non-compact-open-space
public theorem certb60f237f063cf61f : Nonempty TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of open-orbits-infinitely-many-non-compact-open-space
public theorem cert536a8b303182fab5 : Nontrivial TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point :=
    inferInstance
-- rational-sequence-topology
noncomputable example : TopologicalSpace TopologyByExample.RationalSequence := inferInstance
-- rational-sequence-topology: cardinality-c = true
public theorem cert13106427cc29f904 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.rationalSequence
-- rational-sequence-topology: closed-discrete-continuum = true
public theorem cert55246c6a27c1ad33 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
-- rational-sequence-topology: countably-metacompact = true
public theorem certc72dc99ae7bb40f0 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.countablyMetacompactSpace
-- rational-sequence-topology: developable = true
public theorem cert45dfa7626ab81cc4 : TopologyByExample.Develop.Developable TopologyByExample.RationalSequence :=
    TopologyByExample.Develop.rationalSequence
-- rational-sequence-topology: first-countable = true
public theorem cert5d985f0a7a5cdc0b : FirstCountableTopology TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instFirstCountableTopology
-- rational-sequence-topology: locally-countable = true
public theorem cert0c27987c7d83fbee : TopologyByExample.LocallyCountableSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.locallyCountable
-- rational-sequence-topology: pseudocompact = false
public theorem cert8876c24809f51f01 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.not_pseudocompactSpace
-- rational-sequence-topology: scattered = true
public theorem certd5fbd41f218d2362 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.scatteredSpace
-- rational-sequence-topology: separable-compression = true
public theorem cert999b7c809bbf188d : TopologyByExample.SeparableCompression TopologyByExample.RationalSequence :=
    TopologyByExample.SeparableCompression.rational
-- rational-sequence-topology: separable = true
public theorem cert9ffabb869ad22e7e : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instSeparableSpace
-- rational-sequence-topology: sigma-locally-finite-network = true
public theorem certdda963380807957d : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.sigmaLocallyFiniteNetwork
-- rational-sequence-topology: t2 = true
public theorem certe78762a270b0a068 : T2Space TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instT2Space
-- rational-sequence-topology: totally-separated = true
public theorem cert3fb3c59a3d7456fd : TotallySeparatedSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instTotallySeparatedSpace
-- rational-sequence-topology: weakly-locally-compact = true
public theorem certe89a88c5bc1548fb : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence :=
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
public theorem certae71c62a82bd516e : Nonempty TopologyByExample.RationalSequence :=
    inferInstance
-- rigid-compact-comb-attachment
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space := inferInstance
-- rigid-compact-comb-attachment: compact = true
public theorem cert49e5c75550894d17 : CompactSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.compactSpace
-- rigid-compact-comb-attachment: completely-metrizable = true
public theorem cert8e7cc6966bff72cc : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.isCompletelyMetrizableSpace
-- rigid-compact-comb-attachment: contractible = true
public theorem certaeefb7adda373da6 : ContractibleSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.contractibleSpace
-- rigid-compact-comb-attachment: fixed-point-property = true
public theorem certb42aaa5b0e003872 : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty
-- rigid-compact-comb-attachment: has-countable-dispersion-set = false
public theorem cert0af97a917cbd21be : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RigidCompactCombAttachment.Space) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.rigidCompactCombAttachment_not_hasCountableDispersionSet
-- rigid-compact-comb-attachment: locally-connected = false
public theorem certae3f6a8631f6d7ab : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space) :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.not_locallyConnectedSpace
-- rigid-compact-comb-attachment: rigid = true
public theorem cert15c3b089ed99753e : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.rigidSpace
-- rigid-compact-comb-attachment: separable = true
public theorem cert4e3e49d89fd21035 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    TopologyByExample.Spaces.RigidCompactCombAttachment.separableSpace
-- Condition nonempty of rigid-compact-comb-attachment
public theorem cert4e60bf2968f0de94 : Nonempty TopologyByExample.Spaces.RigidCompactCombAttachment.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.RigidCompactCombAttachment.not_locallyConnectedSpace)
-- rsw-section-sum
noncomputable example : TopologicalSpace TopologyByExample.FiniteRSW.SumSpace := inferInstance
-- rsw-section-sum: completely-metrizable = true
public theorem certca5b81f599508d42 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: countable-dimensional = true
public theorem cert1fcd14ff85ea6fcd : TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: finite-dimensional = false
public theorem certfa4e50343730b1e6 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteRSW.SumSpace) :=
    TopologyByExample.FiniteRSW.not_finiteDimensional
-- rsw-section-sum: separable = true
public theorem cert01c9602b4de591a3 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- rsw-section-sum: totally-separated = true
public theorem cert59c4585942524798 : TotallySeparatedSpace TopologyByExample.FiniteRSW.SumSpace :=
    TopologyByExample.FiniteRSW.sum_totallySeparated
-- Condition nonempty of rsw-section-sum
public theorem certd609b9162d49c12f : Nonempty TopologyByExample.FiniteRSW.SumSpace :=
    inferInstance
-- Condition nontrivial of rsw-section-sum
public theorem certb48d085ad9397bdc : Nontrivial TopologyByExample.FiniteRSW.SumSpace :=
    TopologyByExample.FiniteRSW.sum_nontrivial
-- rudin-cyclic-monotonically-normal-space
noncomputable example : TopologicalSpace TopologyByExample.RudinTree := inferInstance
-- rudin-cyclic-monotonically-normal-space: monotonically-normal = true
public theorem certe3b9b59890affe6d : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.RudinTree :=
    TopologyByExample.RudinTree.instMonotonicallyNormalSpace
-- rudin-cyclic-monotonically-normal-space: t1 = true
public theorem cert8b7ae2fb58df5f5f : T1Space TopologyByExample.RudinTree :=
    TopologyByExample.RudinTree.instT1Space
-- sphere
noncomputable example : TopologicalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := inferInstance
-- sphere: admits-topological-group-structure = false
public theorem cert7faecdd52b1e72ce : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
-- sphere: aspherical = false
public theorem cert59b195529bae1580 : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_aspherical
-- sphere: bihomogeneous = true
public theorem cert2dd2a4c2b0151748 : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_bihomogeneous
-- sphere: compact = true
public theorem cert6fd4a4027ef3d9e9 : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.compactSpace
-- sphere: contractible = false
public theorem cert3c369f9e665fd0a6 : ¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_contractible
-- sphere: countable-dense-homogeneous = true
public theorem cert4588b3784e84a166 : TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
-- sphere: cw-complex = true
public theorem certb596afb38cb0ea10 : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_cwComplexSpace
-- sphere: dim-at-most-one = false
public theorem certf7caacf535eacdb0 : ¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
-- sphere: embeddable-in-euclidean-space = true
public theorem certb02efc19ee4e05cf : TopologyByExample.EuclideanEmbeddable (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.EuclideanEmbeddable.euclidean_subspace
-- sphere: euler-characteristic-zero = false
public theorem cert0d2b29a868e8c612 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_eulerCharacteristicZero
-- sphere: finite-dimensional = true
public theorem certf1710bfdc8e0593f : TopologyByExample.FiniteDimensionalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.PolishSpaces.sphere_finiteDimensional
-- sphere: finite = false
public theorem cert0ed6f0dd9dc9a7de : ¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.Sphere.not_finite
-- sphere: finitely-generated-homology = true
public theorem cert9dc956f69e1c5499 : TopologyByExample.FinitelyGeneratedHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_finitelyGeneratedHomology
-- sphere: fixed-point-property = false
public theorem cert0056ad89071ea093 : ¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
-- sphere: h-space = false
public theorem cert0d78fc0e27cb1cb7 : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWComplexes.sphere_not_hSpace
-- sphere: homeomorphism-fixed-point-property = false
public theorem certc06afff7c83b12ca : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.HomeoGroups.sphere_not_hfpp
-- sphere: linearly-orderable = false
public theorem certd04bed80b2e5acb9 : ¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
-- sphere: locally-arc-connected = true
public theorem cert772350df8cfc2918 : TopologyByExample.LocallyArcConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.locallyArcConnectedSpace
-- sphere: locally-n-euclidean = true
public theorem cert5c5167356eafc611 : TopologyByExample.LocalModels.Fixed false (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.LocalModels.sphere
-- sphere: locally-orderable = false
public theorem cert7bf4891e360c37cb : ¬(TopologyByExample.LocallyOrderableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.LocalOrder.sphere
-- sphere: metrizable = true
public theorem certc7707e5668d0caaf : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.metrizableSpace
-- sphere: path-connected = true
public theorem certcd33d679756d148a : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.pathPreconnectedSpace
-- sphere: rationally-acyclic = false
public theorem cert95abc5b9c4e20b74 : ¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.CWManifolds.sphere_not_rationallyAcyclic
-- sphere: rigid = false
public theorem certbd5e80a96458c0fa : ¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.PolishSpaces.sphere_not_rigid
-- sphere: simply-connected = true
public theorem certe4dae13242981aa1 : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_simplyConnected
-- sphere: strongly-2-homogeneous = true
public theorem cert4a81d8612a61333b : TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
-- sphere: strongly-locally-homogeneous = true
public theorem certf43f6c4009fd6156 : TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.HomeoGroups.sphere_slh
-- sphere: torsion-free-homology = true
public theorem cert11784684adf76fe8 : TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.CWManifolds.sphere_torsionFreeHomology
-- sphere: torsion-homeomorphism-group = false
public theorem cert1db96a00303c9f95 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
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
public theorem certe0dd791a9311841d : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nonempty
-- Condition nontrivial of sphere
public theorem cert1a797412d8332b49 : Nontrivial (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nontrivial
-- stationary-graph-double-quotient
noncomputable example : TopologicalSpace TopologyByExample.StationaryGraph.SpaceNotTS := inferInstance
-- stationary-graph-double-quotient: cardinality-c = false
public theorem cert7fcf987d856d5283 : ¬(Cardinal.mk TopologyByExample.StationaryGraph.SpaceNotTS = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.StationaryGraphClosures.spaceNotTS_not_card_c
-- stationary-graph-double-quotient: countable-tightness = false
public theorem cert490e00fe1c19eb9a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_countablyTightSpace
-- stationary-graph-double-quotient: countably-metacompact = true
public theorem cert75656174c7b41796 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: normal = true
public theorem cert74ea1a108d8a6c9e : NormalSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: perfectly-normal = false
public theorem certa3c7254a74856de9 : ¬(PerfectlyNormalSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_perfectlyNormalSpace
-- stationary-graph-double-quotient: scattered = true
public theorem certfbe27ecb23c01133 : TopologyByExample.ScatteredSpace TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: t2 = true
public theorem certebb7bbfd7ee1c488 : T2Space TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- stationary-graph-double-quotient: totally-separated = false
public theorem cert59b65dafffc2049f : ¬(TotallySeparatedSpace TopologyByExample.StationaryGraph.SpaceNotTS) :=
    TopologyByExample.StationaryGraph.SpaceNotTS.not_totallySeparatedSpace
-- Condition nonempty of stationary-graph-double-quotient
public theorem certe38299ceb074fc1e : Nonempty TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- Condition nontrivial of stationary-graph-double-quotient
public theorem cert34338a2efb085e33 : Nontrivial TopologyByExample.StationaryGraph.SpaceNotTS :=
    inferInstance
-- swingle-power-global
noncomputable example : TopologicalSpace TopologyByExample.SwinglePowerGlobal := inferInstance
-- swingle-power-global: anticompact = true
public theorem cert9a28f966dbb358c4 : TopologyByExample.AnticompactSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.anticompactSpace
-- swingle-power-global: biconnected = true
public theorem cert32b84dcab04121ec : TopologyByExample.BiconnectedSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.biconnectedSpace
-- swingle-power-global: cardinality-at-most-2-to-c = true
public theorem certd589ef9ab2ff0eb3 : Cardinal.mk TopologyByExample.SwinglePowerGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.cardinalityAtMostTwoToContinuum
-- swingle-power-global: cardinality-c = false
public theorem cert4ba2399fb6fdbed1 : ¬(Cardinal.mk TopologyByExample.SwinglePowerGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_cardinalityContinuum
-- swingle-power-global: countable-chain-condition = true
public theorem cert0ee2a6d809e26614 : ∀ S : Set (Set TopologyByExample.SwinglePowerGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.countableChainCondition
-- swingle-power-global: countably-metacompact = true
public theorem certe4b2002006df0d28 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.countablyMetacompactSpace
-- swingle-power-global: countably-paracompact = false
public theorem cert43bf72e4655ddab6 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_countablyParacompactSpace
-- swingle-power-global: functionally-hausdorff = true
public theorem certf1ea43c73ed1d1d5 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.functionallyHausdorffSpace
-- swingle-power-global: has-dispersion-point = false
public theorem cert7fc600db8afc8387 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwinglePowerGlobal.not_hasDispersionPoint
-- swingle-power-global: metacompact = false
public theorem certbf12f25b18859d28 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_metacompactSpace
-- swingle-power-global: pseudocompact = false
public theorem cert4f3c618e90586c51 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_pseudocompactSpace
-- swingle-power-global: regular = false
public theorem cert9d0ff254833ebe4d : ¬(RegularSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwinglePowerGlobal.not_regularSpace
-- swingle-power-global: second-category = false
public theorem cert76b7931c9c3209a9 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwinglePowerGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_secondCategory
-- swingle-power-global: semiregular = false
public theorem cert6158b193023209cf : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwinglePowerGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.not_semiregularSpace
-- Condition nonempty of swingle-power-global
public theorem cert3fd9d0cf59e6d726 : Nonempty TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.nonempty
-- Condition nontrivial of swingle-power-global
public theorem cert95b08bd1a59f55ac : Nontrivial TopologyByExample.SwinglePowerGlobal :=
    TopologyByExample.SwinglePowerGlobal.nontrivial
-- three-open-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := inferInstance
-- three-open-rigid-dendrites: abelian-homeomorphism-group = false
public theorem cert62287980d5b1f453 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_abelian
-- three-open-rigid-dendrites: finite-homeomorphism-group = true
public theorem cert45eb7f1b449a6d2a : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_finiteHomeo
-- three-open-rigid-dendrites: homeomorphism-fixed-point-property = false
public theorem cert8bdf7c43cb13a1d8 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
-- twin-tailed-circle
noncomputable example : TopologicalSpace TopologyByExample.TwinTailedCircle := inferInstance
-- twin-tailed-circle: compact = true
public theorem cert5275a65e887ff3df : CompactSpace TopologyByExample.TwinTailedCircle :=
    inferInstance
-- twin-tailed-circle: cw-complex = true
public theorem cert23523964da572c98 : TopologyByExample.CWComplexSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.cwComplexSpace
-- twin-tailed-circle: dim-at-most-one = true
public theorem certba4b636ccae8d26c : TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.dimAtMostOneSpace
-- twin-tailed-circle: euler-characteristic-zero = true
public theorem cert0e39d18b18cb6030 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle :=
    TopologyByExample.TwinTailedCircle.eulerCharacteristicZeroSpace
-- twin-tailed-circle: homeomorphism-fixed-point-property = false
public theorem cert53669f5084eca069 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle) :=
    TopologyByExample.TwinTailedCircle.not_homeomorphismFixedPointProperty
-- twin-tailed-circle: homogeneous = false
public theorem certb9bdafdbe0d17b84 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle) :=
    TopologyByExample.TwinTailedCircle.not_homogeneousSpace
-- twin-tailed-circle: path-connected = true
public theorem cert980000d77be3b13e : TopologyByExample.PathPreconnectedSpace TopologyByExample.TwinTailedCircle :=
    inferInstance
-- Condition nonempty of twin-tailed-circle
public theorem cert8cc6a7eb4749c487 : Nonempty TopologyByExample.TwinTailedCircle :=
    inferInstance
-- two-closed-rays-interval-and-point
noncomputable example : TopologicalSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit) := inferInstance
-- two-closed-rays-interval-and-point: countable-dense-homogeneous = false
public theorem cert32a1638178d72624 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysIntervalAndPoint_not_countableDenseHomogeneous
-- two-closed-rays-interval-and-point: linearly-orderable = true
public theorem certc8be1636cb8aaf9c : ∃ o : LinearOrder (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit), @OrderTopology (TopologyByExample.ClosedRealRaySums.Space ⊕ Unit) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysIntervalAndPoint_linearlyOrderable
-- Result two-closed-rays-interval-and-point/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
-- two-limit-lattice
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitLattice := inferInstance
-- two-limit-lattice: closed-retracts = false
public theorem cert62787540e825142d : ¬(TopologyByExample.ClosedRetracts TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.TwoLimitLattice.not_closedRetracts
-- two-limit-lattice: compact = true
public theorem cert8e8dff61cdaebfd4 : CompactSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.compactSpace
-- two-limit-lattice: cozero-complemented = true
public theorem cert593abdc3da05940a : TopologyByExample.CozeroComplementedSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.CozeroMore.lattice
-- two-limit-lattice: locally-compact = false
public theorem cert1a002e47346e5558 : ¬(LocallyCompactSpace TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.LocalMore.lattice
-- two-limit-lattice: locally-metrizable = true
public theorem certbd4e79a56df699be : TopologyByExample.LocallyMetrizableSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.LocalMore.lattice_metric
-- two-limit-lattice: normal = false
public theorem certde85233f37141f6f : ¬(NormalSpace TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.TwoLimitLattice.not_normalSpace
-- two-limit-lattice: scattered = true
public theorem cert40881a069227f21c : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.scatteredSpace
-- two-limit-lattice: second-countable = true
public theorem certa43cd60fc3f881b9 : SecondCountableTopology TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.secondCountableTopology
-- two-limit-lattice: semiregular = true
public theorem certb9bf87c91d3fa14d : TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.semiregularSpace
-- two-limit-lattice: t1 = true
public theorem certa054d36d68082190 : T1Space TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.t1Space
-- Result two-limit-lattice/limit-neighbourhoods-meet: Neighbourhoods of the two limits meet
noncomputable example := @TopologyByExample.TwoLimitLattice.nonempty_inter
assert_standard_axioms TopologyByExample.TwoLimitLattice.nonempty_inter
-- Result two-limit-lattice/diagonal-converges-to-both-limits: The diagonal converges to both limits
noncomputable example := @TopologyByExample.TwoLimitLattice.tendsto_diag
assert_standard_axioms TopologyByExample.TwoLimitLattice.tendsto_diag
-- Condition nonempty of two-limit-lattice
public theorem cert6cfc4e9c90ff4341 : Nonempty TopologyByExample.TwoLimitLattice :=
    inferInstance
-- ultrafilter-cofinite
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCofinite := inferInstance
-- ultrafilter-cofinite: baire = true
public theorem cert0792c8c231b296c3 : BaireSpace TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: coherent = true
public theorem cert68b7906789aa2cdd : TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: countable = true
public theorem certa3f176fe9a9526b3 : Countable TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: extremally-disconnected = true
public theorem cert49a0c0af649809e8 : ExtremallyDisconnected TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_extremallyDisconnected
-- ultrafilter-cofinite: locally-connected = false
public theorem cert6aabb847215edf48 : ¬(LocallyConnectedSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_locallyConnectedSpace
-- ultrafilter-cofinite: paracompact = true
public theorem cert4ce90f728932d00a : ParacompactSpace TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.UltrafilterCofinite.paracompactSpace
-- ultrafilter-cofinite: pseudocompact = false
public theorem certf23daaf1295528e8 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_pseudocompactSpace
-- ultrafilter-cofinite: sequential = false
public theorem certe6d771c89651d4e9 : ¬(SequentialSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_sequentialSpace
-- ultrafilter-cofinite: t1 = true
public theorem cert53438c56ba463b63 : T1Space TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- ultrafilter-cofinite: totally-disconnected = false
public theorem cert593fb9f70d21aed0 : ¬(TotallyDisconnectedSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_totallyDisconnectedSpace
-- ultrafilter-cofinite: unique-sequential-limits = false
public theorem cert011ed782c261509a : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.MediumCluster10.ultrafilterCofinite_not_uniqueSequentialLimitsSpace
-- ultrafilter-cofinite: weakly-locally-compact = false
public theorem cert5790eedce5a7271b : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.UltrafilterCofinite.not_weaklyLocallyCompactSpace
-- ultrafilter-cofinite: well-filtered = false
public theorem cert86a2b62814a3daa1 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.UltrafilterCofinite.not_wellFilteredSpace
-- ultrafilter-cofinite: first-countable = false
public theorem cert4bb6a61119df0ebb : ¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraCofinite_character.ge))
-- ultrafilter-cofinite: countable-pi-weight = true
public theorem certf4bdcb7515f4dbb8 : TopologyByExample.CountablePiWeight TopologyByExample.UltrafilterCofinite :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraCofinite_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Condition nonempty of ultrafilter-cofinite
public theorem cert1287a821ea37480a : Nonempty TopologyByExample.UltrafilterCofinite :=
    inferInstance
-- Condition nontrivial of ultrafilter-cofinite
public theorem cert30960ea4748ba11e : Nontrivial TopologyByExample.UltrafilterCofinite :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces04
