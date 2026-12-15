/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.StandardCountBranch
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardSimpleProducts
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BellLadderBoundedSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.ClosureComplementChart
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompleteMetricBiconnected
public import TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
public import TopologyByExample.Spaces.CompleteMetricBiconnectedSeparable
public import TopologyByExample.Spaces.ConeDihedral.CompactOpen
public import TopologyByExample.Spaces.ConeDihedral.Group
public import TopologyByExample.Spaces.ConeDihedral.Properties
public import TopologyByExample.Spaces.ConeDihedral.Space
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CopiesCoherence
public import TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
public import TopologyByExample.Spaces.CorkscrewFunctions
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.DyadicSolenoidArcs
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.HewittBands
public import TopologyByExample.Spaces.HewittBiconnected
public import TopologyByExample.Spaces.HewittCompactSets
public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittOpenSets
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongOrderBounds
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SeqCompactCorkscrewHomeomorphisms
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TranslationHomeoFixed
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenSequences
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CantorDoubleLimits
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenHomeoGroup
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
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
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FanCardinality
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HofmannLawsonCovering
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamSeedProfiles
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerIntervals
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaClosures
public import TopologyByExample.Theorems.ParaOrigins
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerDimensions
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.ScatteredGaps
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
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SquareConeArcs
public import TopologyByExample.Theorems.StationaryGraphTail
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
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 14)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces14

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-square
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffSquare := inferInstance
-- alexandroff-square: arc-connected = true
public theorem certe1b53ae201f9abcf : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.arcConnectedSpace
-- alexandroff-square: cardinality-c = true
public theorem cert2fe244087eeef4c2 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
-- alexandroff-square: compact = true
public theorem certed2c16eb85c34f9a : CompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.compactSpace
-- alexandroff-square: completely-normal = false
public theorem cert250bc36ebb8d27fc : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
-- alexandroff-square: countable-chain-condition = false
public theorem cert1b73baa732076986 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffSquare.not_countableChainCondition
-- alexandroff-square: eberlein-compact = true
public theorem certada2129386b7d10d : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
-- alexandroff-square: first-countable = false
public theorem certc494fe18ae443fdd : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_firstCountableTopology
-- alexandroff-square: has-countable-dispersion-set = false
public theorem cert8683ab869d0a6234 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.alexandroffSquare_not_hasCountableDispersionSet
-- alexandroff-square: homogeneous = false
public theorem cert1f8911a741d37293 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_homogeneous
-- alexandroff-square: locally-connected = false
public theorem cert5391a819b88ec23c : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
-- alexandroff-square: sequentially-compact = true
public theorem certd963cf9824fbc363 : SeqCompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.seqCompactSpace
-- alexandroff-square: t2 = true
public theorem cert3c206696a53e7a73 : T2Space TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.t2Space
-- Result alexandroff-square/arcs: The vertical lines are arcs
noncomputable example := @TopologyByExample.AlexandroffSquare.isClosedEmbedding_vertical
assert_standard_axioms TopologyByExample.AlexandroffSquare.isClosedEmbedding_vertical
-- Result alexandroff-square/diagonal-arc: The diagonal is an arc
noncomputable example := @TopologyByExample.AlexandroffSquare.isClosedEmbedding_diagonal
assert_standard_axioms TopologyByExample.AlexandroffSquare.isClosedEmbedding_diagonal
-- Result alexandroff-square/horizontal-convergence: Horizontal lines converge to the diagonal
noncomputable example := @TopologyByExample.AlexandroffSquare.tendsto_horizontal
assert_standard_axioms TopologyByExample.AlexandroffSquare.tendsto_horizontal
-- Condition nonempty of alexandroff-square
public theorem certd857d2f77ecb8d59 : Nonempty TopologyByExample.AlexandroffSquare :=
    inferInstance
-- attached-knaster-omega-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.AttachedKnasterOmegaOneBouquet := inferInstance
-- attached-knaster-omega-one-bouquet: cardinality-c = true
public theorem cert798d2e21642dae02 : Cardinal.mk TopologyByExample.AttachedKnasterOmegaOneBouquet = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.cardinality_c
-- attached-knaster-omega-one-bouquet: coherent = true
public theorem cert2c5d91deb437206c : TopologyByExample.CoherentSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.coherentSpace
-- attached-knaster-omega-one-bouquet: completely-normal = true
public theorem certb79d232ed2449ba4 : CompletelyNormalSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.completelyNormalSpace
-- attached-knaster-omega-one-bouquet: countable-chain-condition = false
public theorem cert5890410c6e7a01c3 : ¬(∀ S : Set (Set TopologyByExample.AttachedKnasterOmegaOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_ccc
-- attached-knaster-omega-one-bouquet: countably-metacompact = true
public theorem certb333ca8047b9fe95 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.countablyMetacompactSpace
-- attached-knaster-omega-one-bouquet: first-countable = true
public theorem cert8931622b2dcc0673 : FirstCountableTopology TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.firstCountableTopology
-- attached-knaster-omega-one-bouquet: fully-t4 = false
public theorem cert40cddaee45630c14 : ¬(TopologyByExample.FullyT4Space TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_fullyT4Space
-- attached-knaster-omega-one-bouquet: has-dispersion-point = true
public theorem certe672d8c58f9521c5 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.hasDispersionPoint
-- attached-knaster-omega-one-bouquet: limit-point-compact = false
public theorem cert524a178e0072c0cc : ¬(∀ s : Set TopologyByExample.AttachedKnasterOmegaOneBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_limitPointCompact
-- attached-knaster-omega-one-bouquet: locally-connected = false
public theorem cert9f6d5c71864c3437 : ¬(LocallyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_locallyConnectedSpace
-- attached-knaster-omega-one-bouquet: metacompact = false
public theorem cert859c039b085e3528 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_metacompactSpace
-- attached-knaster-omega-one-bouquet: paracompact = false
public theorem certaecd96bf43400831 : ¬(ParacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_paracompactSpace
-- attached-knaster-omega-one-bouquet: path-connected = false
public theorem certa18ce7b0043799de : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_pathPreconnectedSpace
-- attached-knaster-omega-one-bouquet: scattered = false
public theorem certe6d6fbc62c15dcf5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_scatteredSpace
-- attached-knaster-omega-one-bouquet: second-category = true
public theorem certaa073125ef973b73 : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.secondCategory
-- attached-knaster-omega-one-bouquet: semiregular = true
public theorem cert3a01ed8073e66773 : TopologyByExample.SemiregularSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.semiregularSpace
-- attached-knaster-omega-one-bouquet: sigma-locally-finite-base = false
public theorem cert72e815510c947ec4 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_sigmaLocallyFiniteBase
-- attached-knaster-omega-one-bouquet: strongly-connected = false
public theorem certcfc5ab36cdac2853 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_stronglyConnectedSpace
-- attached-knaster-omega-one-bouquet: t0 = true
public theorem cert16a4d8d0b9e20502 : T0Space TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.t0Space
-- attached-knaster-omega-one-bouquet: t1 = false
public theorem cert9259d0c51c86ebe9 : ¬(T1Space TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_t1Space
-- attached-knaster-omega-one-bouquet: weakly-locally-compact = false
public theorem cert8c5d4321e4ef215b : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-knaster-omega-one-bouquet
public theorem certc6e91a7d0a5b2327 : Nonempty TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.nonempty
-- Condition nontrivial of attached-knaster-omega-one-bouquet
public theorem certf45986af3732166f : Nontrivial TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.nontrivial
-- bell-ladder-bounded-space
noncomputable example : TopologicalSpace TopologyByExample.BellLadder.BoundedSpace := inferInstance
-- bell-ladder-bounded-space: cardinality-c = true
public theorem cert429168b594b3b097 : Cardinal.mk TopologyByExample.BellLadder.BoundedSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster10.bellLadder_card_eq_continuum
-- bell-ladder-bounded-space: compact = false
public theorem cert4afccfcbe8f6cff6 : ¬(CompactSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_compactSpace
-- bell-ladder-bounded-space: countable-chain-condition = true
public theorem cert944cfcbe128d7adc : ∀ S : Set (Set TopologyByExample.BellLadder.BoundedSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.BellLadder.countableChainCondition
-- bell-ladder-bounded-space: countably-compact = true
public theorem cert6cdbab15bb050b2e : CountablyCompactSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instCountablyCompactSpace
-- bell-ladder-bounded-space: first-countable = true
public theorem cert191cfc8fe7401d0e : FirstCountableTopology TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instFirstCountableTopology
-- bell-ladder-bounded-space: normal = true
public theorem certaff579a045cc9e96 : NormalSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instNormalSpace
-- bell-ladder-bounded-space: perfectly-normal = false
public theorem cert157045cdb67b9919 : ¬(PerfectlyNormalSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_perfectlyNormalSpace
-- bell-ladder-bounded-space: separable = false
public theorem cert64e381862fdec2de : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_separableSpace
-- bell-ladder-bounded-space: t2 = true
public theorem certb58c1bd3ddd8dd37 : T2Space TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instT2Space
-- bell-ladder-bounded-space: weakly-locally-compact = false
public theorem certc3486a78fd230d95 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.MediumCluster10.bellLadder_not_weaklyLocallyCompactSpace
-- bell-ladder-bounded-space: zero-dimensional = true
public theorem cert07d61a8e5bc30bcc : ZeroDimensionalSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.zeroDimensionalSpace
-- Condition nonempty of bell-ladder-bounded-space
public theorem certe6a4f68729fb1171 : Nonempty TopologyByExample.BellLadder.BoundedSpace :=
    inferInstance
-- bernstein-connected-set
noncomputable example : TopologicalSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
-- bernstein-connected-set: cardinality-c = true
public theorem cert8657c0580f5b1f46 : Cardinal.mk TopologyByExample.BernsteinPlane.carrier = Cardinal.continuum :=
    TopologyByExample.BernsteinPlane.cardinal_carrier
-- bernstein-connected-set: connected = true
public theorem cert7aaae3ebad73c489 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: embeddable-in-euclidean-space = true
public theorem cert01dd2ab967d3035f : TopologyByExample.EuclideanEmbeddable TopologyByExample.BernsteinPlane.carrier :=
    TopologyByExample.EuclideanEmbeddable.planar
-- bernstein-connected-set: has-countable-dispersion-set = false
public theorem cert81177df8aa5bea23 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinPlane.carrier) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
-- bernstein-connected-set: locally-connected = true
public theorem certb45aad7bef969e7a : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier :=
    TopologyByExample.BernsteinPlane.locallyConnectedSpace
-- bernstein-connected-set: metrizable = true
public theorem cert4fc6e6962bdca375 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: second-category = false
public theorem certb38c29bdfdb7bee1 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) :=
    TopologyByExample.BernsteinPlane.not_secondCategory
-- bernstein-connected-set: second-countable = true
public theorem cert571bc18e58b922ff : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: sigma-compact = false
public theorem certeb7ef38241aeda2d : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
    TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
-- bernstein-connected-set: totally-path-disconnected = true
public theorem certf6cc775c9540d103 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier :=
    TopologyByExample.BernsteinPlane.totally_path_disconnected
-- Result bernstein-connected-set/compact-disconnected: Compact subsets are totally disconnected
noncomputable example := @TopologyByExample.BernsteinPlane.isTotallyDisconnected_compact
assert_standard_axioms TopologyByExample.BernsteinPlane.isTotallyDisconnected_compact
-- Result bernstein-connected-set/compact-interior: Compact subsets have empty interior
noncomputable example := @TopologyByExample.BernsteinPlane.interior_compact_eq_empty
assert_standard_axioms TopologyByExample.BernsteinPlane.interior_compact_eq_empty
-- Result bernstein-connected-set/complement-meets-continua: Every nondegenerate closed connected set meets the complement
noncomputable example := @TopologyByExample.BernsteinPlane.meets_compl
assert_standard_axioms TopologyByExample.BernsteinPlane.meets_compl
-- Result bernstein-connected-set/complement-not-sigma-compact: The complement is not sigma compact
noncomputable example := @TopologyByExample.BernsteinPlane.not_sigmaCompactSpace_compl
assert_standard_axioms TopologyByExample.BernsteinPlane.not_sigmaCompactSpace_compl
-- Result bernstein-connected-set/convex-neighbourhoods: Intersections with open convex sets are connected
noncomputable example := @TopologyByExample.BernsteinPlane.isPreconnected_inter_open_convex
assert_standard_axioms TopologyByExample.BernsteinPlane.isPreconnected_inter_open_convex
-- Result bernstein-connected-set/density: The space and its complement are dense
noncomputable example := @TopologyByExample.BernsteinPlane.dense_both
assert_standard_axioms TopologyByExample.BernsteinPlane.dense_both
-- Result bernstein-connected-set/fresh-pairs: Fresh pairs at every stage
noncomputable example := @TopologyByExample.BernsteinPlane.pairs_source_spec
assert_standard_axioms TopologyByExample.BernsteinPlane.pairs_source_spec
-- Result bernstein-connected-set/meets-continua: Every nondegenerate closed connected set meets the space
noncomputable example := @TopologyByExample.BernsteinPlane.meets
assert_standard_axioms TopologyByExample.BernsteinPlane.meets
-- Result bernstein-connected-set/no-compact-neighbourhoods: No compact neighbourhoods
noncomputable example := @TopologyByExample.BernsteinPlane.not_compact_mem_nhds
assert_standard_axioms TopologyByExample.BernsteinPlane.not_compact_mem_nhds
-- Result bernstein-connected-set/not-completely-metrizable: No compatible complete metric
noncomputable example := @TopologyByExample.BernsteinPlane.not_completelyMetrizableSpace
assert_standard_axioms TopologyByExample.BernsteinPlane.not_completelyMetrizableSpace
-- Condition nonempty of bernstein-connected-set
public theorem certeb1ad3051ea858b7 : Nonempty TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bridge-tree-ordinal
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.OrdinalSeed := inferInstance
-- bridge-tree-ordinal: baire = false
public theorem certc438a0901bbd344b : ¬(BaireSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_baireSpace
-- bridge-tree-ordinal: biconnected = true
public theorem certf4e003a291b15316 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.biconnectedSpace
-- bridge-tree-ordinal: cardinality-c = true
public theorem cert3cdb978c50b06504 : Cardinal.mk TopologyByExample.BridgeProfiles.OrdinalSeed = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.treeCard
-- bridge-tree-ordinal: closed-discrete-continuum = true
public theorem certf35888490a8de6b4 : ∃ s : Set TopologyByExample.BridgeProfiles.OrdinalSeed, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-ordinal: completely-normal = true
public theorem cert5eab27c0c81ef7dc : CompletelyNormalSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.completelyNormalSpace
-- bridge-tree-ordinal: countable-chain-condition = false
public theorem cert12b3e199aa7b26c2 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.OrdinalSeed), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-ordinal: countable-tightness = true
public theorem cert4aac105fdad1889c : TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.tight_of_first
-- bridge-tree-ordinal: countably-metacompact = true
public theorem cert7c24674bf9b21d81 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.countablyMetacompactSpace
-- bridge-tree-ordinal: first-countable = false
public theorem cert7516d73590f58e6b : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_firstCountableTopology
-- bridge-tree-ordinal: fully-t4 = false
public theorem cert8714857a0c7b38e9 : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_fullyT4Space
-- bridge-tree-ordinal: has-countable-dispersion-set = true
public theorem certf2dc1154582d42a2 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-ordinal: has-dispersion-point = false
public theorem certf5266a510504323c : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_hasDispersionPoint
-- bridge-tree-ordinal: has-nontrivial-convergent-sequence = true
public theorem cert2f8494df66d995d0 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-ordinal: homeomorphism-fixed-point-property = true
public theorem certfca01936046dc95a : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-ordinal: homogeneous = false
public theorem cert867e45ddac382d0a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_homogeneousSpace
-- bridge-tree-ordinal: metacompact = false
public theorem cert65c121d6492976b7 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_metacompactSpace
-- bridge-tree-ordinal: paracompact = false
public theorem certa22713373096cc74 : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_paracompactSpace
-- bridge-tree-ordinal: perfectly-normal = false
public theorem certcd6e1f8e7673740c : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_perfectlyNormalSpace
-- bridge-tree-ordinal: second-category = false
public theorem cert6ea2fe723714e490 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.OrdinalSeed)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-ordinal: separable = false
public theorem certf3d53aa3e4988ba5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_separableSpace
-- bridge-tree-ordinal: sequential = false
public theorem certdb750b1fa4bfe8fd : ¬(SequentialSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-ordinal: sequentially-discrete = false
public theorem cert9d4af575a3f0e6d2 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_sequentiallyDiscreteSpace
-- bridge-tree-ordinal: t2 = true
public theorem cert3b3c4b628481e706 : T2Space TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.t2Space
-- Condition nonempty of bridge-tree-ordinal
public theorem cert506092968400f247 : Nonempty TopologyByExample.BridgeProfiles.OrdinalSeed :=
    inferInstance
-- Condition nontrivial of bridge-tree-ordinal
public theorem cert0e7c137d4c3ecdc6 : Nontrivial TopologyByExample.BridgeProfiles.OrdinalSeed :=
    inferInstance
-- complete-metric-biconnected-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) := inferInstance
-- complete-metric-biconnected-space: biconnected = true
public theorem cert3cf08849eaff676b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.biconnectedSpace required_pos_ch
-- complete-metric-biconnected-space: cardinality-c = true
public theorem certbd0845ce953ad8f2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.completeMetricBiconnected_cardinalityContinuum required_pos_ch
-- complete-metric-biconnected-space: completely-metrizable = true
public theorem cert037cb30d675b30ad (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.isCompletelyMetrizableSpace required_pos_ch
-- complete-metric-biconnected-space: embeddable-in-real-line = false
public theorem cert0cedf79cbba11103 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_not_embeddableInRealLine required_pos_ch
-- complete-metric-biconnected-space: has-countable-dispersion-set = true
public theorem cert44ace7c59f576315 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.Conj5Complete.hasCountableDispersionSet required_pos_ch
-- complete-metric-biconnected-space: has-dispersion-point = false
public theorem cert3b1754f00d8c8ae6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.CompleteMetricBiconnected.not_hasDispersionPoint required_pos_ch
-- complete-metric-biconnected-space: homogeneous = false
public theorem cert1bcfe2c95c83057a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.LiphamSpaces.completeMetricBiconnected_not_homogeneous required_pos_ch
-- complete-metric-biconnected-space: nowhere-locally-compact = true
public theorem certed26a659ab79fffa (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_nowhereLocallyCompact required_pos_ch
-- complete-metric-biconnected-space: rigid = false
public theorem cert6c8d9dfa6f9f4181 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.RigidSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_not_rigid required_pos_ch
-- complete-metric-biconnected-space: separable = false
public theorem cert7ef514d09f331022 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.CompleteMetricBiconnected.not_separableSpace required_pos_ch
-- Result complete-metric-biconnected-space/separable-subspaces: Every separable subspace is totally disconnected
noncomputable example := @TopologyByExample.Conj5Complete.isTotallyDisconnected_of_isSeparable
assert_standard_axioms TopologyByExample.Conj5Complete.isTotallyDisconnected_of_isSeparable
-- Result complete-metric-biconnected-space/finite-complements: Every finite complement is connected
noncomputable example := @TopologyByExample.Conj5Complete.isConnected_compl_finite
assert_standard_axioms TopologyByExample.Conj5Complete.isConnected_compl_finite
-- Condition nonempty of complete-metric-biconnected-space
public theorem cert0121bbfe023b5502 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.nonempty required_pos_ch
-- Condition nontrivial of complete-metric-biconnected-space
public theorem cert31443d2353f5f7b8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.nontrivial required_pos_ch
-- cone-dihedral-space
noncomputable example : TopologicalSpace TopologyByExample.ConeDihedral.Pt := inferInstance
-- cone-dihedral-space: abelian-homeomorphism-group = false
public theorem cert75531bc337ac01dd : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_abelianHomeomorphismGroup
-- cone-dihedral-space: compact-open-homeo-group = false
public theorem cert4fd394c2972e30b5 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_compactOpenHomeoGroup
-- cone-dihedral-space: compact = true
public theorem certcadb2380c2c7093c : CompactSpace TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: countable-dense-homogeneous = false
public theorem certaffadeaed64814e4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_countableDenseHomogeneousSpace
-- cone-dihedral-space: countable-homeomorphism-group = true
public theorem cert747666c0ac9653c3 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: t1 = true
public theorem cert7f74b5273f278835 : T1Space TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: t2 = false
public theorem cert242a668231ee1768 : ¬(T2Space TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_t2Space
-- cone-dihedral-space: torsion-homeomorphism-group = false
public theorem certf6d89c23d8bbdd9b : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_torsionHomeomorphismGroup
-- cone-dihedral-space: uniquely-homogeneous = true
public theorem cert2b8ce2371b782100 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- Condition nonempty of cone-dihedral-space
public theorem cert5a2c0b7741b4d287 : Nonempty TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- Condition nontrivial of cone-dihedral-space
public theorem cert07f9e780174e1d90 : Nontrivial TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- corkscrew-dispersion-tree-rudin
noncomputable example : TopologicalSpace TopologyByExample.CorkscrewDispersionTreeRudin := inferInstance
-- corkscrew-dispersion-tree-rudin: cardinality-less-than-c = false
public theorem certf6e591b539ad0103 : ¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeRudin < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_card_lt_continuum
-- corkscrew-dispersion-tree-rudin: countable-chain-condition = false
public theorem cert1ae3d8a72fdeae0d : ¬(∀ S : Set (Set TopologyByExample.CorkscrewDispersionTreeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_ccc
-- corkscrew-dispersion-tree-rudin: countable-tightness = false
public theorem cert615c3cedc160a45e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_countablyTightSpace
-- corkscrew-dispersion-tree-rudin: countably-metacompact = false
public theorem certec773d0d907d0503 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.CorkscrewDispersionTreeRudin.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-rudin: has-dispersion-point = true
public theorem cert025168402b036e82 : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.hasDispersionPoint
-- corkscrew-dispersion-tree-rudin: regular = true
public theorem certc5738d2353381a56 : RegularSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.regularSpace
-- corkscrew-dispersion-tree-rudin: second-category = false
public theorem cert1384ad13544e4881 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CorkscrewDispersionTreeRudin)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_secondCategory
-- corkscrew-dispersion-tree-rudin: sequentially-discrete = false
public theorem certe3bb156c4db6dd78 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-rudin: strongly-connected = true
public theorem cert674d03a4a663326f : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.stronglyConnectedSpace
-- corkscrew-dispersion-tree-rudin: subsingleton = false
public theorem certe6860a9f91490cb7 : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.CorkscrewDispersionTreeRudin.not_subsingleton
-- corkscrew-dispersion-tree-rudin: t1 = true
public theorem certe5364d6a59dc1fa3 : T1Space TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.t1Space
-- Condition nonempty of corkscrew-dispersion-tree-rudin
public theorem cert8853685e244d6766 : Nonempty TopologyByExample.CorkscrewDispersionTreeRudin :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-rudin
public theorem cert824dd15eccdf9dc2 : Nontrivial TopologyByExample.CorkscrewDispersionTreeRudin :=
    inferInstance
-- countable-branch-space
noncomputable example : TopologicalSpace TopologyByExample.CountableCoreExample.Point := inferInstance
-- countable-branch-space: biconnected = false
public theorem cert4771ba6c08fdf969 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.TailCleanup2MainClosures.countableBranchSpace_not_biconnectedSpace
-- countable-branch-space: coherent = false
public theorem cert162e96ff456504e3 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_coherentSpace
-- countable-branch-space: core-compact = true
public theorem cert5a29476dddf8a19b : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: countable = true
public theorem cert09ffc58e7e2e3d6b : Countable TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: first-countable = false
public theorem cert644f6025e1a462fd : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_firstCountableTopology
-- countable-branch-space: hyperconnected = true
public theorem cert596642c861a92ee5 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: nowhere-locally-compact = true
public theorem cert625055369b8f3507 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: t1 = true
public theorem cert302bff60c881b51c : T1Space TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: unique-sequential-limits = false
public theorem cert7ca611823bc4c499 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.TailCleanup2MainClosures.countableBranchSpace_not_uniqueSequentialLimitsSpace
-- countable-branch-space: weakly-locally-compact = false
public theorem certcf16a919414323d9 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
-- countable-branch-space: second-countable = false
public theorem certb5c15390dfaac305 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.branch_weight))
-- countable-branch-space: countable-pi-weight = true
public theorem cert872c266ed215433d : TopologyByExample.CountablePiWeight TopologyByExample.CountableCoreExample.Point :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.branch_piWeight)
-- Condition nonempty of countable-branch-space
public theorem certa767c7e6caf50af5 : Nonempty TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- Condition nontrivial of countable-branch-space
public theorem cert07622fc57b886acf : Nontrivial TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-power-line-two-origins
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.LineWithOrigins Bool) := inferInstance
-- countable-power-line-two-origins: arc-connected = true
public theorem certa59175a35ab0eb05 : TopologyByExample.ArcConnectedSpace (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_lineTwoOrigins_arcConnected
-- countable-power-line-two-origins: countable-dimensional = false
public theorem cert4e4f9de49175761b : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.LineWithOrigins Bool)) :=
    (TopologyByExample.LineWithOrigins.countablePower_dimensions (I := Bool)).2.1
-- countable-power-line-two-origins: finite-dimensional = false
public theorem certe255d45ae61f385f : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.LineWithOrigins Bool)) :=
    (TopologyByExample.LineWithOrigins.countablePower_dimensions (I := Bool)).1
-- countable-power-line-two-origins: paracompact = true
public theorem certf0889bdb1cdd7f74 : ParacompactSpace (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.LineWithOrigins.paracompact_countable_power
-- Condition nonempty of countable-power-line-two-origins
public theorem cert1f61eec4cc368641 : Nonempty (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    inferInstance
-- double-novak
noncomputable example : TopologicalSpace TopologyByExample.DoubleNovak.Space := inferInstance
-- double-novak: anticompact = true
public theorem certfaf6e2053d0d12ed : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.anticompactSpace
-- double-novak: cardinality-at-most-2-to-c = true
public theorem cert7d3c90802c0a82c6 : Cardinal.mk TopologyByExample.DoubleNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.cardinality_at_most_2_to_c
-- double-novak: cardinality-c = false
public theorem certbf1663753f578e0c : ¬(Cardinal.mk TopologyByExample.DoubleNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.not_cardinality_c
-- double-novak: cardinality-less-than-c = false
public theorem cert8531e4d599d7ee54 : ¬(Cardinal.mk TopologyByExample.DoubleNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.not_cardinality_less_than_continuum
-- double-novak: countable-tightness = false
public theorem cert58f85e047f7cc201 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.DoubleNovak.not_countablyTightSpace
-- double-novak: countably-compact = true
public theorem cert22c2ee59f25a3c89 : CountablyCompactSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.countablyCompactSpace
-- double-novak: extremally-disconnected = true
public theorem cert9b337f11afc748dd : ExtremallyDisconnected TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.extremallyDisconnected
-- double-novak: scattered = false
public theorem certbcced8eecb37d795 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.ScatteredGaps.doubleNovak
-- double-novak: second-category = true
public theorem cert827d9c1aa2cfef6a : ¬ IsMeagre (Set.univ : Set TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.secondCategory
-- double-novak: separable = true
public theorem cert11cd96b14e0a09a9 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.separableSpace
-- double-novak: t1 = true
public theorem cert16abc668c87f4b4e : T1Space TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.t1Space
-- double-novak: t2 = false
public theorem cert2c1f362eae2bb71a : ¬(T2Space TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.DoubleNovak.not_t2Space
-- double-novak: totally-disconnected = true
public theorem certcff3655d4b604cd1 : TotallyDisconnectedSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.totallyDisconnectedSpace
-- double-novak: cardinality-2-to-c = true
public theorem certa83ea81935254702 : Cardinal.mk TopologyByExample.DoubleNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.doubleNovak_size
-- double-novak: weight-at-most-c = true
public theorem certf0e14c3161f3a99f : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.doubleNovak_weight)
-- double-novak: countable-spread = false
public theorem certf2fcc9ca62fedc04 : ¬(TopologyByExample.CountableSpread TopologyByExample.DoubleNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_spread))
-- double-novak: gdelta-points = false
public theorem certfb22145f04b60ee4 : ¬(∀ x : TopologyByExample.DoubleNovak.Space, IsGδ ({x} : Set TopologyByExample.DoubleNovak.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- double-novak: lindelof = false
public theorem certcf8d3dbeee2d7fe2 : ¬(LindelofSpace TopologyByExample.DoubleNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_lindelofDegree))
-- double-novak: countable-pi-weight = true
public theorem cert2a5922dc72f3d7b0 : TopologyByExample.CountablePiWeight TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.doubleNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- double-origin-plane
noncomputable example : TopologicalSpace TopologyByExample.DoubleOriginPlane := inferInstance
-- double-origin-plane: baire = true
public theorem certf5350b51e8e17af0 : BaireSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.baireSpace
-- double-origin-plane: countable-dimensional = true
public theorem cert3b5ed814e57ca36a : TopologyByExample.CountableDimensionalSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.countableDimensional
-- double-origin-plane: fixed-point-property = false
public theorem cert77498b2d6adaf8d7 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_fixedPointProperty
-- double-origin-plane: has-countable-dispersion-set = false
public theorem cert01fe55a5ca716fce : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.doubleOriginPlane_not_hasCountableDispersionSet
-- double-origin-plane: has-cut-point = false
public theorem cert47bb5f9b059037f1 : ¬(TopologyByExample.HasCutPoint TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.CutMore.doublePlane
-- double-origin-plane: locally-arc-connected = true
public theorem certda85f8efdda7ec35 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.locallyArcConnectedSpace
-- double-origin-plane: locally-metrizable = true
public theorem cert9c895f00056001ca : TopologyByExample.LocallyMetrizableSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.LocalMore.double_origin
-- double-origin-plane: path-connected = true
public theorem certdb98f4071bd8a775 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.pathPreconnectedSpace
-- double-origin-plane: pseudocompact = false
public theorem certc7306cb801fdd3e3 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_pseudocompactSpace
-- double-origin-plane: second-countable = true
public theorem certc5a7c73e120219ec : SecondCountableTopology TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.secondCountableTopology
-- double-origin-plane: semiregular = true
public theorem cert4174d93b2c8d6828 : TopologyByExample.SemiregularSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.semiregularSpace
-- double-origin-plane: sigma-compact = true
public theorem certd6f450dc6499d698 : SigmaCompactSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
-- double-origin-plane: strongly-choquet = true
public theorem certa1a36ecd3559f37a : TopologyByExample.StronglyChoquetSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.StronglyChoquetSpace.doubleOrigin
-- double-origin-plane: t2 = true
public theorem cert511268ac136c08d0 : T2Space TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.t2Space
-- double-origin-plane: urysohn = false
public theorem certec7a1e5e22ff2f83 : ¬(T25Space TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_t25Space
-- Result double-origin-plane/closures-of-neighbourhoods-meet: The closures of neighbourhoods of the two origins meet
noncomputable example := @TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
-- Condition nonempty of double-origin-plane
public theorem cert1b832220b84adaaa : Nonempty TopologyByExample.DoubleOriginPlane :=
    inferInstance
-- double-solomon
noncomputable example : TopologicalSpace TopologyByExample.ScatteredDoubleSolomon.Space := inferInstance
-- double-solomon: cardinality-c = true
public theorem cert287401421c29a705 : Cardinal.mk TopologyByExample.ScatteredDoubleSolomon.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster10.doubleSolomon_cardinal_eq_continuum
-- double-solomon: completely-regular = true
public theorem cert17062b1091ed4f0d : CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: countable-chain-condition = false
public theorem certfd704b17c02cda15 : ¬(∀ S : Set (Set TopologyByExample.ScatteredDoubleSolomon.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.doubleSolomon_not_ccc
-- double-solomon: countably-metacompact = false
public theorem cert5ec9bceea2e954ae : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_countablyMetacompactSpace
-- double-solomon: first-countable = true
public theorem certb0da7dd55f80e167 : FirstCountableTopology TopologyByExample.ScatteredDoubleSolomon.Space :=
    TopologyByExample.MediumCluster10.doubleSolomon_firstCountableTopology
-- double-solomon: normal = false
public theorem cert08da763a05fa5180 : ¬(NormalSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_normalSpace
-- double-solomon: pseudocompact = false
public theorem cert6cb5bc90471c0d6d : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.MediumCluster10.doubleSolomon_not_pseudocompactSpace
-- double-solomon: scattered = true
public theorem certee263dbb01b2669b : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: t2 = true
public theorem certc8b637277f6d19ed : T2Space TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: totally-separated = false
public theorem cert2dc9318e43316879 : ¬(TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_totallySeparatedSpace
-- Condition nonempty of double-solomon
public theorem cert713c96c81210fb29 : Nonempty TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- Condition nontrivial of double-solomon
public theorem cert684f416c4f805759 : Nontrivial TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- dyadic-solenoid
noncomputable example : TopologicalSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
-- dyadic-solenoid: admits-topological-group-structure = true
public theorem cert10b693a2574638e3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
-- dyadic-solenoid: biconnected = false
public theorem certc2bc2d89b9bdc9e8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_biconnected
-- dyadic-solenoid: compact = true
public theorem cert685f02ecf149e6b3 : CompactSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: connected = true
public theorem cert47faa44f69ca6acc : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: dim-at-most-one = true
public theorem cert76081c8360aa5d7a : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
-- dyadic-solenoid: embeddable-in-real-line = false
public theorem cert47fe5b98de10be22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
-- dyadic-solenoid: has-countable-dispersion-set = false
public theorem cert3cbfe0eebb796da7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
-- dyadic-solenoid: locally-connected = false
public theorem certe133c13c87d88eaa : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
-- dyadic-solenoid: metrizable = true
public theorem cert71db323a567241f5 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: path-connected = false
public theorem cert1048cf9bcfb46401 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
-- dyadic-solenoid: second-countable = true
public theorem cert49c8a31a773b700f : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: torsion-homeomorphism-group = false
public theorem cert4d458900fa8bd389 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
-- dyadic-solenoid: totally-path-disconnected = false
public theorem cert85ef7dfeea228a3e : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
-- dyadic-solenoid: uniquely-homogeneous = false
public theorem cert26c9693211c3b5b7 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
-- Result dyadic-solenoid/homogeneous: Homogeneity
noncomputable example := @TopologyByExample.DyadicSolenoid.homogeneous
assert_standard_axioms TopologyByExample.DyadicSolenoid.homogeneous
-- Result dyadic-solenoid/indecomposable: Indecomposability
noncomputable example := @TopologyByExample.DyadicSolenoid.indecomposable
assert_standard_axioms TopologyByExample.DyadicSolenoid.indecomposable
-- Result dyadic-solenoid/proper-subcontinua: Proper subcontinua are arcs
noncomputable example := @TopologyByExample.DyadicSolenoid.proper_subcontinuum_is_arc
assert_standard_axioms TopologyByExample.DyadicSolenoid.proper_subcontinuum_is_arc
-- Condition nonempty of dyadic-solenoid
public theorem cert10b831f83c867191 : Nonempty TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- Condition nontrivial of dyadic-solenoid
public theorem cert00482c9aebb2b802 : Nontrivial TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- finite-support-ordinal-power
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
-- finite-support-ordinal-power: alpha-1 = true
public theorem cert832dcf8a37442384 : TopologyByExample.Alpha.Space .one TopologyByExample.FiniteSupportOrdinalPower.Space :=
    TopologyByExample.Alpha.finiteSupport
-- finite-support-ordinal-power: cardinality-aleph-one = true
public theorem certbb801bbfeec5cc4e : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.aleph 1 :=
    TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: cardinality-at-most-2-to-c = true
public theorem certf31a65d36268c318 : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: cardinality-at-most-c = true
public theorem certb8b1e0db848496ed : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 1 of finite-support-ordinal-power/cardinality-c: ch → cardinality-c = true
public theorem cert493bb4098f9c5345 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 2 of finite-support-ordinal-power/cardinality-c: ~ch → cardinality-c = false
public theorem certbd407ca8f1700032 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 1 of finite-support-ordinal-power/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert2263d8904dcfbb65 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 2 of finite-support-ordinal-power/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert156f5ea335494328 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: compact-open-homeo-group = false
public theorem certc77fa1a2ca4c2a5a : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
-- finite-support-ordinal-power: completely-normal = false
public theorem certb7a32a842500392c : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
-- finite-support-ordinal-power: countable-chain-condition = false
public theorem cert4eda05f5b3a1bb61 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
-- finite-support-ordinal-power: countable-tightness = false
public theorem cert5289d3d1b95414ae : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_tight
-- finite-support-ordinal-power: gdelta-points = false
public theorem certfb0c71586245c76e : ¬(∀ x : TopologyByExample.FiniteSupportOrdinalPower.Space, IsGδ ({x} : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_gdeltaPoints
-- finite-support-ordinal-power: hemicompact = false
public theorem cert6b18b3dc205f4bf8 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.CompactTests.finiteSupport
-- finite-support-ordinal-power: hereditarily-realcompact = false
public theorem cert645ae9a303a928fe : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_hereditarilyRealcompact
-- finite-support-ordinal-power: second-category = false
public theorem cert3566311104568765 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) :=
    fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
-- finite-support-ordinal-power: sequential = false
public theorem cert19bc5bc8d6042539 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
-- finite-support-ordinal-power: sequentially-discrete = false
public theorem cert8e73e0dbe928a0f4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_sequentiallyDiscreteSpace
-- finite-support-ordinal-power: sigma-compact = true
public theorem cert2b339d32afbce9d5 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: strongly-kc = false
public theorem cert1e2c57621424e564 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_stronglyKC
-- finite-support-ordinal-power: submetrizable = false
public theorem cert368b14ccf092b866 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
-- finite-support-ordinal-power: t2 = true
public theorem cert3288b2bde6a8f8a1 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: zero-dimensional = true
public theorem cert056e2886d99e9cbe : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: countable-pi-character = false
public theorem cert902f51ee752bf4c3 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_finOrdinalPower))
-- finite-support-ordinal-power: weight-at-most-c = true
public theorem certca81e304ddc4b1a3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FiniteSupportOrdinalPower.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_finOrdinalPower.trans Cardinal.aleph_one_le_continuum)
-- Result finite-support-ordinal-power/cardinality: Cardinality
noncomputable example := @TopologyByExample.FiniteSupportOrdinalPower.cardinality
assert_standard_axioms TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Result finite-support-ordinal-power/first-zero: The first zero coordinate
noncomputable example := @TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
assert_standard_axioms TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
-- Condition nonempty of finite-support-ordinal-power
public theorem cert8d0e4457d45c89e5 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- Condition nontrivial of finite-support-ordinal-power
public theorem cert3e9667fdfadfa9ca : Nontrivial TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- fourteen-set-original
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace := inferInstance
-- fourteen-set-original: baire = false
public theorem cert1d6355eab9f2fedc : ¬(BaireSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_baire_original
-- fourteen-set-original: cardinality-c = true
public theorem certc8025e0a4684e126 : Cardinal.mk TopologyByExample.ClosureComplementSubsets.OriginalSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_original
-- fourteen-set-original: compact-open-homeo-group = false
public theorem cert37e8f1963ad23664 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.HomeoGroups.original_not_compactOpenHomeoGroup
-- fourteen-set-original: connected = false
public theorem certbaafb4cc61d43d2a : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_original
-- fourteen-set-original: embeddable-in-real-line = true
public theorem cert84a57a26767a783b : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.original_embeddable
-- fourteen-set-original: has-isolated-point = true
public theorem cert4024a3df69e5dd0d : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.hasIsolatedPoint_original
-- fourteen-set-original: locally-connected = false
public theorem cert83c0dfd4e2c6078a : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_original
-- fourteen-set-original: metrizable = true
public theorem certecf0fafb33ced5b9 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.metrizable_original
-- fourteen-set-original: sigma-compact = true
public theorem cert9535cd2b64bf07c2 : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.sigmaCompact_original
-- fourteen-set-original: totally-path-disconnected = false
public theorem certa2f8300ddb997ac6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_original
-- Condition nonempty of fourteen-set-original
public theorem cert36bf0f07ca44aa77 : Nonempty TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_original
-- franklin-compact
noncomputable example : TopologicalSpace TopologyByExample.FranklinCompact.Space := inferInstance
-- franklin-compact: cardinality-at-most-c = true
public theorem cert3e73f4f41161d148 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum :=
    TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
-- franklin-compact: cardinality-c = true
public theorem cert4908e6ddff629b85 : Cardinal.mk TopologyByExample.FranklinCompact.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.franklinCompact_cardinalityContinuum
-- franklin-compact: compact = true
public theorem certef6e785f8ea02cec : CompactSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.compactSpace
-- franklin-compact: completely-normal = false
public theorem certd8586830b3a2ebd4 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_completelyNormalSpace
-- franklin-compact: dyadic = false
public theorem certbade2f0a130ad492 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_dyadicSpace
-- franklin-compact: frechet-urysohn = false
public theorem certa543f0fa7f795dad : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
-- franklin-compact: hereditarily-separable = false
public theorem certb26552b65fab2182 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
-- franklin-compact: scattered = true
public theorem cert7ba97d8b69e6f5dd : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.scatteredSpace
-- franklin-compact: separable = true
public theorem certe57d8568e9c93d1c : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.separableSpace
-- franklin-compact: sequential = true
public theorem cert5530c826441b9a25 : SequentialSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.sequentialSpace
-- franklin-compact: t2 = true
public theorem certb4c41b67dddfa388 : T2Space TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.t2Space
-- Condition nonempty of franklin-compact
public theorem cert3e335cc23179d213 : Nonempty TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.nonempty_space
-- Condition nontrivial of franklin-compact
public theorem cert2efeb160a687860d : Nontrivial TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.nontrivial
-- hewitt-condensed-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedCorkscrew.Space := inferInstance
-- hewitt-condensed-corkscrew: biconnected = false
public theorem cert82c2fbcdbd036150 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_biconnectedSpace
-- hewitt-condensed-corkscrew: cardinality-aleph-one = true
public theorem cert2488f287ee0439e0 : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: cardinality-at-most-2-to-c = true
public theorem cert979603a9bf427d49 : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: cardinality-at-most-c = true
public theorem cert37053446cc174f0b : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 1 of hewitt-condensed-corkscrew/cardinality-c: ch → cardinality-c = true
public theorem certfc758e740cd045e3 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 2 of hewitt-condensed-corkscrew/cardinality-c: ~ch → cardinality-c = false
public theorem cert593a715c956e20f7 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 1 of hewitt-condensed-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert11f711dfecc6c7cb : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 2 of hewitt-condensed-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certd12fd78735fd8e9b : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: countable-chain-condition = false
public theorem certa4a5357f6dc6f9d9 : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittCondensedCorkscrew.not_countableChainCondition
-- hewitt-condensed-corkscrew: countable-tightness = false
public theorem certf74b492f6ddd4600 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_countablyTightSpace
-- hewitt-condensed-corkscrew: countably-metacompact = true
public theorem cert61289447481ef5ff : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.countablyMetacompactSpace
-- hewitt-condensed-corkscrew: countably-paracompact = false
public theorem cert9f45d27a31ecb9c0 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_countablyParacompactSpace
-- hewitt-condensed-corkscrew: first-countable = false
public theorem cert8e55dd3ac49471cd : ¬(FirstCountableTopology TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_firstCountableTopology
-- hewitt-condensed-corkscrew: has-countable-dispersion-set = false
public theorem cert78b9251b12ee9623 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_hasCountableDispersionSet
-- hewitt-condensed-corkscrew: locally-connected = false
public theorem certb9c6b0564e4255b7 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_locallyConnectedSpace
-- hewitt-condensed-corkscrew: metacompact = false
public theorem cert5087e361db41e789 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_metacompactSpace
-- hewitt-condensed-corkscrew: regular = true
public theorem certea80c9393c517270 : RegularSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.regularSpace
-- hewitt-condensed-corkscrew: second-category = false
public theorem cert22fefd3cbac84a63 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedCorkscrew.Space)) :=
    fun h => h TopologyByExample.HewittCondensedCorkscrew.isMeagre_univ
-- hewitt-condensed-corkscrew: sequentially-discrete = false
public theorem cert8efeefe804207a6a : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_sequentiallyDiscreteSpace
-- hewitt-condensed-corkscrew: strongly-connected = true
public theorem cert88435086ecb92834 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.stronglyConnectedSpace
-- hewitt-condensed-corkscrew: totally-path-disconnected = true
public theorem cert4d42ed964a8b8faa : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.totallyPathDisconnectedSpace
-- Result hewitt-condensed-corkscrew/cardinality: Cardinality
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.cardinality
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Result hewitt-condensed-corkscrew/ambient-topology: The ambient subspace topology
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.isOpen_iff_ambient_trace
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.isOpen_iff_ambient_trace
-- Result hewitt-condensed-corkscrew/closed-plank: Closed plank quadrants
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_chart
-- Result hewitt-condensed-corkscrew/neighbourhoods: Expanding a set through attached ends
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.preimage_grow
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.preimage_grow
-- Result hewitt-condensed-corkscrew/bands: Closed disjoint sums of plank quadrants
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_bandMap
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_bandMap
-- Result hewitt-condensed-corkscrew/compact-subspaces: Compact subspaces are scattered
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.scatteredSpace_of_isCompact
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.scatteredSpace_of_isCompact
-- Result hewitt-condensed-corkscrew/connected-partition: A partition into two strongly connected subspaces
noncomputable example := @TopologyByExample.HewittCondensedCorkscrew.exists_partition_stronglyConnected
assert_standard_axioms TopologyByExample.HewittCondensedCorkscrew.exists_partition_stronglyConnected
-- Condition nonempty of hewitt-condensed-corkscrew
public theorem cert1c05a3fbbac9123d : Nonempty TopologyByExample.HewittCondensedCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-corkscrew
public theorem cert158912b3c74e814b : Nontrivial TopologyByExample.HewittCondensedCorkscrew.Space :=
    inferInstance
-- hewitt-condensed-rudin-arc
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedRudinArc := inferInstance
-- hewitt-condensed-rudin-arc: countable-chain-condition = false
public theorem certbf5cecbaeaee776d : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_ccc
-- hewitt-condensed-rudin-arc: countable-tightness = false
public theorem cert9f6f7bf99afcffac : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_countablyTightSpace
-- hewitt-condensed-rudin-arc: countably-metacompact = false
public theorem cert552ead47ed8fd4e2 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
-- hewitt-condensed-rudin-arc: has-countable-dispersion-set = false
public theorem cert567d70a195db0d7e : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_hasCountableDispersionSet
-- hewitt-condensed-rudin-arc: locally-path-connected = true
public theorem cert5633adcebcea740f : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
-- hewitt-condensed-rudin-arc: regular = true
public theorem certe305a4698be5b926 : RegularSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.regularSpace
-- hewitt-condensed-rudin-arc: second-category = false
public theorem cert9495250678a2d1e3 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedRudinArc)) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_secondCategory
-- hewitt-condensed-rudin-arc: strongly-connected = true
public theorem certdb19302e089b28cc : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
-- hewitt-condensed-rudin-arc: subsingleton = false
public theorem cert530f6e9ba62908c7 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.HewittCondensedRudinArc.not_subsingleton
-- hewitt-condensed-rudin-arc: t2 = true
public theorem certdf0daaa1325497da : T2Space TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.t2Space
-- Condition nonempty of hewitt-condensed-rudin-arc
public theorem certd0b0b3a4e13376a9 : Nonempty TopologyByExample.HewittCondensedRudinArc :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-rudin-arc
public theorem cert782f468f21364262 : Nontrivial TopologyByExample.HewittCondensedRudinArc :=
    inferInstance
-- hofmann-lawson-space
noncomputable example : TopologicalSpace TopologyByExample.HofmannLawsonSpace := inferInstance
-- hofmann-lawson-space: baire = false
public theorem cert58adad6de84a9c5c : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_baireSpace
-- hofmann-lawson-space: coherent = true
public theorem cert48e53e4749eddc2e : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instCoherentSpace
-- hofmann-lawson-space: compact = false
public theorem cert8e959997afe2c839 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_compactSpace
-- hofmann-lawson-space: connected = true
public theorem certc1f22154bbc54c56 : PreconnectedSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_preconnectedSpace
-- hofmann-lawson-space: core-compact = true
public theorem cert7fb519e190fdde61 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
-- hofmann-lawson-space: countable = false
public theorem cert8dc086a97a2c93f9 : ¬(Countable TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_countable
-- hofmann-lawson-space: countably-metacompact = false
public theorem cert38179cdd7e585638 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_countablyMetacompactSpace
-- hofmann-lawson-space: d-space = false
public theorem cert633065acedbaff5a : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_dSpace
-- hofmann-lawson-space: has-countable-dispersion-set = false
public theorem cert28c48e031f07a2f6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_hasCountableDispersionSet
-- hofmann-lawson-space: limit-point-compact = true
public theorem certb713a341ced8a3aa : ∀ s : Set TopologyByExample.HofmannLawsonSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.hofmannLawsonSpace_limitPointCompact
-- hofmann-lawson-space: locally-compact = false
public theorem cert6004e70c93f8373c : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
-- hofmann-lawson-space: locally-connected = true
public theorem certd92ecb167f3b1259 : LocallyConnectedSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_locallyConnectedSpace
-- hofmann-lawson-space: normal = false
public theorem cert77384f87766c5dd3 : ¬(NormalSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_normalSpace
-- hofmann-lawson-space: paracompact = false
public theorem certc2ebb6bd319087f5 : ¬(ParacompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_paracompactSpace
-- hofmann-lawson-space: pseudocompact = true
public theorem cert555faf5bade19465 : TopologyByExample.PseudocompactSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_pseudocompactSpace
-- hofmann-lawson-space: scott = false
public theorem cert67e9cb7fb9c69a18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
-- hofmann-lawson-space: second-category = false
public theorem cert9cf3cbff571d75a9 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HofmannLawsonSpace)) :=
    TopologyByExample.hofmannLawsonSpace_not_secondCategory
-- hofmann-lawson-space: second-countable = true
public theorem cert1eb7884c98e21998 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
-- hofmann-lawson-space: semiregular = false
public theorem certcfe6ae246341911d : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_semiregularSpace
-- hofmann-lawson-space: sigma-compact = false
public theorem certdb535e45a92d808b : ¬(SigmaCompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.SatV1.hofmannLawson_not_sigmaCompactSpace
-- hofmann-lawson-space: strongly-connected = false
public theorem cert2e71af8ba56fab2b : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_stronglyConnectedSpace
-- hofmann-lawson-space: t-d = false
public theorem cert971506f1e7fa82f9 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_tdSpace
-- hofmann-lawson-space: t0 = true
public theorem cert0f5e9cb8e075c07e : T0Space TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instT0Space
-- Condition nonempty of hofmann-lawson-space
public theorem certfb309e85ab7f928d : Nonempty TopologyByExample.HofmannLawsonSpace :=
    inferInstance
-- indiscrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteRationalExtension := inferInstance
-- indiscrete-rational-extension: biconnected = false
public theorem certc740c708e2a65275 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteRationalExtension.denseTrace
-- indiscrete-rational-extension: connected = true
public theorem cert55fac36e8e9aa10e : PreconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.preconnectedSpace
-- indiscrete-rational-extension: cut-point-space = true
public theorem cert34d919fc1850ad63 : TopologyByExample.CutPointSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteExtension.cutPointSpace
-- indiscrete-rational-extension: developable = true
public theorem cert0824a5230dbc8918 : TopologyByExample.Develop.Developable TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.Develop.indiscrete
-- indiscrete-rational-extension: fixed-point-property = false
public theorem certe10fefc47cd436a0 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_fixedPointProperty
-- indiscrete-rational-extension: has-countable-dispersion-set = true
public theorem certd25e8cf8c52ef264 : TopologyByExample.HasCountableDispersionSet TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.indiscreteRationalExtension_hasCountableDispersionSet
-- indiscrete-rational-extension: homogeneous = false
public theorem certe66633619b6d36d6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_homogeneous
-- indiscrete-rational-extension: locally-connected = false
public theorem certaab540dd99c7ff3c : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_locallyConnectedSpace
-- indiscrete-rational-extension: locally-pseudometrizable = false
public theorem cert0afc9cd64bddcc2c : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_locallyPseudoMetrizable
-- indiscrete-rational-extension: menger = false
public theorem cert670a4ae04c4410c4 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.MengerMore.indiscrete_rational
-- indiscrete-rational-extension: metacompact = true
public theorem cert5a0a8f0723d50a29 : TopologyByExample.MetacompactSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.metacompactSpace
-- indiscrete-rational-extension: pseudocompact = false
public theorem cert8cb15e53396464fd : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_pseudocompactSpace
-- indiscrete-rational-extension: second-category = false
public theorem certd0c4f1598fe82023 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IndiscreteRationalExtension)) :=
    TopologyByExample.IndiscreteRationalExtension.not_not_isMeagre_univ
-- indiscrete-rational-extension: second-countable = true
public theorem cert89323a4e8ecd8136 : SecondCountableTopology TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.secondCountableTopology
-- indiscrete-rational-extension: semiregular = false
public theorem cert328ac6b2d5ed39d8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_semiregularSpace
-- indiscrete-rational-extension: sigma-compact = false
public theorem cert6d6cb01dd0cd9f0f : ¬(SigmaCompactSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_sigmaCompactSpace
-- indiscrete-rational-extension: sigma-connected = false
public theorem cert61a2cb2e739a6563 : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.RadialMore.indiscrete
-- indiscrete-rational-extension: submetrizable = true
public theorem certd556911ba26d987b : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.submetrizableSpace
-- indiscrete-rational-extension: totally-path-disconnected = true
public theorem certb29f65f566092c5c : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.totallyPathDisconnectedSpace
-- Result indiscrete-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.closure_eq
-- Result indiscrete-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of indiscrete-rational-extension
public theorem certc1ded0768a99fc23 : Nonempty TopologyByExample.IndiscreteRationalExtension :=
    inferInstance
-- klein-bottle-cross-rp2-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- klein-bottle-cross-rp2-cylinder: homogeneous = false
public theorem cert4f8a179080d31c26 : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.cylinder
-- long-ray
noncomputable example : TopologicalSpace TopologyByExample.LongRay := inferInstance
-- long-ray: cardinality-c = true
public theorem certe7fbbd3d9198886b : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longRay
-- long-ray: compact = false
public theorem certde2186b44fbf9bdc : ¬(CompactSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_compactSpace
-- long-ray: contractible = false
public theorem cert96a52058c39961c3 : ¬(ContractibleSpace TopologyByExample.LongRay) :=
    TopologyByExample.HomotopyMore.longRay
-- long-ray: countable-chain-condition = false
public theorem certbf47c42c984c93f6 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongRay.not_countableChainCondition
-- long-ray: cozero-complemented = true
public theorem certf716fcbe8aef59a6 : TopologyByExample.CozeroComplementedSpace TopologyByExample.LongRay :=
    TopologyByExample.CozeroMore.longRay
-- long-ray: cut-point-space = false
public theorem certa4c22ecd2c68603e : ¬(TopologyByExample.CutPointSpace TopologyByExample.LongRay) :=
    TopologyByExample.CutMore.longRay
-- long-ray: embeds-in-w-group = true
public theorem certcae265f79cf7edaf : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay :=
    TopologyByExample.PointGames.longRay.2
-- long-ray: finitely-many-orbits = true
public theorem cert09fbaf0302c2ad81 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.finitelyManyOrbits
-- long-ray: first-countable = true
public theorem certbe9dd1d00eef4525 : FirstCountableTopology TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instFirstCountableTopology
-- long-ray: has-countable-dispersion-set = false
public theorem certd82f89b37ee859df : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet
-- long-ray: homeomorphism-fixed-point-property = true
public theorem cert59a15c7a2c845801 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.LongRay :=
    TopologyByExample.LongRay.hfpp
-- long-ray: linearly-orderable = true
public theorem cert8a3638f8a1d3ecc4 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder :=
    TopologyByExample.LongRay.exists_linearOrder_orderTopology
-- long-ray: locally-arc-connected = true
public theorem certb59a08f4e7044cf3 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.locallyArcConnectedSpace
-- long-ray: locally-half-line = true
public theorem cert040a4b5a29fc69ab : TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.long_ray
-- long-ray: omega-bounded = true
public theorem cert677eaa2febd9ddb6 : ∀ s : Set TopologyByExample.LongRay, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongRay.omegaBounded
-- long-ray: open-orbits = false
public theorem cert338dea4b7c6b0bf7 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_openOrbits
-- long-ray: path-connected = true
public theorem cert496e15ab7afa689a : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instPathPreconnectedSpace
-- long-ray: perfectly-normal = false
public theorem cert9602c2d19d94b639 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_perfectlyNormalSpace
-- long-ray: proximal = true
public theorem cert003d7f3af1d12f2a : TopologyByExample.ProximalSpace TopologyByExample.LongRay :=
    TopologyByExample.PointGames.longRay.1
-- long-ray: sequentially-compact = true
public theorem certd65cadcf9a62fce7 : SeqCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instSeqCompactSpace
-- long-ray: simply-connected = true
public theorem certc713f9aa763571e1 : SimplyConnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.HomotopyMore.longRaySimple
-- long-ray: weakly-lindelof = false
public theorem cert4c76a1ce108ab64c : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
-- long-ray: weakly-locally-compact = true
public theorem certe8f373e3e84e95f2 : WeaklyLocallyCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
-- long-ray: weight-at-most-c = true
public theorem certc6feed2109fe3ca4 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LongRay :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_longRay.trans Cardinal.aleph_one_le_continuum)
-- Result long-ray/conditionally-complete: Bounded sets have least upper bounds
noncomputable example := @TopologyByExample.LongRay.exists_isLUB
assert_standard_axioms TopologyByExample.LongRay.exists_isLUB
-- Result long-ray/countable-dense-subsets: Closed intervals have countable dense subsets
noncomputable example := @TopologyByExample.LongRay.exists_countable_dense
assert_standard_axioms TopologyByExample.LongRay.exists_countable_dense
-- Result long-ray/closed-intervals-arcs: Closed intervals are copies of $[0, 1]$
noncomputable example := @TopologyByExample.LongRay.nonempty_homeomorph_Icc
assert_standard_axioms TopologyByExample.LongRay.nonempty_homeomorph_Icc
-- Result long-ray/countable-sets-bounded: Countable sets are bounded above
noncomputable example := @TopologyByExample.LongRay.bddAbove_of_countable
assert_standard_axioms TopologyByExample.LongRay.bddAbove_of_countable
-- Result long-ray/omega-one-embeds: The space contains a copy of $\omega_1$
noncomputable example := @TopologyByExample.LongRay.isInducing_ofOmegaOne
assert_standard_axioms TopologyByExample.LongRay.isInducing_ofOmegaOne
-- Condition nonempty of long-ray
public theorem cert77efde8c6e17da4a : Nonempty TopologyByExample.LongRay :=
    inferInstance
-- Condition nontrivial of long-ray
public theorem cert49e8dc253386dfb1 : Nontrivial TopologyByExample.LongRay :=
    inferInstance
-- long-ray-times-continuum-cube
noncomputable example : TopologicalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
-- long-ray-times-continuum-cube: cardinality-c = false
public theorem cert638ca9526bd07314 : ¬(Cardinal.mk (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) = Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityContinuum_prod TopologyByExample.LongRay
-- long-ray-times-continuum-cube: countably-compact = true
public theorem cert1738494d7ce33e3d : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
-- long-ray-times-continuum-cube: normal = false
public theorem cert3b8c729c1abdb316 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
-- long-ray-times-continuum-cube: sequentially-compact = false
public theorem certb9150004d88ac867 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
-- long-ray-times-continuum-cube: countable-pi-character = false
public theorem cert26cd721a34058443 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_piCharacter))
-- long-ray-times-continuum-cube: gdelta-points = false
public theorem cert7180302f8bf68a9f : ¬(∀ x : (TopologyByExample.LongRay × TopologyByExample.ContinuumCube), IsGδ ({x} : Set (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- long-ray-times-continuum-cube: countable-spread = false
public theorem cert3ecd2204611057e3 : ¬(TopologyByExample.CountableSpread (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_spread))
-- long-ray-times-continuum-cube: countable-tightness = false
public theorem cert6d8967dda663474b : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_tightness))
-- long-ray-times-continuum-cube: density-at-most-c = true
public theorem cert26238d083dd8d512 : TopologyByExample.Cardinals.density (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.longRayCube_density.trans Cardinal.aleph_one_le_continuum
-- Condition nonempty of long-ray-times-continuum-cube
public theorem cert6366b44792199c24 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
    inferInstance
-- metric-fan
noncomputable example : TopologicalSpace TopologyByExample.MetricFan := inferInstance
-- metric-fan: almost-discrete = true
public theorem cert45ed963526eaa3e5 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan :=
    TopologyByExample.MetricFan.instAlmostDiscreteSpace
-- metric-fan: countable-dense-homogeneous = false
public theorem cert6413ae078700ea70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
-- metric-fan: countable = true
public theorem cert2eaa4d84177184a7 : Countable TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: has-isolated-point = true
public theorem certe386633c3d620159 : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan :=
    TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
-- metric-fan: homogeneous = false
public theorem cert9e565548c5c14fcd : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_homogeneous
-- metric-fan: locally-compact = false
public theorem cert2dfa61df11864fdf : ¬(LocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
-- metric-fan: metrizable = true
public theorem certa596a0c3d0ef3edd : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: nowhere-locally-compact = false
public theorem cert8484fd21cf3e3cd6 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
-- metric-fan: rigid = false
public theorem cert7d65bf7a9478bedc : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_rigid
-- metric-fan: weakly-locally-compact = false
public theorem certe3b65f7ceda527ee : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
-- Result metric-fan/open-sets: The neighbourhoods of the vertex
noncomputable example := @TopologyByExample.MetricFan.isOpen_iff
assert_standard_axioms TopologyByExample.MetricFan.isOpen_iff
-- Result metric-fan/compact-sets: Compact subsets are the closed sets meeting each spine finitely
noncomputable example := @TopologyByExample.MetricFan.isCompact_iff
assert_standard_axioms TopologyByExample.MetricFan.isCompact_iff
-- Condition nonempty of metric-fan
public theorem cert9b9a44d57413f239 : Nonempty TopologyByExample.MetricFan :=
    inferInstance
-- miller-nyikos-rational-k-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-rational-k-blowup: biconnected = true
public theorem cert30f4d795c9e1cdf1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: countably-metacompact = false
public theorem cert338144fda8c17474 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: first-countable = true
public theorem cert2b6f15583ced58fc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-rational-k-blowup: functionally-hausdorff = true
public theorem certe67e47c293dfa4f9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: has-countable-dispersion-set = true
public theorem cert034f7905028ed57b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-rational-k-blowup: has-dispersion-point = false
public theorem cert4d94b03813e1097a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-rational-k-blowup: lindelof = false
public theorem certc4ea96cf35237265 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: pseudocompact = false
public theorem cert81bb75bc7e125865 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: regular = false
public theorem certc4943cebf28dcb3a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_regularSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: separable = true
public theorem cert96fa388935438e35 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.separableSpace required_pos_diamond
-- Condition nonempty of miller-nyikos-rational-k-blowup
public theorem cert5535cabbb97c80ee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-rational-k-blowup
public theorem certba1ccf30e1761ed6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.nontrivial required_pos_diamond
-- miller-two-limit-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) := inferInstance
-- miller-two-limit-attachment: biconnected = true
public theorem certecc372411d50b3a1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.biconnectedSpace required_pos_ch
-- miller-two-limit-attachment: coherent = false
public theorem cert9b7979c2ac8b3948 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_coherentSpace required_pos_ch
-- miller-two-limit-attachment: compact = false
public theorem cert666b6e9a1e60240e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace required_pos_ch
-- miller-two-limit-attachment: countably-metacompact = true
public theorem cert170f7b102ad90494 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.countablyMetacompactSpace required_pos_ch
-- miller-two-limit-attachment: has-countable-dispersion-set = true
public theorem cert3ace604474a06f77 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.hasCountableDispersionSet required_pos_ch
-- miller-two-limit-attachment: has-dispersion-point = false
public theorem cert12484f1b4b6317de (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_hasDispersionPoint required_pos_ch
-- miller-two-limit-attachment: paracompact = true
public theorem cert27ca3a1c11fa5b2d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace required_pos_ch
-- miller-two-limit-attachment: pseudocompact = false
public theorem cert785e13ce55b5c9d4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_pseudocompactSpace required_pos_ch
-- miller-two-limit-attachment: second-countable = true
public theorem cert121aeaa29122893c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.secondCountableTopology required_pos_ch
-- miller-two-limit-attachment: sigma-compact = false
public theorem cert6f3a7fbec10eb3af (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_sigmaCompactSpace required_pos_ch
-- miller-two-limit-attachment: strongly-connected = false
public theorem cert2a623df335f50387 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_stronglyConnectedSpace required_pos_ch
-- miller-two-limit-attachment: t1 = true
public theorem cert85d1f6174fd72450 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.t1Space required_pos_ch
-- miller-two-limit-attachment: t2 = false
public theorem cert15abfec33157e67a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_t2Space required_pos_ch
-- Condition nonempty of miller-two-limit-attachment
public theorem cert235ac8d07c30aed9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.nonempty required_pos_ch
-- Condition nontrivial of miller-two-limit-attachment
public theorem certaac3727ae8080143 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.nontrivial required_pos_ch
-- modified-fort
noncomputable example : TopologicalSpace (TopologyByExample.ModifiedFort ℝ) := inferInstance
-- modified-fort: alpha-1 = true
public theorem cert81d67fbbda6dcc0d : TopologyByExample.Alpha.Space .one (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.Alpha.modified
-- modified-fort: cardinality-c = true
public theorem certaf593938d7fbc3e4 : Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.sum_bool Cardinal.mk_real
-- modified-fort: closed-retracts = false
public theorem cert50a0453be7d6ac90 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_closedRetracts
-- modified-fort: compact = true
public theorem cert37f605eccbc2f134 : CompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.compactSpace
-- modified-fort: countable-chain-condition = false
public theorem cert2a87078639901d42 : ¬(∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ModifiedFort.not_countableChainCondition
-- modified-fort: cozero-complemented = false
public theorem cert62edeeb041966d95 : ¬(TopologyByExample.CozeroComplementedSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.CozeroMore.modified
-- modified-fort: extremally-disconnected = false
public theorem cert97e23b16b78784fb : ¬(ExtremallyDisconnected (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_extremallyDisconnected
-- modified-fort: first-countable = false
public theorem certe32434079f68386f : ¬(FirstCountableTopology (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_firstCountableTopology
-- modified-fort: frechet-urysohn = true
public theorem cert0457d08dd0fb2cf1 : FrechetUrysohnSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.frechetUrysohnSpace
-- modified-fort: gdelta-points = false
public theorem cert73a503baa98ba1c8 : ¬(∀ x : (TopologyByExample.ModifiedFort ℝ), IsGδ ({x} : Set (TopologyByExample.ModifiedFort ℝ))) :=
    TopologyByExample.ModifiedFort.not_gdeltaPoints
-- modified-fort: hereditarily-paracompact = true
public theorem certc9404e599642cba9 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.CoverMore.fort
-- modified-fort: locally-compact = true
public theorem certf97118042279ed79 : LocallyCompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.LocalMore.modifiedFort
-- modified-fort: locally-hausdorff = true
public theorem cert0c75668b93a5cfd3 : TopologyByExample.LocallyHausdorffSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.LocallyHausdorffSpace.modified
-- modified-fort: locally-orderable = false
public theorem cert2e775a395d1893e7 : ¬(TopologyByExample.LocallyOrderableSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.LocalOrder.modifiedFort
-- modified-fort: scattered = true
public theorem cert181e9ddc87830f4a : TopologyByExample.ScatteredSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.scatteredSpace
-- modified-fort: semi-hausdorff = false
public theorem certef9921ed5d646396 : ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_semiHausdorff
-- modified-fort: semiregular = false
public theorem certc7d0a0f26fa69cf1 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_semiregularSpace
-- modified-fort: strategically-rothberger = true
public theorem cert9175d8be717124e3 : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.CoverGames.modified
-- modified-fort: strongly-zero-dimensional = true
public theorem cert0ab93eca07989dd8 : TopologyByExample.StronglyZeroDimensionalSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.stronglyZeroDimensional
-- modified-fort: subparacompact = false
public theorem certc3ad358f49d06492 : ¬(TopologyByExample.SubparacompactSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_subparacompact
-- modified-fort: t1 = true
public theorem certd5251c33d8d2af6d : T1Space (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.t1Space
-- modified-fort: unique-sequential-limits = false
public theorem cert8f3e11b6d986e274 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.CantorDoubleLimits.fort
-- modified-fort: w-space = true
public theorem cert9c6cc0a545be494f : TopologyByExample.WSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.WSpace.modifiedFort
-- modified-fort: weight-at-most-c = true
public theorem cert608cc862320abb61 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.weightAtMostContinuum
-- Result modified-fort/injective-sequences-converge: Injective sequences converge to both new points
noncomputable example := @TopologyByExample.ModifiedFort.tendsto_infty_of_injective
assert_standard_axioms TopologyByExample.ModifiedFort.tendsto_infty_of_injective
-- Result modified-fort/no-disjoint-neighbourhoods: The new points have no disjoint neighbourhoods
noncomputable example := @TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem
assert_standard_axioms TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem
-- Result modified-fort/fort-subspace: Leaving out one new point gives the Fort space
noncomputable example := @TopologyByExample.ModifiedFort.exists_homeomorph_onePoint
assert_standard_axioms TopologyByExample.ModifiedFort.exists_homeomorph_onePoint
-- Condition nonempty of modified-fort
public theorem cert3ac49744e066f80c : Nonempty (TopologyByExample.ModifiedFort ℝ) :=
    inferInstance
-- multi-fan
noncomputable example : TopologicalSpace TopologyByExample.MultiFan := inferInstance
-- multi-fan: coherent = false
public theorem certa1c9ca2f802c80e7 : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MultiFan.not_coherentSpace
-- multi-fan: compact = true
public theorem certbd950957fd32ac8a : CompactSpace TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instCompactSpace
-- multi-fan: countable = true
public theorem certc45204261bf400ce : Countable TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.countable
-- multi-fan: extremally-disconnected = false
public theorem cert656e00cbd7bdd843 : ¬(ExtremallyDisconnected TopologyByExample.MultiFan) :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_not_extremallyDisconnected
-- multi-fan: finite-cantor-bendixson-rank = true
public theorem cert9f460bd77551d647 : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.finiteRank
-- multi-fan: first-countable = true
public theorem cert616f451a004a8304 : FirstCountableTopology TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instFirstCountableTopology
-- multi-fan: locally-compact = false
public theorem certbc4c496b7852427d : ¬(LocallyCompactSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MultiFan.not_locallyCompactSpace
-- multi-fan: scattered = true
public theorem certe9b768336c34cff1 : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_scatteredSpace
-- multi-fan: semiregular = false
public theorem cert3e6832b559671a09 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_not_semiregularSpace
-- multi-fan: t1 = true
public theorem certcd7400b686503e4a : T1Space TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instT1Space
-- nsv-gamma-n-compact-sigma-centred
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) := inferInstance
-- nsv-gamma-n-compact-sigma-centred: cardinality-at-most-c = true
public theorem cert369b7dccc83538c9 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) ≤ Cardinal.continuum :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.cardinalityAtMostContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: cardinality-less-than-c = true
public theorem cert77318e8e17f1accd (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nsvGammaNCompactSigmaCentred_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: compact = true
public theorem certb2b1db253f08504d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.compactSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: completely-normal = true
public theorem certfdafb91d89370809 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.completelyNormalSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: countable-tightness = false
public theorem cert26c50275693b5e5d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_countablyTightSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: hereditarily-paracompact = false
public theorem certb0b778c6d31378e4 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_hereditarilyParacompactSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: hereditarily-separable = false
public theorem certd55ef9c6f2123744 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_hereditarilySeparableSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: radial = true
public theorem cert0dfea174466ee2b2 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.RadialSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.radialSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: scattered = true
public theorem cert9cb9f49146e2ddda (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.ScatteredSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.scatteredSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: separable = true
public theorem cert1664b0382e5570e1 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.separableSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: t2 = true
public theorem certa9ba7fe993caf09d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.t2Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: weight-at-most-c = true
public theorem certd4b20cdec6aa14df (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.weightAtMostContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: zero-dimensional = true
public theorem cert206f0920cc00a846 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.zeroDimensionalSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- Condition nonempty of nsv-gamma-n-compact-sigma-centred
public theorem cert1be4026ee6eaf90c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.nonempty required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- Condition nontrivial of nsv-gamma-n-compact-sigma-centred
public theorem certec9c2bef4c1ac627 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.nontrivial required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- omega-one-tail-sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailSierpinskiCircle := inferInstance
-- omega-one-tail-sierpinski-circle: arc-connected = true
public theorem certdd62a4b4f23539b7 : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.arcConnectedSpace
-- omega-one-tail-sierpinski-circle: biconnected = false
public theorem cert31e8b02e9bec5827 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_biconnectedSpace
-- omega-one-tail-sierpinski-circle: cardinality-c = true
public theorem certc7bb581987739e25 : Cardinal.mk TopologyByExample.OmegaOneTailSierpinskiCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.card_c
-- omega-one-tail-sierpinski-circle: coherent = true
public theorem cert729fd0f0b5f0d847 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.coherent
-- omega-one-tail-sierpinski-circle: compact = false
public theorem cert3874aeedc07c3249 : ¬(CompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_compactSpace
-- omega-one-tail-sierpinski-circle: completely-normal = true
public theorem certe79d5f7b53e0f7da : CompletelyNormalSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.completelyNormalSpace
-- omega-one-tail-sierpinski-circle: contractible = true
public theorem certff0c557f0bc43fe6 : ContractibleSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-sierpinski-circle: countably-compact = true
public theorem certd14d25526d10da23 : CountablyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.countablyCompactSpace
-- omega-one-tail-sierpinski-circle: extremally-disconnected = false
public theorem cert23be5076f8bd282d : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.not_extremallyDisconnected
-- omega-one-tail-sierpinski-circle: finitely-many-orbits = false
public theorem cert315ec42e98c370f0 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-sierpinski-circle: first-countable = true
public theorem certad58d96ec24bbd23 : FirstCountableTopology TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.firstCountable
-- omega-one-tail-sierpinski-circle: h-space = true
public theorem cert556ff88a2fbcfbf8 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-sierpinski-circle: has-countable-dispersion-set = false
public theorem cert6e6d0801dd98c98e : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-sierpinski-circle: homeomorphism-fixed-point-property = true
public theorem certc2e124389cffde75 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-sierpinski-circle: locally-arc-connected = false
public theorem certc87a4bca065382ed : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_locallyArcConnectedSpace
-- omega-one-tail-sierpinski-circle: locally-compact = true
public theorem cert523635d34bd8081a : LocallyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.locallyCompact
-- omega-one-tail-sierpinski-circle: locally-path-connected = true
public theorem certe911e80f28b5653e : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.locallyPathConnectedSpace
-- omega-one-tail-sierpinski-circle: locally-relatively-compact = false
public theorem cert0fe3ff1691cde83f : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-sierpinski-circle: omega-bounded = false
public theorem cert5398581fcd7e17a6 : ¬(∀ s : Set TopologyByExample.OmegaOneTailSierpinskiCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-sierpinski-circle: second-category = true
public theorem cert0584352324fba116 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.secondCategory
-- omega-one-tail-sierpinski-circle: semiregular = false
public theorem cert1347cb2e32f7dc41 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-sierpinski-circle: separable = true
public theorem certbc86fa6d84948d6f : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.separable
-- omega-one-tail-sierpinski-circle: sequentially-compact = true
public theorem cert075c68e38ba25950 : SeqCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-sierpinski-circle: t0 = true
public theorem cert39d259fb6c021b4c : T0Space TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.t0Space
-- omega-one-tail-sierpinski-circle: ultraconnected = true
public theorem certbb745889db32cea8 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.ultraconnectedSpace
-- omega-one-tail-sierpinski-circle: weakly-locally-compact = true
public theorem certf9fb6181baeffee0 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-sierpinski-circle: weight-at-most-c = true
public theorem certfb90348fcbc01e25 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_sierpinskiCircle.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-sierpinski-circle: hereditarily-separable = true
public theorem cert7cc492ecc4a81a79 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_sierpinskiCircle (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-sierpinski-circle
public theorem certe472594ce03cd10b : Nonempty TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.nonempty
-- Condition nontrivial of omega-one-tail-sierpinski-circle
public theorem cert321955859e7e6cf2 : Nontrivial TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.nontrivial
-- opc-two-left-ray-omega-one
noncomputable example : TopologicalSpace (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) := inferInstance
-- opc-two-left-ray-omega-one: ultraconnected = true
public theorem certfad0c411d46acfeb : TopologyByExample.UltraconnectedSpace (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) :=
    TopologyByExample.CoreOnePointTransfers.ultraconnectedSpace_onePoint_two_leftRay
-- Condition nonempty of opc-two-left-ray-omega-one
public theorem certa4d40d81e0ae31fb : Nonempty (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) :=
    inferInstance
-- pseudocircle
noncomputable example : TopologicalSpace TopologyByExample.Pseudocircle := inferInstance
-- pseudocircle: alexandrov = true
public theorem certf5145d1a7ae8cb21 : AlexandrovDiscrete TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: at-least-four-points = true
public theorem cert9eb389bec59b65b4 : 4 ≤ Cardinal.mk TopologyByExample.Pseudocircle :=
    TopologyByExample.SmallCardinalities.four_of_card (X := TopologyByExample.Pseudocircle) (by decide)
-- pseudocircle: biconnected = false
public theorem certd6ac9cbd8cee0cc7 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_biconnected
-- pseudocircle: connected = true
public theorem cert94177f070fcf8afc : PreconnectedSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.preconnectedSpace
-- pseudocircle: finite = true
public theorem cert7b13d162055fd07e : Finite TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: fixed-point-property = false
public theorem certff90d8ed0d03661d : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_fixedPointProperty
-- pseudocircle: has-cut-point = false
public theorem cert7ae5b3dc8c5a22fe : ¬(TopologyByExample.HasCutPoint TopologyByExample.Pseudocircle) :=
    TopologyByExample.CutMore.pseudo
-- pseudocircle: hyperconnected = false
public theorem certaa2f5a3950d224ae : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_preirreducibleSpace
-- pseudocircle: normal = false
public theorem cert9c32e740e5befdfb : ¬(NormalSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_normalSpace
-- pseudocircle: semiregular = false
public theorem cert38ad1c6f209133e0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_semiregularSpace
-- pseudocircle: simply-connected = false
public theorem cert598f5a384b0b9c42 : ¬(SimplyConnectedSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.HomotopyMore.pseudo
-- pseudocircle: t0 = true
public theorem cert784f4326330a2c3a : T0Space TopologyByExample.Pseudocircle :=
    inferInstance
-- Result pseudocircle/quotient-of-circle: A quotient of the circle
noncomputable example := @TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
assert_standard_axioms TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
-- Condition nonempty of pseudocircle
public theorem certf0712acad64961e5 : Nonempty TopologyByExample.Pseudocircle :=
    inferInstance
-- punctured-knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.PuncturedKnasterKuratowskiFan := inferInstance
-- punctured-knaster-kuratowski-fan: baire = true
public theorem cert7dcfb530c75d60a0 : BaireSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.baireSpace
-- punctured-knaster-kuratowski-fan: cardinality-c = true
public theorem cert066985c35958b5eb : Cardinal.mk TopologyByExample.PuncturedKnasterKuratowskiFan = Cardinal.continuum :=
    TopologyByExample.FanCardinality.punctured
-- punctured-knaster-kuratowski-fan: completely-metrizable = false
public theorem cert4e6da1b0c60a03ad : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_isCompletelyMetrizableSpace
-- punctured-knaster-kuratowski-fan: embeddable-in-euclidean-space = true
public theorem certd97620668981ac92 : TopologyByExample.EuclideanEmbeddable TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.EuclideanEmbeddable.planar
-- punctured-knaster-kuratowski-fan: has-isolated-point = false
public theorem certf49e67ea63e601fb : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.IsolatedMore.fan
-- punctured-knaster-kuratowski-fan: metrizable = true
public theorem cert2bf80e80a8a76510 : TopologicalSpace.MetrizableSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- punctured-knaster-kuratowski-fan: second-countable = true
public theorem certc4f8e1f28e722f48 : SecondCountableTopology TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- punctured-knaster-kuratowski-fan: sigma-compact = false
public theorem cert9918bd2ad81bf602 : ¬(SigmaCompactSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_sigmaCompactSpace
-- punctured-knaster-kuratowski-fan: totally-disconnected = true
public theorem certd1ed3875f191ae66 : TotallyDisconnectedSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.totallyDisconnectedSpace
-- punctured-knaster-kuratowski-fan: totally-separated = false
public theorem cert1d19380163c254c2 : ¬(TotallySeparatedSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_totallySeparatedSpace
-- Result punctured-knaster-kuratowski-fan/quasi-components: Open and closed sets contain whole segments
noncomputable example := @TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
assert_standard_axioms TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
-- Condition nonempty of punctured-knaster-kuratowski-fan
public theorem cert689f05272b52cc2c : Nonempty TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- real-projective-plane-stick
noncomputable example : TopologicalSpace TopologyByExample.RP2Stick := inferInstance
-- real-projective-plane-stick: abelian-fundamental-group = true
public theorem certe2a7321459e608bf : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.abelian
-- real-projective-plane-stick: compact = true
public theorem cert36849a2b10272e69 : CompactSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.compact
-- real-projective-plane-stick: connected = true
public theorem cert9fdb08539de66b29 : PreconnectedSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.connected
-- real-projective-plane-stick: cw-complex = true
public theorem cert7416a2a639d88df1 : TopologyByExample.CWComplexSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.cw
-- real-projective-plane-stick: dim-at-most-one = false
public theorem cert0d227dc3e43ef569 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.dimension
-- real-projective-plane-stick: finite-fundamental-group = true
public theorem certe35c34c8e5f1020a : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.finite
-- real-projective-plane-stick: finitely-many-orbits = true
public theorem cert238675733a7dfb53 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.finitelyManyOrbits
-- real-projective-plane-stick: fixed-point-property = true
public theorem cert578f53e095f18c21 : TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.fpp
-- real-projective-plane-stick: h-space = false
public theorem cert463e9f4ecad6be4c : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.noHSpace
-- real-projective-plane-stick: homogeneous = false
public theorem cert8727d362b2b82371 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.nonhomogeneous
-- real-projective-plane-stick: rationally-acyclic = true
public theorem cert7232be65128a0f0d : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.rational
-- real-projective-plane-stick: simply-connected = false
public theorem cert4a49076e52efcaaa : ¬(SimplyConnectedSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.notSimply
-- Condition nonempty of real-projective-plane-stick
public theorem cert4bfee8279cb50d00 : Nonempty TopologyByExample.RP2Stick :=
    inferInstance
-- real-projective-three-space
noncomputable example : TopologicalSpace TopologyByExample.RealProjectiveThreeSpace := inferInstance
-- real-projective-three-space: admits-topological-group-structure = true
public theorem certa258c6f3cf5c7b7c : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
-- real-projective-three-space: aspherical = false
public theorem cert9b9b0c82585e8205 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_aspherical
-- real-projective-three-space: compact = true
public theorem cert5c623d20d277a5b6 : CompactSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
-- real-projective-three-space: cw-complex = true
public theorem certdf0b3fda96cd8fd2 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
-- real-projective-three-space: dim-at-most-one = false
public theorem cert71bba45e0a79dd7d : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
-- real-projective-three-space: euler-characteristic-zero = true
public theorem cert51d75b4ff02d90e1 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
-- real-projective-three-space: finite-fundamental-group = true
public theorem certd22a32dbe7740ef7 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_finiteFundamentalGroup
-- real-projective-three-space: finitely-generated-homology = true
public theorem cert818dc76ff9011d48 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_finitelyGeneratedHomology
-- real-projective-three-space: homeomorphism-fixed-point-property = false
public theorem certc19c95cdaa253e0b : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
-- real-projective-three-space: path-connected = true
public theorem cert1683b021c3ad31e0 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.CWManifolds.realProjectiveThreeSpace_pathConnectedSpace)
-- real-projective-three-space: strongly-locally-homogeneous = true
public theorem cert96b56989717bdeb8 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_stronglyLocallyHomogeneous
-- real-projective-three-space: torsion-free-fundamental-group = false
public theorem certced6df23febf1c64 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
-- real-projective-three-space: torsion-free-homology = false
public theorem cert1d25f949891aa152 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeHomology
-- real-projective-three-space: trivial-first-homology = false
public theorem cert6cedf0500e67ea4c : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_trivialFirstHomology
-- Condition nonempty of real-projective-three-space
public theorem cert05ddba4aecd52e23 : Nonempty TopologyByExample.RealProjectiveThreeSpace :=
    inferInstance
-- real-projective-three-space-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WRP3 := inferInstance
-- real-projective-three-space-oscillating-wedge: abelian-fundamental-group = true
public theorem cert8288f9fdc1de8037 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.abelian
-- real-projective-three-space-oscillating-wedge: compact = true
public theorem certd51d044a9bb7ced9 : CompactSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.compact
-- real-projective-three-space-oscillating-wedge: connected = true
public theorem cert1759f65b15d0522f : PreconnectedSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.connected
-- real-projective-three-space-oscillating-wedge: cw-complex = true
public theorem cert10bb4d1f77d1d9d6 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.cw
-- real-projective-three-space-oscillating-wedge: euler-characteristic-zero = true
public theorem cert74f6b6a38513dcdc : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.euler
-- real-projective-three-space-oscillating-wedge: finite-fundamental-group = true
public theorem cert958504d8f7c6561d : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.finite
-- real-projective-three-space-oscillating-wedge: finitely-many-orbits = false
public theorem cert6a1e7c1b76dfd8e3 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.orbits
-- real-projective-three-space-oscillating-wedge: fixed-point-property = false
public theorem certc93213bd568f8c55 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.fpp
-- real-projective-three-space-oscillating-wedge: h-space = true
public theorem certe2c537b01477f923 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.hspace
-- real-projective-three-space-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert40660f63c335b301 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.hfpp
-- real-projective-three-space-oscillating-wedge: simply-connected = false
public theorem cert4b10f52dabc3812e : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.simply
-- Condition nonempty of real-projective-three-space-oscillating-wedge
public theorem certac7fd392b939cf28 : Nonempty TopologyByExample.Wild.WRP3 :=
    inferInstance
-- seq-compact-tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew := inferInstance
-- seq-compact-tychonoff-corkscrew: cardinality-at-most-2-to-c = true
public theorem cert23eb664d76c3b4d3 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_cardLeTwoPowC
-- Case 1 of seq-compact-tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
public theorem cert831152475e75fe8c : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 2 of seq-compact-tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
public theorem cert24a30151f7fb4893 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 1 of seq-compact-tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certd9bf755ee157f1c6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 2 of seq-compact-tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert276304b1af2d6e9f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- seq-compact-tychonoff-corkscrew: compact-open-homeo-group = false
public theorem certb0e7e87491883012 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp6009.not_compactOpenHomeoGroup
-- seq-compact-tychonoff-corkscrew: completely-regular = false
public theorem certe159fe6c6f95528d : ¬(CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_completelyRegular
-- seq-compact-tychonoff-corkscrew: countable-chain-condition = false
public theorem cert0691f0e84e34d1dc : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_not_ccc
-- seq-compact-tychonoff-corkscrew: countable-tightness = false
public theorem certb67e3046397c70b0 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_not_countablyTight
-- seq-compact-tychonoff-corkscrew: first-countable = false
public theorem cert9051bf3c5180ba88 : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_firstCountable
-- seq-compact-tychonoff-corkscrew: functionally-hausdorff = false
public theorem cert0b87d0c4fb35823c : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.CorkscrewFunctions.seq_not_functionallyHausdorff
-- seq-compact-tychonoff-corkscrew: regular = true
public theorem cert566e77bead77c6a6 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_regular
-- seq-compact-tychonoff-corkscrew: scattered = true
public theorem certa3e12369702d3226 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblems.Solutions.TbeOp6009.scatteredSpace
-- seq-compact-tychonoff-corkscrew: sequentially-compact = true
public theorem certa9614fffba3a1d02 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_seqCompact
-- seq-compact-tychonoff-corkscrew: t1 = true
public theorem cert94e49dabb4a3f600 : T1Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    inferInstance
-- Condition nonempty of seq-compact-tychonoff-corkscrew
public theorem cert9a97c7bd2a8a9c28 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_completelyRegular)
-- t1-core-compact-non-locally-compact
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
-- t1-core-compact-non-locally-compact: baire = false
public theorem cert7e1fd2c817a74f7c : ¬(BaireSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_baireSpace
-- t1-core-compact-non-locally-compact: cardinality-c = true
public theorem cert91718cfad7a12db0 : Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.t1CoreCompact_cardinality_c
-- t1-core-compact-non-locally-compact: coherent = false
public theorem certb1af336fc8503223 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_coherentSpace
-- t1-core-compact-non-locally-compact: compact = false
public theorem cert0b355e4379a05ef3 : ¬(CompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_compactSpace
-- t1-core-compact-non-locally-compact: core-compact = true
public theorem cert7df3908e33cd8b48 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    inferInstance
-- t1-core-compact-non-locally-compact: countable = false
public theorem certc879e089a4adc4d2 : ¬(Countable TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_countable
-- t1-core-compact-non-locally-compact: first-countable = false
public theorem cert61776d2eaa64a7c6 : ¬(FirstCountableTopology TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_firstCountableTopology
-- t1-core-compact-non-locally-compact: locally-compact = false
public theorem cert82eca825b92e0955 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
-- t1-core-compact-non-locally-compact: paracompact = false
public theorem certeb6ea43256c1e9ad : ¬(ParacompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_paracompactSpace
-- t1-core-compact-non-locally-compact: t1 = true
public theorem certb93fd096e128d2a0 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    inferInstance
-- Condition nonempty of t1-core-compact-non-locally-compact
public theorem cert85c0cb6f5d772cd7 : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    by nonempty_of_literal (TopologyByExample.CopiesCoherence.not_compactSpace)
-- tangora-connected-space
noncomputable example : TopologicalSpace TopologyByExample.Tangora := inferInstance
-- tangora-connected-space: biconnected = false
public theorem certdb18b2ef78496232 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_biconnectedSpace
-- tangora-connected-space: cardinality-c = true
public theorem cert55329fa4f79e1887 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum :=
    TopologyByExample.Tangora.cardinality
-- tangora-connected-space: closed-discrete-continuum = true
public theorem cert07d12cf2653dc2e7 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.Tangora.exists_closed_discrete_continuum_le
-- tangora-connected-space: connected = true
public theorem certef8fc230c4a2c6c2 : PreconnectedSpace TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: countably-metacompact = true
public theorem cert55e02aa6d5861fb7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Tangora :=
    TopologyByExample.Tangora.countablyMetacompactSpace
-- tangora-connected-space: first-countable = true
public theorem certde904d2d215ee757 : FirstCountableTopology TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: has-countable-dispersion-set = true
public theorem cert6143f71c3aeefce9 : TopologyByExample.HasCountableDispersionSet TopologyByExample.Tangora :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.tangora_hasCountableDispersionSet
-- tangora-connected-space: homeomorphism-fixed-point-property = false
public theorem cert2d896c150c5ee8df : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_homeomorphismFixedPointProperty
-- tangora-connected-space: locally-connected = false
public theorem cert2b44bae062097b24 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_locallyConnectedSpace
-- tangora-connected-space: pseudocompact = false
public theorem certc7a309dc892de5fd : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_pseudocompactSpace
-- tangora-connected-space: second-category = false
public theorem cert8585571da9b9a503 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) :=
    TopologyByExample.Tangora.not_secondCategory
-- tangora-connected-space: semiregular = false
public theorem cert9ec56e863733f359 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_semiregularSpace
-- tangora-connected-space: separable = true
public theorem cert40c81e07ce513e97 : TopologicalSpace.SeparableSpace TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: submetrizable = true
public theorem cert9cb6d5445896a83d : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora :=
    TopologyByExample.Tangora.submetrizableSpace
-- tangora-connected-space: totally-path-disconnected = true
public theorem cert205b05acfb25d2e9 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora :=
    TopologyByExample.Tangora.totallyPathDisconnectedSpace
-- Result tangora-connected-space/euclidean-open-intervals: Connected Euclidean open sets
noncomputable example := @TopologyByExample.Tangora.isPreconnected_preimage
assert_standard_axioms TopologyByExample.Tangora.isPreconnected_preimage
-- Result tangora-connected-space/closed-cover: A cover by two closed totally disconnected sets
noncomputable example := @TopologyByExample.Tangora.closed_totallyDisconnected_cover
assert_standard_axioms TopologyByExample.Tangora.closed_totallyDisconnected_cover
-- Result tangora-connected-space/compact-subsets: Countability of compact subsets
noncomputable example := @TopologyByExample.Tangora.countable_of_isCompact
assert_standard_axioms TopologyByExample.Tangora.countable_of_isCompact
-- Condition nonempty of tangora-connected-space
public theorem certd9f2850e29fdea73 : Nonempty TopologyByExample.Tangora :=
    inferInstance
-- Condition nontrivial of tangora-connected-space
public theorem cert25c39b177a6d261e : Nontrivial TopologyByExample.Tangora :=
    inferInstance
-- theta-cylinder-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTheta := inferInstance
-- theta-cylinder-paired-cylinders: abelian-fundamental-group = false
public theorem cert65c53b065dbde565 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.abelian
-- theta-cylinder-paired-cylinders: aspherical = true
public theorem certfb3c95e486bc8816 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.asph
-- theta-cylinder-paired-cylinders: compact = true
public theorem cert6a441b9c88c28110 : CompactSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.compact
-- theta-cylinder-paired-cylinders: connected = true
public theorem cert73d1d5cf1687b044 : PreconnectedSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.connected
-- theta-cylinder-paired-cylinders: cw-complex = true
public theorem cert52a6d6beb4eaa92a : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.cw
-- theta-cylinder-paired-cylinders: euler-characteristic-zero = false
public theorem certa596b299c4c1e21b : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.euler
-- theta-cylinder-paired-cylinders: finitely-many-orbits = false
public theorem cert1b333cbb21a00b8a : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.orbits
-- theta-cylinder-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem certc6d353497ccf6022 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.hfpp
-- theta-cylinder-paired-cylinders: torsion-free-fundamental-group = true
public theorem cert65475dcfb5ec2d56 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.torsion
-- theta-cylinder-paired-cylinders: torsion-free-homology = true
public theorem cert97d043637f4643a6 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.hom
-- theta-cylinder-paired-cylinders: trivial-first-homology = false
public theorem cert82d1c6a6ce24bae9 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.first
-- Condition nonempty of theta-cylinder-paired-cylinders
public theorem certae2260bff9399d0b : Nonempty TopologyByExample.Wild.PTheta :=
    inferInstance
-- two-closed-intervals
noncomputable example : TopologicalSpace (unitInterval ⊕ unitInterval) := inferInstance
-- two-closed-intervals: countable-dense-homogeneous = false
public theorem cert6d751aeeb9d9890b : ¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
-- Result two-closed-intervals/closure-interior: The corresponding closure–complement subset is a finite interval sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.closureInteriorHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.closureInteriorHomeomorph
-- ultrafilter-corkscrew-tree-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeRudin := inferInstance
-- ultrafilter-corkscrew-tree-rudin: biconnected = true
public theorem cert0cb7babb5baf8565 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem certb8e54b823b71c272 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem certb8defd0096060719 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert012e33ad1f774d2d : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert7ae3ff881ada7da1 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_continuum
-- ultrafilter-corkscrew-tree-rudin: cardinality-less-than-c = false
public theorem cert0d8e4213acbd9354 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-rudin: countable-chain-condition = false
public theorem cert7c70fb8b40053250 : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_ccc
-- ultrafilter-corkscrew-tree-rudin: countable-tightness = false
public theorem cert941e25689d34bfb4 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-rudin: countably-metacompact = false
public theorem certeb3faff9ea839131 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-rudin: has-countable-dispersion-set = true
public theorem cert5361c5ce7bf4ecd2 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-rudin: has-dispersion-point = false
public theorem cert7b1a182f2d919c0c : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-rudin: homeomorphism-fixed-point-property = true
public theorem cert0a081f5600178358 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-rudin: regular = true
public theorem cert9d14ef5fcd719484 : RegularSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.regularSpace
-- ultrafilter-corkscrew-tree-rudin: second-category = false
public theorem certd02ddd8c8610c057 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-rudin: sequentially-discrete = false
public theorem cert9df0f57d21d42cad : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-rudin: strongly-connected = true
public theorem certce93a368e85ceccb : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-rudin: subsingleton = false
public theorem cert2d50ed589ddc6fb4 : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-rudin: t1 = true
public theorem cert34cbe3b5dcf99f8e : T1Space TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.t1Space
-- Condition nonempty of ultrafilter-corkscrew-tree-rudin
public theorem certa742aa5eb43bae1f : Nonempty TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-rudin
public theorem certb6d85a26ac6ec22e : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    inferInstance
-- van-douwen-space
noncomputable example : TopologicalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
-- van-douwen-space: biconnected = false
public theorem certe546f53656cc21fe : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
    TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
-- van-douwen-space: compact = true
public theorem cert99de0002afea86e1 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: countable = true
public theorem certf41c5e0e7c0e67c3 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: first-countable = false
public theorem cert350ef84fa22980c4 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
    TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
-- van-douwen-space: frechet-urysohn = true
public theorem certa5a381d65a9b7b2e : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: hyperconnected = true
public theorem cert13ad0b2497181e28 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: kc-space = true
public theorem cert275bd9462ddc0a6c : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
-- van-douwen-space: t1 = true
public theorem certec9f39082ac29536 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- Result van-douwen-space/convergent-members: Convergence along almost-disjoint family members
noncomputable example := @TopologyByExample.VanDouwen.tendsto_member
assert_standard_axioms TopologyByExample.VanDouwen.tendsto_member
-- Result van-douwen-space/unique-sequential-limits: Unique sequential limits
noncomputable example := @TopologyByExample.VanDouwen.unique_sequential_limits
assert_standard_axioms TopologyByExample.VanDouwen.unique_sequential_limits
-- Condition nonempty of van-douwen-space
public theorem cert500ce8a5ec5db347 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- Condition nontrivial of van-douwen-space
public theorem certe5aad7dec0450892 : Nontrivial (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces14
