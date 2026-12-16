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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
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
public import TopologyByExample.Spaces.CircleHalfPlaneClusterSequence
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
public import TopologyByExample.Spaces.EvaluationGlue
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.HewittBands
public import TopologyByExample.Spaces.HewittBiconnected
public import TopologyByExample.Spaces.HewittCompactSets
public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittOpenSets
public import TopologyByExample.Spaces.HilbertSpaceCountableComplement
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongOrderBounds
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.LuzinLevels
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PairedLuzin
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
public import TopologyByExample.Spaces.StationaryLimits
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
public import TopologyByExample.Theorems.FiniteCovers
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
public import TopologyByExample.Theorems.LocalHomotopy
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
public import TopologyByExample.Theorems.WeakSphere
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

namespace TopologyByExample.Generated.ContentCheck.Spaces14

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-square
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffSquare := inferInstance
-- alexandroff-square: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.injectivelyPathConnectedSpace
-- alexandroff-square: cardinality-c = true
example : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
-- alexandroff-square: compact = true
example : CompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.compactSpace
-- alexandroff-square: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
-- alexandroff-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffSquare.not_countableChainCondition
-- alexandroff-square: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
-- alexandroff-square: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_firstCountableTopology
-- alexandroff-square: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.alexandroffSquare_not_hasCountableDispersionSet
-- alexandroff-square: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_homogeneous
-- alexandroff-square: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
-- alexandroff-square: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.seqCompactSpace
-- alexandroff-square: t2 = true
example : T2Space TopologyByExample.AlexandroffSquare :=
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
example : Nonempty TopologyByExample.AlexandroffSquare :=
    inferInstance
-- attached-knaster-omega-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.AttachedKnasterOmegaOneBouquet := inferInstance
-- attached-knaster-omega-one-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.AttachedKnasterOmegaOneBouquet = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.cardinality_c
-- attached-knaster-omega-one-bouquet: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.coherentSpace
-- attached-knaster-omega-one-bouquet: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.completelyNormalSpace
-- attached-knaster-omega-one-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AttachedKnasterOmegaOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_ccc
-- attached-knaster-omega-one-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.countablyMetacompactSpace
-- attached-knaster-omega-one-bouquet: first-countable = true
example : FirstCountableTopology TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.firstCountableTopology
-- attached-knaster-omega-one-bouquet: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_fullyT4Space
-- attached-knaster-omega-one-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.hasDispersionPoint
-- attached-knaster-omega-one-bouquet: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.AttachedKnasterOmegaOneBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_limitPointCompact
-- attached-knaster-omega-one-bouquet: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_locallyConnectedSpace
-- attached-knaster-omega-one-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_metacompactSpace
-- attached-knaster-omega-one-bouquet: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_paracompactSpace
-- attached-knaster-omega-one-bouquet: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_pathPreconnectedSpace
-- attached-knaster-omega-one-bouquet: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_scatteredSpace
-- attached-knaster-omega-one-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.secondCategory
-- attached-knaster-omega-one-bouquet: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.semiregularSpace
-- attached-knaster-omega-one-bouquet: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_sigmaLocallyFiniteBase
-- attached-knaster-omega-one-bouquet: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_stronglyConnectedSpace
-- attached-knaster-omega-one-bouquet: t0 = true
example : T0Space TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.t0Space
-- attached-knaster-omega-one-bouquet: t1 = false
example : ¬(T1Space TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.not_t1Space
-- attached-knaster-omega-one-bouquet: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneBouquetClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-knaster-omega-one-bouquet
example : Nonempty TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.nonempty
-- Condition nontrivial of attached-knaster-omega-one-bouquet
example : Nontrivial TopologyByExample.AttachedKnasterOmegaOneBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneBouquet.nontrivial
-- bell-ladder-bounded-space
noncomputable example : TopologicalSpace TopologyByExample.BellLadder.BoundedSpace := inferInstance
-- bell-ladder-bounded-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.BellLadder.BoundedSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster10.bellLadder_card_eq_continuum
-- bell-ladder-bounded-space: compact = false
example : ¬(CompactSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_compactSpace
-- bell-ladder-bounded-space: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.BellLadder.BoundedSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.BellLadder.countableChainCondition
-- bell-ladder-bounded-space: countably-compact = true
example : CountablyCompactSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instCountablyCompactSpace
-- bell-ladder-bounded-space: first-countable = true
example : FirstCountableTopology TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instFirstCountableTopology
-- bell-ladder-bounded-space: normal = true
example : NormalSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instNormalSpace
-- bell-ladder-bounded-space: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_perfectlyNormalSpace
-- bell-ladder-bounded-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.BellLadder.not_separableSpace
-- bell-ladder-bounded-space: t2 = true
example : T2Space TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.instT2Space
-- bell-ladder-bounded-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.BellLadder.BoundedSpace) :=
    TopologyByExample.MediumCluster10.bellLadder_not_weaklyLocallyCompactSpace
-- bell-ladder-bounded-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.BellLadder.BoundedSpace :=
    TopologyByExample.BellLadder.zeroDimensionalSpace
-- Condition nonempty of bell-ladder-bounded-space
example : Nonempty TopologyByExample.BellLadder.BoundedSpace :=
    inferInstance
-- bernstein-connected-set
noncomputable example : TopologicalSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
-- bernstein-connected-set: cardinality-c = true
example : Cardinal.mk TopologyByExample.BernsteinPlane.carrier = Cardinal.continuum :=
    TopologyByExample.BernsteinPlane.cardinal_carrier
-- bernstein-connected-set: connected = true
example : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.BernsteinPlane.carrier :=
    TopologyByExample.EuclideanEmbeddable.planar
-- bernstein-connected-set: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinPlane.carrier) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
-- bernstein-connected-set: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier :=
    TopologyByExample.BernsteinPlane.locallyConnectedSpace
-- bernstein-connected-set: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) :=
    TopologyByExample.BernsteinPlane.not_secondCategory
-- bernstein-connected-set: second-countable = true
example : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bernstein-connected-set: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
    TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
-- bernstein-connected-set: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier :=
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
example : Nonempty TopologyByExample.BernsteinPlane.carrier :=
    inferInstance
-- bridge-tree-ordinal
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.OrdinalSeed := inferInstance
-- bridge-tree-ordinal: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_baireSpace
-- bridge-tree-ordinal: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.biconnectedSpace
-- bridge-tree-ordinal: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.OrdinalSeed = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.treeCard
-- bridge-tree-ordinal: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.OrdinalSeed, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-ordinal: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.completelyNormalSpace
-- bridge-tree-ordinal: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.OrdinalSeed), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-ordinal: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.tight_of_first
-- bridge-tree-ordinal: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.countablyMetacompactSpace
-- bridge-tree-ordinal: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_firstCountableTopology
-- bridge-tree-ordinal: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_fullyT4Space
-- bridge-tree-ordinal: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-ordinal: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_hasDispersionPoint
-- bridge-tree-ordinal: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-ordinal: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-ordinal: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_homogeneousSpace
-- bridge-tree-ordinal: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_metacompactSpace
-- bridge-tree-ordinal: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_paracompactSpace
-- bridge-tree-ordinal: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_perfectlyNormalSpace
-- bridge-tree-ordinal: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.OrdinalSeed)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-ordinal: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_separableSpace
-- bridge-tree-ordinal: sequential = false
example : ¬(SequentialSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-ordinal: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.OrdinalSeed) :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.not_sequentiallyDiscreteSpace
-- bridge-tree-ordinal: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.OrdinalSeed :=
    TopologyByExample.BridgeProfiles.OrdinalSeed.t2Space
-- Condition nonempty of bridge-tree-ordinal
example : Nonempty TopologyByExample.BridgeProfiles.OrdinalSeed :=
    inferInstance
-- Condition nontrivial of bridge-tree-ordinal
example : Nontrivial TopologyByExample.BridgeProfiles.OrdinalSeed :=
    inferInstance
-- circle-half-plane-cluster-sequence
noncomputable example : TopologicalSpace TopologyByExample.CircleHalfPlaneCluster.Space := inferInstance
-- circle-half-plane-cluster-sequence: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleHalfPlaneCluster.Space :=
    TopologyByExample.CircleHalfPlaneCluster.Space.embeddedArcConnected
-- circle-half-plane-cluster-sequence: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_firstCountableTopology
-- circle-half-plane-cluster-sequence: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_homogeneousSpace
-- circle-half-plane-cluster-sequence: k2-hausdorff = false
example : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_kTwoHausdorff
-- circle-half-plane-cluster-sequence: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_locallyHausdorffSpace
-- circle-half-plane-cluster-sequence: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.CircleHalfPlaneCluster.Space :=
    TopologyByExample.CircleHalfPlaneCluster.Space.semiregularSpace
-- circle-half-plane-cluster-sequence: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_soberSpace
-- circle-half-plane-cluster-sequence: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_trivialFirstHomologySpace
-- circle-half-plane-cluster-sequence: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.CircleHalfPlaneCluster.Space) :=
    TopologyByExample.CircleHalfPlaneCluster.Space.not_weakHausdorffSpace
-- Condition nonempty of circle-half-plane-cluster-sequence
example : Nonempty TopologyByExample.CircleHalfPlaneCluster.Space :=
    inferInstance
-- complete-metric-biconnected-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) := inferInstance
-- complete-metric-biconnected-space: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.biconnectedSpace required_pos_ch
-- complete-metric-biconnected-space: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.completeMetricBiconnected_cardinalityContinuum required_pos_ch
-- complete-metric-biconnected-space: completely-metrizable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.isCompletelyMetrizableSpace required_pos_ch
-- complete-metric-biconnected-space: embeddable-in-real-line = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_not_embeddableInRealLine required_pos_ch
-- complete-metric-biconnected-space: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.Conj5Complete.hasCountableDispersionSet required_pos_ch
-- complete-metric-biconnected-space: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.CompleteMetricBiconnected.not_hasDispersionPoint required_pos_ch
-- complete-metric-biconnected-space: homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.LiphamSpaces.completeMetricBiconnected_not_homogeneous required_pos_ch
-- complete-metric-biconnected-space: nowhere-locally-compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_nowhereLocallyCompact required_pos_ch
-- complete-metric-biconnected-space: rigid = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.RigidSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.PolishSpaces.completeMetricBiconnected_not_rigid required_pos_ch
-- complete-metric-biconnected-space: separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch)) :=
    TopologyByExample.CompleteMetricBiconnected.not_separableSpace required_pos_ch
-- Result complete-metric-biconnected-space/separable-subspaces: Every separable subspace is totally disconnected
noncomputable example := @TopologyByExample.Conj5Complete.isTotallyDisconnected_of_isSeparable
assert_standard_axioms TopologyByExample.Conj5Complete.isTotallyDisconnected_of_isSeparable
-- Result complete-metric-biconnected-space/finite-complements: Every finite complement is connected
noncomputable example := @TopologyByExample.Conj5Complete.isConnected_compl_finite
assert_standard_axioms TopologyByExample.Conj5Complete.isConnected_compl_finite
-- Condition nonempty of complete-metric-biconnected-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.nonempty required_pos_ch
-- Condition nontrivial of complete-metric-biconnected-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CompleteMetricBiconnected.Space required_pos_ch) :=
    TopologyByExample.CompleteMetricBiconnected.nontrivial required_pos_ch
-- cone-dihedral-space
noncomputable example : TopologicalSpace TopologyByExample.ConeDihedral.Pt := inferInstance
-- cone-dihedral-space: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_abelianHomeomorphismGroup
-- cone-dihedral-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_compactOpenHomeoGroup
-- cone-dihedral-space: compact = true
example : CompactSpace TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_countableDenseHomogeneousSpace
-- cone-dihedral-space: countable-homeomorphism-group = true
example : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: t1 = true
example : T1Space TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- cone-dihedral-space: t2 = false
example : ¬(T2Space TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_t2Space
-- cone-dihedral-space: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ConeDihedral.Pt) :=
    TopologyByExample.ConeDihedral.not_torsionHomeomorphismGroup
-- cone-dihedral-space: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- Condition nonempty of cone-dihedral-space
example : Nonempty TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- Condition nontrivial of cone-dihedral-space
example : Nontrivial TopologyByExample.ConeDihedral.Pt :=
    inferInstance
-- corkscrew-dispersion-tree-rudin
noncomputable example : TopologicalSpace TopologyByExample.CorkscrewDispersionTreeRudin := inferInstance
-- corkscrew-dispersion-tree-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeRudin < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_card_lt_continuum
-- corkscrew-dispersion-tree-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CorkscrewDispersionTreeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_ccc
-- corkscrew-dispersion-tree-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_countablyTightSpace
-- corkscrew-dispersion-tree-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.CorkscrewDispersionTreeRudin.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-rudin: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.hasDispersionPoint
-- corkscrew-dispersion-tree-rudin: regular = true
example : RegularSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.regularSpace
-- corkscrew-dispersion-tree-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CorkscrewDispersionTreeRudin)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_secondCategory
-- corkscrew-dispersion-tree-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.cdtRudin_not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.stronglyConnectedSpace
-- corkscrew-dispersion-tree-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeRudin) :=
    TopologyByExample.CorkscrewDispersionTreeRudin.not_subsingleton
-- corkscrew-dispersion-tree-rudin: t1 = true
example : T1Space TopologyByExample.CorkscrewDispersionTreeRudin :=
    TopologyByExample.CorkscrewDispersionTreeRudin.t1Space
-- Condition nonempty of corkscrew-dispersion-tree-rudin
example : Nonempty TopologyByExample.CorkscrewDispersionTreeRudin :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-rudin
example : Nontrivial TopologyByExample.CorkscrewDispersionTreeRudin :=
    inferInstance
-- countable-branch-space
noncomputable example : TopologicalSpace TopologyByExample.CountableCoreExample.Point := inferInstance
-- countable-branch-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.TailCleanup2MainClosures.countableBranchSpace_not_biconnectedSpace
-- countable-branch-space: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_coherentSpace
-- countable-branch-space: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: countable = true
example : Countable TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_firstCountableTopology
-- countable-branch-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: t1 = true
example : T1Space TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-branch-space: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.TailCleanup2MainClosures.countableBranchSpace_not_uniqueSequentialLimitsSpace
-- countable-branch-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
-- countable-branch-space: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.branch_weight))
-- countable-branch-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.CountableCoreExample.Point :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.branch_piWeight)
-- Condition nonempty of countable-branch-space
example : Nonempty TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- Condition nontrivial of countable-branch-space
example : Nontrivial TopologyByExample.CountableCoreExample.Point :=
    inferInstance
-- countable-power-line-two-origins
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.LineWithOrigins Bool) := inferInstance
-- countable-power-line-two-origins: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_lineTwoOrigins_injectivelyPathConnected
-- countable-power-line-two-origins: countable-dimensional = false
example : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.LineWithOrigins Bool)) :=
    (TopologyByExample.LineWithOrigins.countablePower_dimensions (I := Bool)).2.1
-- countable-power-line-two-origins: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.LineWithOrigins Bool)) :=
    (TopologyByExample.LineWithOrigins.countablePower_dimensions (I := Bool)).1
-- countable-power-line-two-origins: paracompact = true
example : ParacompactSpace (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.LineWithOrigins.paracompact_countable_power
-- Condition nonempty of countable-power-line-two-origins
example : Nonempty (ℕ → TopologyByExample.LineWithOrigins Bool) :=
    inferInstance
-- double-novak
noncomputable example : TopologicalSpace TopologyByExample.DoubleNovak.Space := inferInstance
-- double-novak: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.anticompactSpace
-- double-novak: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DoubleNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.cardinality_at_most_2_to_c
-- double-novak: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.DoubleNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.not_cardinality_c
-- double-novak: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.DoubleNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.not_cardinality_less_than_continuum
-- double-novak: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.DoubleNovak.not_countablyTightSpace
-- double-novak: countably-compact = true
example : CountablyCompactSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.countablyCompactSpace
-- double-novak: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.extremallyDisconnected
-- double-novak: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.ScatteredGaps.doubleNovak
-- double-novak: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.secondCategory
-- double-novak: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.separableSpace
-- double-novak: t1 = true
example : T1Space TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.DoubleNovak.t1Space
-- double-novak: t2 = false
example : ¬(T2Space TopologyByExample.DoubleNovak.Space) :=
    TopologyByExample.DoubleNovak.not_t2Space
-- double-novak: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.MediumCluster8MainClosures.DoubleNovak.totallyDisconnectedSpace
-- double-novak: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.DoubleNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.doubleNovak_size
-- double-novak: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.doubleNovak_weight)
-- double-novak: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.DoubleNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_spread))
-- double-novak: gdelta-points = false
example : ¬(∀ x : TopologyByExample.DoubleNovak.Space, IsGδ ({x} : Set TopologyByExample.DoubleNovak.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- double-novak: lindelof = false
example : ¬(LindelofSpace TopologyByExample.DoubleNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleNovak_lindelofDegree))
-- double-novak: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.DoubleNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.doubleNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- double-origin-plane
noncomputable example : TopologicalSpace TopologyByExample.DoubleOriginPlane := inferInstance
-- double-origin-plane: baire = true
example : BaireSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.baireSpace
-- double-origin-plane: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.countableDimensional
-- double-origin-plane: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_fixedPointProperty
-- double-origin-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.doubleOriginPlane_not_hasCountableDispersionSet
-- double-origin-plane: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.CutMore.doublePlane
-- double-origin-plane: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.locallyInjectivelyPathConnectedSpace
-- double-origin-plane: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.LocalMore.double_origin
-- double-origin-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.pathPreconnectedSpace
-- double-origin-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_pseudocompactSpace
-- double-origin-plane: second-countable = true
example : SecondCountableTopology TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.secondCountableTopology
-- double-origin-plane: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.semiregularSpace
-- double-origin-plane: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
-- double-origin-plane: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.StronglyChoquetSpace.doubleOrigin
-- double-origin-plane: t2 = true
example : T2Space TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.t2Space
-- double-origin-plane: urysohn = false
example : ¬(T25Space TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_t25Space
-- Result double-origin-plane/closures-of-neighbourhoods-meet: The closures of neighbourhoods of the two origins meet
noncomputable example := @TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
-- Condition nonempty of double-origin-plane
example : Nonempty TopologyByExample.DoubleOriginPlane :=
    inferInstance
-- double-solomon
noncomputable example : TopologicalSpace TopologyByExample.ScatteredDoubleSolomon.Space := inferInstance
-- double-solomon: cardinality-c = true
example : Cardinal.mk TopologyByExample.ScatteredDoubleSolomon.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster10.doubleSolomon_cardinal_eq_continuum
-- double-solomon: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ScatteredDoubleSolomon.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.doubleSolomon_not_ccc
-- double-solomon: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_countablyMetacompactSpace
-- double-solomon: first-countable = true
example : FirstCountableTopology TopologyByExample.ScatteredDoubleSolomon.Space :=
    TopologyByExample.MediumCluster10.doubleSolomon_firstCountableTopology
-- double-solomon: normal = false
example : ¬(NormalSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_normalSpace
-- double-solomon: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.MediumCluster10.doubleSolomon_not_pseudocompactSpace
-- double-solomon: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: t2 = true
example : T2Space TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- double-solomon: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.ScatteredDoubleSolomon.Space) :=
    TopologyByExample.ScatteredDoubleSolomon.not_totallySeparatedSpace
-- Condition nonempty of double-solomon
example : Nonempty TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- Condition nontrivial of double-solomon
example : Nontrivial TopologyByExample.ScatteredDoubleSolomon.Space :=
    inferInstance
-- dyadic-solenoid
noncomputable example : TopologicalSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
-- dyadic-solenoid: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
-- dyadic-solenoid: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_biconnected
-- dyadic-solenoid: compact = true
example : CompactSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: connected = true
example : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
-- dyadic-solenoid: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
-- dyadic-solenoid: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
-- dyadic-solenoid: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
-- dyadic-solenoid: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
-- dyadic-solenoid: second-countable = true
example : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- dyadic-solenoid: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
-- dyadic-solenoid: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) :=
    TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
-- dyadic-solenoid: uniquely-homogeneous = false
example : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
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
example : Nonempty TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- Condition nontrivial of dyadic-solenoid
example : Nontrivial TopologyByExample.DyadicSolenoid.Space :=
    inferInstance
-- evaluation-glue
noncomputable example : TopologicalSpace TopologyByExample.EvaluationGlue.Space := inferInstance
-- evaluation-glue: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.EvaluationGlue.Space) :=
    TopologyByExample.EvaluationGlue.fails
-- evaluation-glue: compact = true
example : CompactSpace TopologyByExample.EvaluationGlue.Space :=
    TopologyByExample.EvaluationGlue.compactSpace
-- evaluation-glue: weak-hausdorff = true
example : TopologyByExample.WeakHausdorffSpace TopologyByExample.EvaluationGlue.Space :=
    TopologyByExample.EvaluationGlue.weak
-- Condition nonempty of evaluation-glue
example : Nonempty TopologyByExample.EvaluationGlue.Space :=
    inferInstance
-- Condition nontrivial of evaluation-glue
example : Nontrivial TopologyByExample.EvaluationGlue.Space :=
    inferInstance
-- finite-support-ordinal-power
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
-- finite-support-ordinal-power: alpha-1 = true
example : TopologyByExample.Alpha.Space .one TopologyByExample.FiniteSupportOrdinalPower.Space :=
    TopologyByExample.Alpha.finiteSupport
-- finite-support-ordinal-power: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.aleph 1 :=
    TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 1 of finite-support-ordinal-power/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 2 of finite-support-ordinal-power/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 1 of finite-support-ordinal-power/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Case 2 of finite-support-ordinal-power/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- finite-support-ordinal-power: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
-- finite-support-ordinal-power: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
-- finite-support-ordinal-power: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
-- finite-support-ordinal-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_tight
-- finite-support-ordinal-power: gdelta-points = false
example : ¬(∀ x : TopologyByExample.FiniteSupportOrdinalPower.Space, IsGδ ({x} : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_gdeltaPoints
-- finite-support-ordinal-power: hemicompact = false
example : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.CompactTests.finiteSupport
-- finite-support-ordinal-power: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_hereditarilyRealcompact
-- finite-support-ordinal-power: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) :=
    fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
-- finite-support-ordinal-power: sequential = false
example : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
-- finite-support-ordinal-power: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_sequentiallyDiscreteSpace
-- finite-support-ordinal-power: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_stronglyKC
-- finite-support-ordinal-power: submetrizable = false
example : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
-- finite-support-ordinal-power: t2 = true
example : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- finite-support-ordinal-power: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.FiniteSupportOrdinalPower.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_finOrdinalPower))
-- finite-support-ordinal-power: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.FiniteSupportOrdinalPower.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_finOrdinalPower.trans Cardinal.aleph_one_le_continuum)
-- Result finite-support-ordinal-power/cardinality: Cardinality
noncomputable example := @TopologyByExample.FiniteSupportOrdinalPower.cardinality
assert_standard_axioms TopologyByExample.FiniteSupportOrdinalPower.cardinality
-- Result finite-support-ordinal-power/first-zero: The first zero coordinate
noncomputable example := @TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
assert_standard_axioms TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
-- Condition nonempty of finite-support-ordinal-power
example : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- Condition nontrivial of finite-support-ordinal-power
example : Nontrivial TopologyByExample.FiniteSupportOrdinalPower.Space :=
    inferInstance
-- fourteen-set-original
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace := inferInstance
-- fourteen-set-original: baire = false
example : ¬(BaireSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_baire_original
-- fourteen-set-original: cardinality-c = true
example : Cardinal.mk TopologyByExample.ClosureComplementSubsets.OriginalSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_original
-- fourteen-set-original: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.HomeoGroups.original_not_compactOpenHomeoGroup
-- fourteen-set-original: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_original
-- fourteen-set-original: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.original_embeddable
-- fourteen-set-original: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.hasIsolatedPoint_original
-- fourteen-set-original: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_original
-- fourteen-set-original: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.metrizable_original
-- fourteen-set-original: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.sigmaCompact_original
-- fourteen-set-original: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.OriginalSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_original
-- Condition nonempty of fourteen-set-original
example : Nonempty TopologyByExample.ClosureComplementSubsets.OriginalSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_original
-- franklin-compact
noncomputable example : TopologicalSpace TopologyByExample.FranklinCompact.Space := inferInstance
-- franklin-compact: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum :=
    TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
-- franklin-compact: cardinality-c = true
example : Cardinal.mk TopologyByExample.FranklinCompact.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.franklinCompact_cardinalityContinuum
-- franklin-compact: compact = true
example : CompactSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.compactSpace
-- franklin-compact: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_completelyNormalSpace
-- franklin-compact: dyadic = false
example : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_dyadicSpace
-- franklin-compact: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
-- franklin-compact: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) :=
    TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
-- franklin-compact: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.scatteredSpace
-- franklin-compact: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.separableSpace
-- franklin-compact: sequential = true
example : SequentialSpace TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.sequentialSpace
-- franklin-compact: t2 = true
example : T2Space TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.t2Space
-- Condition nonempty of franklin-compact
example : Nonempty TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.nonempty_space
-- Condition nontrivial of franklin-compact
example : Nontrivial TopologyByExample.FranklinCompact.Space :=
    TopologyByExample.FranklinCompact.nontrivial
-- hewitt-condensed-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedCorkscrew.Space := inferInstance
-- hewitt-condensed-corkscrew: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_biconnectedSpace
-- hewitt-condensed-corkscrew: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 1 of hewitt-condensed-corkscrew/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 2 of hewitt-condensed-corkscrew/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 1 of hewitt-condensed-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- Case 2 of hewitt-condensed-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.HewittCondensedCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.HewittCondensedCorkscrew.cardinality
-- hewitt-condensed-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittCondensedCorkscrew.not_countableChainCondition
-- hewitt-condensed-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_countablyTightSpace
-- hewitt-condensed-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.countablyMetacompactSpace
-- hewitt-condensed-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_countablyParacompactSpace
-- hewitt-condensed-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_firstCountableTopology
-- hewitt-condensed-corkscrew: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_hasCountableDispersionSet
-- hewitt-condensed-corkscrew: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_locallyConnectedSpace
-- hewitt-condensed-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.HewittCondensedCorkscrew.not_metacompactSpace
-- hewitt-condensed-corkscrew: regular = true
example : RegularSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.regularSpace
-- hewitt-condensed-corkscrew: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedCorkscrew.Space)) :=
    fun h => h TopologyByExample.HewittCondensedCorkscrew.isMeagre_univ
-- hewitt-condensed-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HewittCondensedCorkscrew.Space) :=
    TopologyByExample.MediumCluster10.hewittCondensedCorkscrew_not_sequentiallyDiscreteSpace
-- hewitt-condensed-corkscrew: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
    TopologyByExample.HewittCondensedCorkscrew.stronglyConnectedSpace
-- hewitt-condensed-corkscrew: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedCorkscrew.Space :=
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
example : Nonempty TopologyByExample.HewittCondensedCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-corkscrew
example : Nontrivial TopologyByExample.HewittCondensedCorkscrew.Space :=
    inferInstance
-- hewitt-condensed-rudin-arc
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedRudinArc := inferInstance
-- hewitt-condensed-rudin-arc: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_ccc
-- hewitt-condensed-rudin-arc: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_countablyTightSpace
-- hewitt-condensed-rudin-arc: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
-- hewitt-condensed-rudin-arc: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_hasCountableDispersionSet
-- hewitt-condensed-rudin-arc: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
-- hewitt-condensed-rudin-arc: regular = true
example : RegularSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.regularSpace
-- hewitt-condensed-rudin-arc: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedRudinArc)) :=
    TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_secondCategory
-- hewitt-condensed-rudin-arc: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
-- hewitt-condensed-rudin-arc: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) :=
    TopologyByExample.HewittCondensedRudinArc.not_subsingleton
-- hewitt-condensed-rudin-arc: t2 = true
example : T2Space TopologyByExample.HewittCondensedRudinArc :=
    TopologyByExample.HewittCondensedRudinArc.t2Space
-- Condition nonempty of hewitt-condensed-rudin-arc
example : Nonempty TopologyByExample.HewittCondensedRudinArc :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-rudin-arc
example : Nontrivial TopologyByExample.HewittCondensedRudinArc :=
    inferInstance
-- hilbert-space-countable-complement-topology
noncomputable example : TopologicalSpace TopologyByExample.HilbertCountableComplement := inferInstance
-- hilbert-space-countable-complement-topology: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hilbert-space-countable-complement-topology: embedded-arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HilbertCountableComplement) :=
    TopologyByExample.HilbertCountableComplement.not_embeddedArcConnected
-- hilbert-space-countable-complement-topology: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hilbert-space-countable-complement-topology: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hilbert-space-countable-complement-topology: nondegenerate = true
example : Nontrivial TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hilbert-space-countable-complement-topology: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.HilbertCountableComplement) :=
    TopologyByExample.HilbertCountableComplement.not_sigmaCompactSpace
-- hilbert-space-countable-complement-topology: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.HilbertCountableComplement :=
    TopologyByExample.HilbertCountableComplement.wins_history
-- hilbert-space-countable-complement-topology: t1 = true
example : T1Space TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hilbert-space-countable-complement-topology: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.HilbertCountableComplement) :=
    TopologyByExample.HilbertCountableComplement.not_weaklyLocallyCompactSpace
-- Condition nonempty of hilbert-space-countable-complement-topology
example : Nonempty TopologyByExample.HilbertCountableComplement :=
    inferInstance
-- hofmann-lawson-space
noncomputable example : TopologicalSpace TopologyByExample.HofmannLawsonSpace := inferInstance
-- hofmann-lawson-space: baire = false
example : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_baireSpace
-- hofmann-lawson-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instCoherentSpace
-- hofmann-lawson-space: compact = false
example : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_compactSpace
-- hofmann-lawson-space: connected = true
example : PreconnectedSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_preconnectedSpace
-- hofmann-lawson-space: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
-- hofmann-lawson-space: countable = false
example : ¬(Countable TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_countable
-- hofmann-lawson-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_countablyMetacompactSpace
-- hofmann-lawson-space: d-space = false
example : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_dSpace
-- hofmann-lawson-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_hasCountableDispersionSet
-- hofmann-lawson-space: limit-point-compact = true
example : ∀ s : Set TopologyByExample.HofmannLawsonSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.hofmannLawsonSpace_limitPointCompact
-- hofmann-lawson-space: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
-- hofmann-lawson-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_locallyConnectedSpace
-- hofmann-lawson-space: normal = false
example : ¬(NormalSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_normalSpace
-- hofmann-lawson-space: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_paracompactSpace
-- hofmann-lawson-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.hofmannLawsonSpace_pseudocompactSpace
-- hofmann-lawson-space: scott = false
example : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
-- hofmann-lawson-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HofmannLawsonSpace)) :=
    TopologyByExample.hofmannLawsonSpace_not_secondCategory
-- hofmann-lawson-space: second-countable = true
example : SecondCountableTopology TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
-- hofmann-lawson-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_semiregularSpace
-- hofmann-lawson-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.SatV1.hofmannLawson_not_sigmaCompactSpace
-- hofmann-lawson-space: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.hofmannLawsonSpace_not_stronglyConnectedSpace
-- hofmann-lawson-space: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) :=
    TopologyByExample.HofmannLawsonSpace.not_tdSpace
-- hofmann-lawson-space: t0 = true
example : T0Space TopologyByExample.HofmannLawsonSpace :=
    TopologyByExample.HofmannLawsonSpace.instT0Space
-- Condition nonempty of hofmann-lawson-space
example : Nonempty TopologyByExample.HofmannLawsonSpace :=
    inferInstance
-- indiscrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteRationalExtension := inferInstance
-- indiscrete-rational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteRationalExtension.denseTrace
-- indiscrete-rational-extension: connected = true
example : PreconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.preconnectedSpace
-- indiscrete-rational-extension: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteExtension.cutPointSpace
-- indiscrete-rational-extension: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.Develop.indiscrete
-- indiscrete-rational-extension: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_fixedPointProperty
-- indiscrete-rational-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.indiscreteRationalExtension_hasCountableDispersionSet
-- indiscrete-rational-extension: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_homogeneous
-- indiscrete-rational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_locallyConnectedSpace
-- indiscrete-rational-extension: locally-pseudometrizable = false
example : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_locallyPseudoMetrizable
-- indiscrete-rational-extension: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.MengerMore.indiscrete_rational
-- indiscrete-rational-extension: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.metacompactSpace
-- indiscrete-rational-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_pseudocompactSpace
-- indiscrete-rational-extension: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IndiscreteRationalExtension)) :=
    TopologyByExample.IndiscreteRationalExtension.not_not_isMeagre_univ
-- indiscrete-rational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.secondCountableTopology
-- indiscrete-rational-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_semiregularSpace
-- indiscrete-rational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_sigmaCompactSpace
-- indiscrete-rational-extension: sigma-connected = false
example : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.RadialMore.indiscrete
-- indiscrete-rational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.submetrizableSpace
-- indiscrete-rational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.totallyPathDisconnectedSpace
-- Result indiscrete-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.closure_eq
-- Result indiscrete-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of indiscrete-rational-extension
example : Nonempty TopologyByExample.IndiscreteRationalExtension :=
    inferInstance
-- klein-bottle-cross-rp2-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- klein-bottle-cross-rp2-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.cylinder
-- long-ray
noncomputable example : TopologicalSpace TopologyByExample.LongRay := inferInstance
-- long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longRay
-- long-ray: compact = false
example : ¬(CompactSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_compactSpace
-- long-ray: contractible = false
example : ¬(ContractibleSpace TopologyByExample.LongRay) :=
    TopologyByExample.HomotopyMore.longRay
-- long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongRay.not_countableChainCondition
-- long-ray: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.LongRay :=
    TopologyByExample.CozeroMore.longRay
-- long-ray: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.LongRay) :=
    TopologyByExample.CutMore.longRay
-- long-ray: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay :=
    TopologyByExample.PointGames.longRay.2
-- long-ray: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.finitelyManyOrbits
-- long-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instFirstCountableTopology
-- long-ray: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet
-- long-ray: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.LongRay :=
    TopologyByExample.LongRay.hfpp
-- long-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder :=
    TopologyByExample.LongRay.exists_linearOrder_orderTopology
-- long-ray: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.locallyInjectivelyPathConnectedSpace
-- long-ray: locally-half-line = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.LongRay (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.long_ray
-- long-ray: omega-bounded = true
example : ∀ s : Set TopologyByExample.LongRay, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongRay.omegaBounded
-- long-ray: open-orbits = false
example : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_openOrbits
-- long-ray: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instPathPreconnectedSpace
-- long-ray: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_perfectlyNormalSpace
-- long-ray: proximal = true
example : TopologyByExample.ProximalSpace TopologyByExample.LongRay :=
    TopologyByExample.PointGames.longRay.1
-- long-ray: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instSeqCompactSpace
-- long-ray: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.HomotopyMore.longRaySimple
-- long-ray: weakly-contractible = true
example : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.LongRay) :=
    TopologyByExample.LocalHomotopy.longRay_weak
-- long-ray: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
-- long-ray: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
-- long-ray: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.LongRay :=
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
example : Nonempty TopologyByExample.LongRay :=
    inferInstance
-- Condition nontrivial of long-ray
example : Nontrivial TopologyByExample.LongRay :=
    inferInstance
-- long-ray-times-continuum-cube
noncomputable example : TopologicalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
-- long-ray-times-continuum-cube: cardinality-c = false
example : ¬(Cardinal.mk (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) = Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityContinuum_prod TopologyByExample.LongRay
-- long-ray-times-continuum-cube: countably-compact = true
example : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
-- long-ray-times-continuum-cube: normal = false
example : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
-- long-ray-times-continuum-cube: sequentially-compact = false
example : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
-- long-ray-times-continuum-cube: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_piCharacter))
-- long-ray-times-continuum-cube: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.LongRay × TopologyByExample.ContinuumCube), IsGδ ({x} : Set (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- long-ray-times-continuum-cube: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_spread))
-- long-ray-times-continuum-cube: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.longRayCube_tightness))
-- long-ray-times-continuum-cube: density-at-most-c = true
example : TopologyByExample.Cardinals.density (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.longRayCube_density.trans Cardinal.aleph_one_le_continuum
-- Condition nonempty of long-ray-times-continuum-cube
example : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
    inferInstance
-- luzin-levels
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.LuzinLevels.Space required_pos_diamond) := inferInstance
-- luzin-levels: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LuzinLevels.Space required_pos_diamond)) :=
    TopologyByExample.LuzinLevels.not_countablyMetacompact required_pos_diamond
-- luzin-levels: normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.LuzinLevels.Space required_pos_diamond) :=
    TopologyByExample.LuzinLevels.normal required_pos_diamond
-- luzin-levels: separable-compression = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SeparableCompression (TopologyByExample.LuzinLevels.Space required_pos_diamond) :=
    TopologyByExample.LuzinLevels.compression required_pos_diamond
-- luzin-levels: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.LuzinLevels.Space required_pos_diamond) :=
    inferInstance
-- Result luzin-levels/labels: Distinct Luzin labels for all ranks and heights
noncomputable example := @TopologyByExample.LuzinLevels.exists_labels
assert_standard_axioms TopologyByExample.LuzinLevels.exists_labels
-- Result luzin-levels/regions: Open regions of condensation at bounded heights
noncomputable example := @TopologyByExample.LuzinLevels.regions
assert_standard_axioms TopologyByExample.LuzinLevels.regions
-- Result luzin-levels/simultaneous: Simultaneous closure on a higher level
noncomputable example := @TopologyByExample.LuzinLevels.simultaneous
assert_standard_axioms TopologyByExample.LuzinLevels.simultaneous
-- Result luzin-levels/segments: Separation on bounded initial segments
noncomputable example := @TopologyByExample.LuzinLevels.segments
assert_standard_axioms TopologyByExample.LuzinLevels.segments
-- Condition nonempty of luzin-levels
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.LuzinLevels.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of luzin-levels
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.LuzinLevels.Space required_pos_diamond) :=
    inferInstance
-- metric-fan
noncomputable example : TopologicalSpace TopologyByExample.MetricFan := inferInstance
-- metric-fan: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan :=
    TopologyByExample.MetricFan.instAlmostDiscreteSpace
-- metric-fan: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_countableDenseHomogeneous
-- metric-fan: countable = true
example : Countable TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.MetricFan :=
    TopologyByExample.PolishSpaces.metricFan_hasIsolatedPoint
-- metric-fan: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_homogeneous
-- metric-fan: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
-- metric-fan: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
-- metric-fan: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.MetricFan) :=
    TopologyByExample.PolishSpaces.metricFan_not_rigid
-- metric-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
-- Result metric-fan/open-sets: The neighbourhoods of the vertex
noncomputable example := @TopologyByExample.MetricFan.isOpen_iff
assert_standard_axioms TopologyByExample.MetricFan.isOpen_iff
-- Result metric-fan/compact-sets: Compact subsets are the closed sets meeting each spine finitely
noncomputable example := @TopologyByExample.MetricFan.isCompact_iff
assert_standard_axioms TopologyByExample.MetricFan.isCompact_iff
-- Condition nonempty of metric-fan
example : Nonempty TopologyByExample.MetricFan :=
    inferInstance
-- miller-nyikos-rational-k-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-rational-k-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-rational-k-blowup: functionally-hausdorff = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-rational-k-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-rational-k-blowup: lindelof = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: regular = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.not_regularSpace required_pos_diamond
-- miller-nyikos-rational-k-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosRationalKBlowUp.separableSpace required_pos_diamond
-- Condition nonempty of miller-nyikos-rational-k-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-rational-k-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosRationalKBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosRationalKBlowUp.nontrivial required_pos_diamond
-- miller-two-limit-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) := inferInstance
-- miller-two-limit-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.biconnectedSpace required_pos_ch
-- miller-two-limit-attachment: coherent = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_coherentSpace required_pos_ch
-- miller-two-limit-attachment: compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.CompactParacompactProfiles.millerTwoLimit_not_compactSpace required_pos_ch
-- miller-two-limit-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.countablyMetacompactSpace required_pos_ch
-- miller-two-limit-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.hasCountableDispersionSet required_pos_ch
-- miller-two-limit-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_hasDispersionPoint required_pos_ch
-- miller-two-limit-attachment: paracompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.CompactParacompactProfiles.millerTwoLimit_paracompactSpace required_pos_ch
-- miller-two-limit-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_pseudocompactSpace required_pos_ch
-- miller-two-limit-attachment: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.secondCountableTopology required_pos_ch
-- miller-two-limit-attachment: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTwoLimit.not_sigmaCompactSpace required_pos_ch
-- miller-two-limit-attachment: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_stronglyConnectedSpace required_pos_ch
-- miller-two-limit-attachment: t1 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.t1Space required_pos_ch
-- miller-two-limit-attachment: t2 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.not_t2Space required_pos_ch
-- Condition nonempty of miller-two-limit-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.nonempty required_pos_ch
-- Condition nontrivial of miller-two-limit-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit required_pos_ch) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.nontrivial required_pos_ch
-- modified-fort
noncomputable example : TopologicalSpace (TopologyByExample.ModifiedFort ℝ) := inferInstance
-- modified-fort: alpha-1 = true
example : TopologyByExample.Alpha.Space .one (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.Alpha.modified
-- modified-fort: cardinality-c = true
example : Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.sum_bool Cardinal.mk_real
-- modified-fort: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_closedRetracts
-- modified-fort: compact = true
example : CompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.compactSpace
-- modified-fort: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ModifiedFort.not_countableChainCondition
-- modified-fort: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.CozeroMore.modified
-- modified-fort: extremally-disconnected = false
example : ¬(ExtremallyDisconnected (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_extremallyDisconnected
-- modified-fort: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_firstCountableTopology
-- modified-fort: frechet-urysohn = true
example : FrechetUrysohnSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.frechetUrysohnSpace
-- modified-fort: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.ModifiedFort ℝ), IsGδ ({x} : Set (TopologyByExample.ModifiedFort ℝ))) :=
    TopologyByExample.ModifiedFort.not_gdeltaPoints
-- modified-fort: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.CoverMore.fort
-- modified-fort: locally-compact = true
example : LocallyCompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.LocalMore.modifiedFort
-- modified-fort: locally-hausdorff = true
example : TopologyByExample.LocallyHausdorffSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.LocallyHausdorffSpace.modified
-- modified-fort: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.LocalOrder.modifiedFort
-- modified-fort: scattered = true
example : TopologyByExample.ScatteredSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.scatteredSpace
-- modified-fort: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_semiHausdorff
-- modified-fort: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_semiregularSpace
-- modified-fort: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.CoverGames.modified
-- modified-fort: strongly-zero-dimensional = true
example : TopologyByExample.StronglyZeroDimensionalSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.stronglyZeroDimensional
-- modified-fort: subparacompact = false
example : ¬(TopologyByExample.SubparacompactSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_subparacompact
-- modified-fort: t1 = true
example : T1Space (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.t1Space
-- modified-fort: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.CantorDoubleLimits.fort
-- modified-fort: w-space = true
example : TopologyByExample.WSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.WSpace.modifiedFort
-- modified-fort: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ModifiedFort ℝ) :=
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
example : Nonempty (TopologyByExample.ModifiedFort ℝ) :=
    inferInstance
-- multi-fan
noncomputable example : TopologicalSpace TopologyByExample.MultiFan := inferInstance
-- multi-fan: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MultiFan.not_coherentSpace
-- multi-fan: compact = true
example : CompactSpace TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instCompactSpace
-- multi-fan: countable = true
example : Countable TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.countable
-- multi-fan: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.MultiFan) :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_not_extremallyDisconnected
-- multi-fan: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.finiteRank
-- multi-fan: first-countable = true
example : FirstCountableTopology TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instFirstCountableTopology
-- multi-fan: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MultiFan.not_locallyCompactSpace
-- multi-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MultiFan :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_scatteredSpace
-- multi-fan: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MultiFan) :=
    TopologyByExample.MediumCluster3MainClosures.multiFan_not_semiregularSpace
-- multi-fan: t1 = true
example : T1Space TopologyByExample.MultiFan :=
    TopologyByExample.MultiFan.instT1Space
-- nsv-gamma-n-compact-sigma-centred
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) := inferInstance
-- nsv-gamma-n-compact-sigma-centred: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) ≤ Cardinal.continuum :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.cardinalityAtMostContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: cardinality-less-than-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nsvGammaNCompactSigmaCentred_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: compact = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.compactSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: completely-normal = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.completelyNormalSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: countable-tightness = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_countablyTightSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_hereditarilyParacompactSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.not_hereditarilySeparableSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: radial = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.RadialSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.radialSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: scattered = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.ScatteredSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.scatteredSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: separable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.separableSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: t2 = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.t2Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: weight-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.weightAtMostContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- nsv-gamma-n-compact-sigma-centred: zero-dimensional = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.zeroDimensionalSpace required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- Condition nonempty of nsv-gamma-n-compact-sigma-centred
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.nonempty required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- Condition nontrivial of nsv-gamma-n-compact-sigma-centred
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_pos_sigma_2d_centred_2d_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.NsvGammaNCompactSigmaCentred.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompactSigmaCentred.nontrivial required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch required_pos_sigma_2d_centred_2d_nsv_2d_tower
-- omega-one-tail-sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailSierpinskiCircle := inferInstance
-- omega-one-tail-sierpinski-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.injectivelyPathConnectedSpace
-- omega-one-tail-sierpinski-circle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_biconnectedSpace
-- omega-one-tail-sierpinski-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailSierpinskiCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.card_c
-- omega-one-tail-sierpinski-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.coherent
-- omega-one-tail-sierpinski-circle: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_compactSpace
-- omega-one-tail-sierpinski-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.completelyNormalSpace
-- omega-one-tail-sierpinski-circle: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-sierpinski-circle: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.countablyCompactSpace
-- omega-one-tail-sierpinski-circle: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.not_extremallyDisconnected
-- omega-one-tail-sierpinski-circle: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-sierpinski-circle: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.firstCountable
-- omega-one-tail-sierpinski-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-sierpinski-circle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-sierpinski-circle: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-sierpinski-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.not_locallyInjectivelyPathConnectedSpace
-- omega-one-tail-sierpinski-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.locallyCompact
-- omega-one-tail-sierpinski-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.locallyPathConnectedSpace
-- omega-one-tail-sierpinski-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-sierpinski-circle: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailSierpinskiCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-sierpinski-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.secondCategory
-- omega-one-tail-sierpinski-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailSierpinskiCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-sierpinski-circle: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailSierpinskiCircle.separable
-- omega-one-tail-sierpinski-circle: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-sierpinski-circle: t0 = true
example : T0Space TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.t0Space
-- omega-one-tail-sierpinski-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.ultraconnectedSpace
-- omega-one-tail-sierpinski-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-sierpinski-circle: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_sierpinskiCircle.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-sierpinski-circle: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_sierpinskiCircle (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-sierpinski-circle
example : Nonempty TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.nonempty
-- Condition nontrivial of omega-one-tail-sierpinski-circle
example : Nontrivial TopologyByExample.OmegaOneTailSierpinskiCircle :=
    TopologyByExample.OmegaOneTailSierpinskiCircle.nontrivial
-- omega-one-top-noetherian
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTopNoetherian := inferInstance
-- omega-one-top-noetherian: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTopNoetherian) :=
    TopologyByExample.OmegaOneTopNoetherian.not_countablyTightSpace
-- omega-one-top-noetherian: hereditarily-connected = true
example : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OmegaOneTopNoetherian :=
    TopologyByExample.OmegaOneTopNoetherian.hereditarilyConnected
-- omega-one-top-noetherian: k2-space = false
example : ¬(CompactlyGeneratedSpace TopologyByExample.OmegaOneTopNoetherian) :=
    TopologyByExample.OmegaOneTopNoetherian.not_k2
-- omega-one-top-noetherian: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTopNoetherian :=
    inferInstance
-- omega-one-top-noetherian: p-space = true
example : TopologyByExample.PSpace TopologyByExample.OmegaOneTopNoetherian :=
    inferInstance
-- omega-one-top-noetherian: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.OmegaOneTopNoetherian :=
    inferInstance
-- Condition nonempty of omega-one-top-noetherian
example : Nonempty TopologyByExample.OmegaOneTopNoetherian :=
    inferInstance
-- Condition nontrivial of omega-one-top-noetherian
example : Nontrivial TopologyByExample.OmegaOneTopNoetherian :=
    inferInstance
-- opc-two-left-ray-omega-one
noncomputable example : TopologicalSpace (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) := inferInstance
-- opc-two-left-ray-omega-one: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) :=
    TopologyByExample.CoreOnePointTransfers.ultraconnectedSpace_onePoint_two_leftRay
-- Condition nonempty of opc-two-left-ray-omega-one
example : Nonempty (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) :=
    inferInstance
-- paired-luzin
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.PairedLuzin.Point := inferInstance
-- paired-luzin: omega-lindelof = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PairedLuzin.Point) :=
    TopologyByExample.PairedLuzin.not_omegaLindelof required_pos_ch
-- paired-luzin: rothberger = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.PairedLuzin.Point :=
    TopologyByExample.PairedLuzin.rothberger required_pos_ch
-- Result paired-luzin/concentration: Concentration on the two dense sets of parameters
noncomputable example := @TopologyByExample.PairedLuzin.concentrated
assert_standard_axioms TopologyByExample.PairedLuzin.concentrated
-- Result paired-luzin/finite-pairs: Neighbourhoods containing finitely many matched pairs
noncomputable example := @TopologyByExample.PairedLuzin.finite_pairs
assert_standard_axioms TopologyByExample.PairedLuzin.finite_pairs
-- Condition nonempty of paired-luzin
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.PairedLuzin.Point :=
    inferInstance
-- Condition nontrivial of paired-luzin
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.PairedLuzin.Point :=
    inferInstance
-- pseudocircle
noncomputable example : TopologicalSpace TopologyByExample.Pseudocircle := inferInstance
-- pseudocircle: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.abelian
-- pseudocircle: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.Pseudocircle :=
    TopologyByExample.SmallCardinalities.four_of_card (X := TopologyByExample.Pseudocircle) (by decide)
-- pseudocircle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_biconnected
-- pseudocircle: connected = true
example : PreconnectedSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.preconnectedSpace
-- pseudocircle: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.eulerZero
-- pseudocircle: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_finite
-- pseudocircle: finite = true
example : Finite TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_fixedPointProperty
-- pseudocircle: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.Pseudocircle) :=
    TopologyByExample.CutMore.pseudo
-- pseudocircle: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_preirreducibleSpace
-- pseudocircle: normal = false
example : ¬(NormalSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_normalSpace
-- pseudocircle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_semiregularSpace
-- pseudocircle: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.HomotopyMore.pseudo
-- pseudocircle: t0 = true
example : T0Space TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.torsionFree
-- pseudocircle: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.torsionFreeHomology
-- pseudocircle: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_trivialFirst
-- Result pseudocircle/quotient-of-circle: A quotient of the circle
noncomputable example := @TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
assert_standard_axioms TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
-- Result pseudocircle/first-homology: The first homology group has rank one
noncomputable example := @TopologyByExample.Pseudocircle.h1
assert_standard_axioms TopologyByExample.Pseudocircle.h1
-- Result pseudocircle/higher-homology: Homology vanishes above degree one
noncomputable example := @TopologyByExample.Pseudocircle.higher
assert_standard_axioms TopologyByExample.Pseudocircle.higher
-- Result pseudocircle/fundamental-group: The fundamental group is infinite cyclic
noncomputable example := @TopologyByExample.Pseudocircle.fundamentalGroup
assert_standard_axioms TopologyByExample.Pseudocircle.fundamentalGroup
-- Condition nonempty of pseudocircle
example : Nonempty TopologyByExample.Pseudocircle :=
    inferInstance
-- punctured-knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.PuncturedKnasterKuratowskiFan := inferInstance
-- punctured-knaster-kuratowski-fan: baire = true
example : BaireSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.baireSpace
-- punctured-knaster-kuratowski-fan: cardinality-c = true
example : Cardinal.mk TopologyByExample.PuncturedKnasterKuratowskiFan = Cardinal.continuum :=
    TopologyByExample.FanCardinality.punctured
-- punctured-knaster-kuratowski-fan: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_isCompletelyMetrizableSpace
-- punctured-knaster-kuratowski-fan: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.EuclideanEmbeddable.planar
-- punctured-knaster-kuratowski-fan: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.IsolatedMore.fan
-- punctured-knaster-kuratowski-fan: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- punctured-knaster-kuratowski-fan: second-countable = true
example : SecondCountableTopology TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- punctured-knaster-kuratowski-fan: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_sigmaCompactSpace
-- punctured-knaster-kuratowski-fan: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.totallyDisconnectedSpace
-- punctured-knaster-kuratowski-fan: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_totallySeparatedSpace
-- Result punctured-knaster-kuratowski-fan/quasi-components: Open and closed sets contain whole segments
noncomputable example := @TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
assert_standard_axioms TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
-- Condition nonempty of punctured-knaster-kuratowski-fan
example : Nonempty TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- real-projective-plane-stick
noncomputable example : TopologicalSpace TopologyByExample.RP2Stick := inferInstance
-- real-projective-plane-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.abelian
-- real-projective-plane-stick: compact = true
example : CompactSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.compact
-- real-projective-plane-stick: connected = true
example : PreconnectedSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.connected
-- real-projective-plane-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.cw
-- real-projective-plane-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.dimension
-- real-projective-plane-stick: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.finite
-- real-projective-plane-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.finitelyManyOrbits
-- real-projective-plane-stick: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.fpp
-- real-projective-plane-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.noHSpace
-- real-projective-plane-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.nonhomogeneous
-- real-projective-plane-stick: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick :=
    TopologyByExample.RP2Stick.rational
-- real-projective-plane-stick: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.RP2Stick) :=
    TopologyByExample.RP2Stick.notSimply
-- Condition nonempty of real-projective-plane-stick
example : Nonempty TopologyByExample.RP2Stick :=
    inferInstance
-- real-projective-three-space
noncomputable example : TopologicalSpace TopologyByExample.RealProjectiveThreeSpace := inferInstance
-- real-projective-three-space: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
-- real-projective-three-space: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_aspherical
-- real-projective-three-space: compact = true
example : CompactSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
-- real-projective-three-space: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
-- real-projective-three-space: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
-- real-projective-three-space: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
-- real-projective-three-space: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_finiteFundamentalGroup
-- real-projective-three-space: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_finitelyGeneratedHomology
-- real-projective-three-space: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
-- real-projective-three-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.CWManifolds.realProjectiveThreeSpace_pathConnectedSpace)
-- real-projective-three-space: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_stronglyLocallyHomogeneous
-- real-projective-three-space: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
-- real-projective-three-space: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeHomology
-- real-projective-three-space: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_trivialFirstHomology
-- Condition nonempty of real-projective-three-space
example : Nonempty TopologyByExample.RealProjectiveThreeSpace :=
    inferInstance
-- real-projective-three-space-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WRP3 := inferInstance
-- real-projective-three-space-oscillating-wedge: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.abelian
-- real-projective-three-space-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.compact
-- real-projective-three-space-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.connected
-- real-projective-three-space-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.cw
-- real-projective-three-space-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.euler
-- real-projective-three-space-oscillating-wedge: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.finite
-- real-projective-three-space-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.orbits
-- real-projective-three-space-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.fpp
-- real-projective-three-space-oscillating-wedge: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.hspace
-- real-projective-three-space-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3 :=
    TopologyByExample.Wild.WRP3.hfpp
-- real-projective-three-space-oscillating-wedge: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3) :=
    TopologyByExample.Wild.WRP3.simply
-- Condition nonempty of real-projective-three-space-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WRP3 :=
    inferInstance
-- seq-compact-tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew := inferInstance
-- seq-compact-tychonoff-corkscrew: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_cardLeTwoPowC
-- Case 1 of seq-compact-tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 2 of seq-compact-tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 1 of seq-compact-tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- Case 2 of seq-compact-tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.seqCompactTychonoffCorkscrew_cardinality
-- seq-compact-tychonoff-corkscrew: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp6009.not_compactOpenHomeoGroup
-- seq-compact-tychonoff-corkscrew: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_completelyRegular
-- seq-compact-tychonoff-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_not_ccc
-- seq-compact-tychonoff-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemSpacesMainClosures.seqCompactTychonoffCorkscrew_not_countablyTight
-- seq-compact-tychonoff-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_firstCountable
-- seq-compact-tychonoff-corkscrew: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew) :=
    TopologyByExample.CorkscrewFunctions.seq_not_functionallyHausdorff
-- seq-compact-tychonoff-corkscrew: regular = true
example : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_regular
-- seq-compact-tychonoff-corkscrew: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblems.Solutions.TbeOp6009.scatteredSpace
-- seq-compact-tychonoff-corkscrew: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_seqCompact
-- seq-compact-tychonoff-corkscrew: t1 = true
example : T1Space TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    inferInstance
-- Condition nonempty of seq-compact-tychonoff-corkscrew
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_completelyRegular)
-- stationary-limits
noncomputable example : TopologicalSpace TopologyByExample.StationaryLimits.Space := inferInstance
-- stationary-limits: closed-retracts = true
example : TopologyByExample.ClosedRetracts TopologyByExample.StationaryLimits.Space :=
    TopologyByExample.StationaryLimits.closed_retracts
-- stationary-limits: compact = true
example : CompactSpace TopologyByExample.StationaryLimits.Space :=
    TopologyByExample.StationaryLimits.compact
-- stationary-limits: k3-space = true
example : TopologyByExample.CompactTests.KThree TopologyByExample.StationaryLimits.Space :=
    TopologyByExample.StationaryLimits.three
-- stationary-limits: t1 = true
example : T1Space TopologyByExample.StationaryLimits.Space :=
    inferInstance
-- stationary-limits: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.StationaryLimits.Space) :=
    TopologyByExample.StationaryLimits.fails
-- Result stationary-limits/labels: Stationary fibres on $\omega_1$
noncomputable example := @TopologyByExample.StationaryLimits.exists_labels
assert_standard_axioms TopologyByExample.StationaryLimits.exists_labels
-- Result stationary-limits/ladders: Ladders with prescribed second limit
noncomputable example := @TopologyByExample.StationaryLimits.ladder
assert_standard_axioms TopologyByExample.StationaryLimits.ladder
-- Result stationary-limits/closed-countable: Proper closed sets are countable
noncomputable example := @TopologyByExample.StationaryLimits.closed_countable
assert_standard_axioms TopologyByExample.StationaryLimits.closed_countable
-- Result stationary-limits/compact-tails: Compact final segments
noncomputable example := @TopologyByExample.StationaryLimits.compact_tail
assert_standard_axioms TopologyByExample.StationaryLimits.compact_tail
-- Result stationary-limits/retractions: Retractions are constant or the identity
noncomputable example := @TopologyByExample.StationaryLimits.retractions
assert_standard_axioms TopologyByExample.StationaryLimits.retractions
-- Condition nonempty of stationary-limits
example : Nonempty TopologyByExample.StationaryLimits.Space :=
    inferInstance
-- Condition nontrivial of stationary-limits
example : Nontrivial TopologyByExample.StationaryLimits.Space :=
    inferInstance
-- t1-core-compact-non-locally-compact
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
-- t1-core-compact-non-locally-compact: baire = false
example : ¬(BaireSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_baireSpace
-- t1-core-compact-non-locally-compact: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.t1CoreCompact_cardinality_c
-- t1-core-compact-non-locally-compact: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_coherentSpace
-- t1-core-compact-non-locally-compact: compact = false
example : ¬(CompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_compactSpace
-- t1-core-compact-non-locally-compact: core-compact = true
example : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    inferInstance
-- t1-core-compact-non-locally-compact: countable = false
example : ¬(Countable TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_countable
-- t1-core-compact-non-locally-compact: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_firstCountableTopology
-- t1-core-compact-non-locally-compact: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
-- t1-core-compact-non-locally-compact: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
    TopologyByExample.CopiesCoherence.not_paracompactSpace
-- t1-core-compact-non-locally-compact: t1 = true
example : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    inferInstance
-- Condition nonempty of t1-core-compact-non-locally-compact
example : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
    by nonempty_of_literal (TopologyByExample.CopiesCoherence.not_compactSpace)
-- tangora-connected-space
noncomputable example : TopologicalSpace TopologyByExample.Tangora := inferInstance
-- tangora-connected-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_biconnectedSpace
-- tangora-connected-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum :=
    TopologyByExample.Tangora.cardinality
-- tangora-connected-space: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.Tangora.exists_closed_discrete_continuum_le
-- tangora-connected-space: connected = true
example : PreconnectedSpace TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Tangora :=
    TopologyByExample.Tangora.countablyMetacompactSpace
-- tangora-connected-space: first-countable = true
example : FirstCountableTopology TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.Tangora :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.tangora_hasCountableDispersionSet
-- tangora-connected-space: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_homeomorphismFixedPointProperty
-- tangora-connected-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_locallyConnectedSpace
-- tangora-connected-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_pseudocompactSpace
-- tangora-connected-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) :=
    TopologyByExample.Tangora.not_secondCategory
-- tangora-connected-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) :=
    TopologyByExample.Tangora.not_semiregularSpace
-- tangora-connected-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Tangora :=
    inferInstance
-- tangora-connected-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora :=
    TopologyByExample.Tangora.submetrizableSpace
-- tangora-connected-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora :=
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
example : Nonempty TopologyByExample.Tangora :=
    inferInstance
-- Condition nontrivial of tangora-connected-space
example : Nontrivial TopologyByExample.Tangora :=
    inferInstance
-- theta-cylinder-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTheta := inferInstance
-- theta-cylinder-paired-cylinders: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.abelian
-- theta-cylinder-paired-cylinders: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.asph
-- theta-cylinder-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.compact
-- theta-cylinder-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.connected
-- theta-cylinder-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.cw
-- theta-cylinder-paired-cylinders: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.euler
-- theta-cylinder-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.orbits
-- theta-cylinder-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.hfpp
-- theta-cylinder-paired-cylinders: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.torsion
-- theta-cylinder-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta :=
    TopologyByExample.Wild.PTheta.hom
-- theta-cylinder-paired-cylinders: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta) :=
    TopologyByExample.Wild.PTheta.first
-- Condition nonempty of theta-cylinder-paired-cylinders
example : Nonempty TopologyByExample.Wild.PTheta :=
    inferInstance
-- two-closed-intervals
noncomputable example : TopologicalSpace (unitInterval ⊕ unitInterval) := inferInstance
-- two-closed-intervals: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (unitInterval ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedIntervals_not_cdh
-- Result two-closed-intervals/closure-interior: The corresponding closure–complement subset is a finite interval sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.closureInteriorHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.closureInteriorHomeomorph
-- ultrafilter-corkscrew-tree-rudin
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeRudin := inferInstance
-- ultrafilter-corkscrew-tree-rudin: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.biconnectedSpace
-- Case 1 of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_power
-- Case 2 of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_power
-- Case 1 of ultrafilter-corkscrew-tree-rudin/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_continuum
-- Case 2 of ultrafilter-corkscrew-tree-rudin/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum)) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_continuum
-- ultrafilter-corkscrew-tree-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin < Cardinal.continuum) :=
    TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_lt_continuum
-- ultrafilter-corkscrew-tree-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeRudin), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_ccc
-- ultrafilter-corkscrew-tree-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-rudin: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-rudin: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-rudin: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-rudin: regular = true
example : RegularSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.regularSpace
-- ultrafilter-corkscrew-tree-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeRudin)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_secondCategory
-- ultrafilter-corkscrew-tree-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctRudin_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeRudin) :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.not_subsingleton
-- ultrafilter-corkscrew-tree-rudin: t1 = true
example : T1Space TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    TopologyByExample.UltrafilterCorkscrewTreeRudin.t1Space
-- Condition nonempty of ultrafilter-corkscrew-tree-rudin
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-rudin
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeRudin :=
    inferInstance
-- van-douwen-space
noncomputable example : TopologicalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
-- van-douwen-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
    TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
-- van-douwen-space: compact = true
example : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: countable = true
example : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
    TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
-- van-douwen-space: frechet-urysohn = true
example : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: hyperconnected = true
example : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- van-douwen-space: kc-space = true
example : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
-- van-douwen-space: t1 = true
example : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- Result van-douwen-space/convergent-members: Convergence along almost-disjoint family members
noncomputable example := @TopologyByExample.VanDouwen.tendsto_member
assert_standard_axioms TopologyByExample.VanDouwen.tendsto_member
-- Result van-douwen-space/unique-sequential-limits: Unique sequential limits
noncomputable example := @TopologyByExample.VanDouwen.unique_sequential_limits
assert_standard_axioms TopologyByExample.VanDouwen.unique_sequential_limits
-- Condition nonempty of van-douwen-space
example : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance
-- Condition nontrivial of van-douwen-space
example : Nontrivial (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces14
