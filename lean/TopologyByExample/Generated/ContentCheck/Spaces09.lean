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
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardCPlus
public import TopologyByExample.Cardinals.StandardCountDuplicate
public import TopologyByExample.Cardinals.StandardCountNoetherian
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSecondCountable
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardStoneHorizontal
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.Spaces.CocountableFibreProperties
public import TopologyByExample.Spaces.CocountableFibreSpace
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.CompleteErdosHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosTruncation
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohnRudin
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosDimension
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSquare
public import TopologyByExample.Spaces.FiniteRSW
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedMiller
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.BroomOrbits
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CantorDoubleLimits
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenPiBaseObstruction
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DenseTraceBiconnected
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
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMoreArrow
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MiscMoreEmbedding
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.Separation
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
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 09)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces09

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-duplicate-indiscrete-irrational-extension
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) := inferInstance
-- alexandroff-duplicate-indiscrete-irrational-extension: semiregular = true
public theorem cert2a3bfe874d252cf9 : TopologyByExample.SemiregularSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.semiregularSpace_indiscreteIrrationalExtension
-- Condition nonempty of alexandroff-duplicate-indiscrete-irrational-extension
public theorem cert90ea6168e5f38a7c : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-indiscrete-irrational-extension
public theorem cert3d9044088575c5fa : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- almost-disjoint-noetherian-nat
noncomputable example : TopologicalSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
-- almost-disjoint-noetherian-nat: baire = false
public theorem certf8dc56d1286edcd2 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
-- almost-disjoint-noetherian-nat: biconnected = false
public theorem cert83d53ce0a97f5349 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.almostDisjointNoetherianNat_not_biconnectedSpace
-- almost-disjoint-noetherian-nat: c-space = false
public theorem cert5d046ab9698567c7 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
-- almost-disjoint-noetherian-nat: compact-open-basis = true
public theorem cert9ba08d68065b336c : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: countable = true
public theorem cert94251af845254ea0 : Countable TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: finite = false
public theorem cert3be5459f8dae8869 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_finite
-- almost-disjoint-noetherian-nat: first-countable = false
public theorem cert8a15301f468b056e : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
-- almost-disjoint-noetherian-nat: frechet-urysohn = true
public theorem cert2459e8a323be840a : FrechetUrysohnSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    TopologyByExample.almostDisjointNoetherianNat_frechetUrysohnSpace
-- almost-disjoint-noetherian-nat: hyperconnected = true
public theorem cert76d58396b26280a3 : PreirreducibleSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    TopologyByExample.almostDisjointNoetherianNat_preirreducibleSpace
-- almost-disjoint-noetherian-nat: noetherian = true
public theorem certbb9facd56ca1c5a0 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: scott = false
public theorem cert90a361dc864bf31d : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
-- almost-disjoint-noetherian-nat: t1 = true
public theorem cert1a2c999f1e245d47 : T1Space TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: well-filtered = false
public theorem cert870b4753f2bb1123 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
-- almost-disjoint-noetherian-nat: countable-pi-weight = false
public theorem cert62ed6ddeb1f2e955 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.AlmostDisjointNoetherianNat) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.almostDisjoint_piWeight))
-- Condition nonempty of almost-disjoint-noetherian-nat
public theorem cert8cecb008363caeb1 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- beta-half-line-remainder
noncomputable example : TopologicalSpace TopologyByExample.BetaHalfLineRemainder.Space := inferInstance
-- beta-half-line-remainder: compact = true
public theorem cert0bd853ca96b758d0 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.compactSpace
-- beta-half-line-remainder: connected = true
public theorem certbc9829d4b8db4ed7 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
-- beta-half-line-remainder: countable-chain-condition = false
public theorem cert2ad5ce778544a1f4 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
-- beta-half-line-remainder: f-space = true
public theorem cert612305943c22741d : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.fSpace
-- beta-half-line-remainder: t2 = true
public theorem certa4f3521fc28c3194 : T2Space TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.t2Space
-- beta-half-line-remainder: weight-at-most-c = true
public theorem cert03c5d3a28a6b4033 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
-- Condition nonempty of beta-half-line-remainder
public theorem certf0f755c5673a8fef : Nonempty TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.nonempty_space
-- Condition nontrivial of beta-half-line-remainder
public theorem certb6f9af2091baf91a : Nontrivial TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.nontrivial
-- bridge-tree-omega-one-plus-one
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal := inferInstance
-- bridge-tree-omega-one-plus-one: biconnected = true
public theorem cert1021ea769938fdb0 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.biconnectedSpace
-- bridge-tree-omega-one-plus-one: cardinality-c = true
public theorem certb69015a247593958 : Cardinal.mk TopologyByExample.BridgeProfiles.ClosedOrdinal = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.treeCard
-- bridge-tree-omega-one-plus-one: closed-discrete-continuum = true
public theorem certfc7ba3ca3a93f6b0 : ∃ s : Set TopologyByExample.BridgeProfiles.ClosedOrdinal, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-omega-one-plus-one: completely-normal = true
public theorem cert63e7e7ffd196802f : CompletelyNormalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.completelyNormalSpace
-- bridge-tree-omega-one-plus-one: countable-chain-condition = false
public theorem cert7d9aa90f647dab12 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.ClosedOrdinal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-omega-one-plus-one: countable-tightness = false
public theorem cert181144d5ba990efc : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_tightness
-- bridge-tree-omega-one-plus-one: countably-metacompact = true
public theorem certd417f3e5ee03239a : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.countablyMetacompactSpace
-- bridge-tree-omega-one-plus-one: has-countable-dispersion-set = true
public theorem cert95b7667ac5a226ef : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-omega-one-plus-one: has-dispersion-point = false
public theorem certc3c002898bd412c5 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_hasDispersionPoint
-- bridge-tree-omega-one-plus-one: has-nontrivial-convergent-sequence = true
public theorem cert6b7e58a97ef0aaae : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-omega-one-plus-one: homeomorphism-fixed-point-property = true
public theorem certee399b46df3059dd : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-omega-one-plus-one: lindelof = false
public theorem certfc4255f5727e8511 : ¬(LindelofSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_lindelofSpace
-- bridge-tree-omega-one-plus-one: paracompact = true
public theorem cert6fc759c680bc838c : ParacompactSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.paracompactSpace
-- bridge-tree-omega-one-plus-one: perfectly-normal = false
public theorem cert4efed9e7b28bf885 : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_perfectlyNormalSpace
-- bridge-tree-omega-one-plus-one: radial = false
public theorem cert6ed3da698a705367 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-omega-one-plus-one: second-category = false
public theorem certcc4f0b76ef041593 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.ClosedOrdinal)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-omega-one-plus-one: sequentially-discrete = false
public theorem cert0dca3cb8bc5de194 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_sequentiallyDiscreteSpace
-- bridge-tree-omega-one-plus-one: t2 = true
public theorem cert60f5d0169bdaa19c : T2Space TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.t2Space
-- Condition nonempty of bridge-tree-omega-one-plus-one
public theorem cert1f3a5fc8dc456aea : Nonempty TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    inferInstance
-- Condition nontrivial of bridge-tree-omega-one-plus-one
public theorem certe81c53a0829e7c5a : Nontrivial TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    inferInstance
-- bridge-tree-plank-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.PlankBalogh := inferInstance
-- bridge-tree-plank-balogh: biconnected = true
public theorem certd00d4bc4a7383395 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.biconnectedSpace
-- bridge-tree-plank-balogh: cardinality-c = true
public theorem cert5666a1518bef4991 : Cardinal.mk TopologyByExample.BridgeProfiles.PlankBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.PlankBalogh.treeCard
-- bridge-tree-plank-balogh: closed-discrete-continuum = true
public theorem certff9cbe2fbeedeb34 : ∃ s : Set TopologyByExample.BridgeProfiles.PlankBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank-balogh: completely-normal = false
public theorem cert8faf97c8b63b31a8 : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_completelyNormalSpace
-- bridge-tree-plank-balogh: countable-chain-condition = false
public theorem cert1ecc96294c72337d : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.PlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank-balogh: countable-tightness = false
public theorem certa26b9f36c9c25629 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_tightness
-- bridge-tree-plank-balogh: countably-metacompact = false
public theorem cert0e668b9b5ce20e69 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_countablyMetacompactSpace
-- bridge-tree-plank-balogh: has-countable-dispersion-set = true
public theorem certcb199d35339f0a33 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank-balogh: has-dispersion-point = false
public theorem certd975e77f1393a378 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_hasDispersionPoint
-- bridge-tree-plank-balogh: has-nontrivial-convergent-sequence = true
public theorem certb01f85da4c5379f8 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank-balogh: homeomorphism-fixed-point-property = true
public theorem cert80b7d610070e0378 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank-balogh: normal = true
public theorem certbe125144518aade4 : NormalSpace TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.normalSpace
-- bridge-tree-plank-balogh: radial = false
public theorem cert14312b960410aaad : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank-balogh: second-category = false
public theorem certccd1c44677a817e2 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.PlankBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank-balogh: sequentially-discrete = false
public theorem cert16c8ebe34dc84987 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-plank-balogh: t2 = true
public theorem certee16a82c111257f9 : T2Space TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.t2Space
-- Condition nonempty of bridge-tree-plank-balogh
public theorem certd4b14fc150778344 : Nonempty TopologyByExample.BridgeProfiles.PlankBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank-balogh
public theorem cert6ccdad3d6978d306 : Nontrivial TopologyByExample.BridgeProfiles.PlankBalogh :=
    inferInstance
-- circle-cross-rp3-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTubeP3 := inferInstance
-- circle-cross-rp3-paired-cylinders: aspherical = false
public theorem certf2b27bfb9024a868 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.asph
-- circle-cross-rp3-paired-cylinders: compact = true
public theorem cert4dea7846b246d938 : CompactSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.compact
-- circle-cross-rp3-paired-cylinders: connected = true
public theorem cert2642dc9555b8ad41 : PreconnectedSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.connected
-- circle-cross-rp3-paired-cylinders: cw-complex = true
public theorem certff28b4d7a9df7028 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.cw
-- circle-cross-rp3-paired-cylinders: euler-characteristic-zero = true
public theorem cert0bbba53098ab29d8 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.euler
-- circle-cross-rp3-paired-cylinders: finite-fundamental-group = false
public theorem cert0a825405032fa263 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.finite
-- circle-cross-rp3-paired-cylinders: finitely-many-orbits = false
public theorem cert73544aca1f372e0d : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.orbits
-- circle-cross-rp3-paired-cylinders: h-space = true
public theorem certf1a78865357a7c35 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.hspace
-- circle-cross-rp3-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert10087ff5950048b1 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.hfpp
-- circle-cross-rp3-paired-cylinders: torsion-free-fundamental-group = false
public theorem cert10dfcea09ac66abe : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.torsion
-- Condition nonempty of circle-cross-rp3-paired-cylinders
public theorem cert4cfb38eb855c6af8 : Nonempty TopologyByExample.Wild.PTubeP3 :=
    inferInstance
-- circle-rp2-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- circle-rp2-cylinder: homogeneous = false
public theorem cert572d08659def433c : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectivePlaneCircle
-- closed-long-ray
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.LongRay) := inferInstance
-- closed-long-ray: cozero-complemented = true
public theorem certb0c3587e1e74a0bd : TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.CozeroMore.closedRay
-- closed-long-ray: hereditarily-realcompact = false
public theorem certa136c72efc05d0aa : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.LongRay.not_hereditarilyRealcompact
-- closed-long-ray: linearly-orderable = true
public theorem certcae868addebbe305 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder :=
    TopologyByExample.ClosedLongRay.linearlyOrderable
-- closed-long-ray: path-connected = false
public theorem cert20e61f9fb4683578 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
-- closed-long-ray: sequential = false
public theorem certd40c13bac7151b54 : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_sequentialSpace
-- closed-long-ray: well-based = true
public theorem certd170876a6b9bb82f : TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.RadialMore.closedLong
-- closed-long-ray: weight-at-most-c = true
public theorem certfa30b3b04db4ea25 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_closedLongRay.trans Cardinal.aleph_one_le_continuum)
-- closed-long-ray: countable-pi-character = false
public theorem cert1de802fdd79764b6 : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.LongRay)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_closedLongRay))
-- Result closed-long-ray/long-ray-with-top: The space is the long ray with a greatest point added
noncomputable example := @TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
assert_standard_axioms TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
-- Condition nonempty of closed-long-ray
public theorem certb30dcf6820c48745 : Nonempty (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- Condition nontrivial of closed-long-ray
public theorem cert9931a3a3c0e6030d : Nontrivial (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- closed-ordinal-c-plus
noncomputable example : TopologicalSpace TopologyByExample.ClosedOrdinalCPlus.Space := inferInstance
-- closed-ordinal-c-plus: cardinality-at-most-2-to-c = true
public theorem cert1ba7268af15607b0 : Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.closedOrdinalCPlus_cardinalityAtMostTwoToC
-- closed-ordinal-c-plus: compact = true
public theorem cert6835cbc73cb13bde : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.compactSpace
-- closed-ordinal-c-plus: finite-cantor-bendixson-rank = false
public theorem certfa4fc11ef224a76b : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
-- closed-ordinal-c-plus: hereditarily-paracompact = false
public theorem certa939a9221fe70bc9 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
-- closed-ordinal-c-plus: homeomorphism-fixed-point-property = true
public theorem cert67341d508cab625b : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.hfpp
-- closed-ordinal-c-plus: linearly-orderable = true
public theorem certe34295c8bbd4b050 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder :=
    TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
-- closed-ordinal-c-plus: scattered = true
public theorem certc19d4161203e6416 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
-- closed-ordinal-c-plus: weight-at-most-c = false
public theorem certe94d4bebfefe507c : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
-- closed-ordinal-c-plus: density-at-most-c = false
public theorem certe830c361a63eddad : ¬(TopologyByExample.Cardinals.density TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
    not_le_of_gt ((Order.lt_succ _).trans_le (TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus.trans (TopologyByExample.Cardinals.cellularity_le_density _)))
-- closed-ordinal-c-plus: countable-chain-condition = false
public theorem cert00f14abee76f6502 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus))
-- closed-ordinal-c-plus: countable-pi-character = false
public theorem certac9003aa4f8a7d63 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ClosedOrdinalCPlus.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.piCharacter_closedOrdinalCPlus))
-- closed-ordinal-c-plus: countable-tightness = false
public theorem cert077fe75b6f579f81 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.tightness_closedOrdinalCPlus))
-- closed-ordinal-c-plus: gdelta-points = false
public theorem cert1c8639f9ed5851f9 : ¬(∀ x : TopologyByExample.ClosedOrdinalCPlus.Space, IsGδ ({x} : Set TopologyByExample.ClosedOrdinalCPlus.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.pseudocharacter_closedOrdinalCPlus)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of closed-ordinal-c-plus
public theorem certa5b39941855d44be : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.nonempty
-- Condition nontrivial of closed-ordinal-c-plus
public theorem cert0c94ad0791e5e740 : Nontrivial TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.nontrivial
-- cocountable-fibre-attachment
noncomputable example : TopologicalSpace TopologyByExample.CocountableFibre.RealSpace := inferInstance
-- cocountable-fibre-attachment: anticompact = true
public theorem certdcc283e636bf004d : TopologyByExample.AnticompactSpace TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: cardinality-at-most-2-to-c = true
public theorem cert6b2ca1fe7ef27191 : Cardinal.mk TopologyByExample.CocountableFibre.RealSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CocountableFibre.real_cardinalityAtMostTwoToContinuum
-- cocountable-fibre-attachment: cardinality-c = false
public theorem cert7633d022a0183472 : ¬(Cardinal.mk TopologyByExample.CocountableFibre.RealSpace = Cardinal.continuum) :=
    TopologyByExample.CocountableFibre.real_not_cardinalityContinuum
-- cocountable-fibre-attachment: cardinality-less-than-c = false
public theorem cert5bfb4df33a43f59b : ¬(Cardinal.mk TopologyByExample.CocountableFibre.RealSpace < Cardinal.continuum) :=
    TopologyByExample.CocountableFibre.real_not_cardinalityLessThanContinuum
-- cocountable-fibre-attachment: countable-chain-condition = false
public theorem cert1d5a8e7689f23360 : ¬(∀ S : Set (Set TopologyByExample.CocountableFibre.RealSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CocountableFibre.not_countableChainCondition (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: countable-tightness = false
public theorem cert3e07c1069c849172 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.TailCleanup2MainClosures.cocountableFibre_not_countablyTightSpace
-- cocountable-fibre-attachment: countably-metacompact = false
public theorem cert259ec855a9fa0e08 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_countablyMetacompactSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: extremally-disconnected = false
public theorem cert96ad23a3e15e36b0 : ¬(ExtremallyDisconnected TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.real_not_extremallyDisconnected
-- cocountable-fibre-attachment: lindelof = false
public theorem cert715973375ad01119 : ¬(LindelofSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_lindelofSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: pseudocompact = false
public theorem certfff099151ca58fcf : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_pseudocompactSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: scattered = true
public theorem cert50146059c06b1025 : TopologyByExample.ScatteredSpace TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: semiregular = false
public theorem cert74b13494034bf605 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_semiregularSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: t1 = true
public theorem cert5ed1adc5bd275e9b : T1Space TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: t2 = false
public theorem cert45b24a1bd3f99ee6 : ¬(T2Space TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_t2Space (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: weakly-locally-compact = false
public theorem cert942a0f0af48d3b07 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_weaklyLocallyCompactSpace (ℝ ⊕ ℝ)
-- Condition nonempty of cocountable-fibre-attachment
public theorem cert3c767290c17f49aa : Nonempty TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cofinite-point-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) := inferInstance
-- cofinite-point-countable-branch-space: second-countable = false
public theorem certae0c73aa44744891 : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofiniteBranch_weight))
-- cofinite-point-countable-branch-space: countable-pi-weight = true
public theorem cert4f1a92a540a88528 : TopologyByExample.CountablePiWeight (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.cofiniteBranch_piWeight)
-- Condition nonempty of cofinite-point-countable-branch-space
public theorem certb5416bf4217c8961 : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    inferInstance
-- Condition nontrivial of cofinite-point-countable-branch-space
public theorem cert5cca1c414c3eb19d : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    inferInstance
-- compact-dispersion-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactDispersionCantor := inferInstance
-- compact-dispersion-cantor: coherent = false
public theorem certb5de4e9f43641e86 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_coherentSpace
-- compact-dispersion-cantor: compact = true
public theorem certdddb92733cba9cf2 : CompactSpace TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.compactSpace
-- compact-dispersion-cantor: first-countable = true
public theorem certf979b4e4e1319807 : FirstCountableTopology TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.MainClosures.compactDispersionCantor_firstCountableTopology
-- compact-dispersion-cantor: has-dispersion-point = true
public theorem cert535899d561ed963c : TopologyByExample.HasDispersionPoint TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.hasDispersionPoint
-- compact-dispersion-cantor: locally-compact = false
public theorem cert9308227dbbcfe720 : ¬(LocallyCompactSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_locallyCompactSpace
-- compact-dispersion-cantor: second-category = true
public theorem certebb00bd0d054aea0 : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_isMeagre_univ
-- compact-dispersion-cantor: semiregular = false
public theorem cert31a98e479f788758 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_semiregularSpace
-- compact-dispersion-cantor: separable = true
public theorem cert8219725dfd29699c : TopologicalSpace.SeparableSpace TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.MainClosures.compactDispersionCantor_separableSpace
-- compact-dispersion-cantor: sigma-locally-finite-base = false
public theorem certeba03b1f2159d4d8 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_sigmaLocallyFiniteBase
-- compact-dispersion-cantor: strongly-connected = false
public theorem certf36f3d9e7e034594 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.CompactDispersionCantor.not_stronglyConnectedSpace
-- compact-dispersion-cantor: t1 = true
public theorem cert5713dac6ea79b9fb : T1Space TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.t1Space
-- compact-dispersion-cantor: unique-sequential-limits = false
public theorem cert86088f92e614006b : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.CantorDoubleLimits.dispersion
-- Condition nonempty of compact-dispersion-cantor
public theorem cert5482e12767327930 : Nonempty TopologyByExample.CompactDispersionCantor :=
    inferInstance
-- Condition nontrivial of compact-dispersion-cantor
public theorem certc6160e9ee8deae19 : Nontrivial TopologyByExample.CompactDispersionCantor :=
    inferInstance
-- complete-erdos-space
noncomputable example : TopologicalSpace TopologyByExample.CompleteErdos := inferInstance
-- complete-erdos-space: cardinality-c = true
public theorem cert837d480d846099cb : Cardinal.mk TopologyByExample.CompleteErdos = Cardinal.continuum :=
    TopologyByExample.CompleteErdos.cardinal_mk
-- complete-erdos-space: compact-open-homeo-group = false
public theorem cert79ae479f298a21a9 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdos) :=
    TopologyByExample.CompleteErdos.not_compactOpenHomeoGroup
-- complete-erdos-space: completely-metrizable = true
public theorem certfcc1a888be97fde6 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: dim-at-most-one = true
public theorem cert55d9d9432e1d249b : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos :=
    TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
-- complete-erdos-space: embeddable-in-real-line = false
public theorem cert3b431480a66c1470 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
-- complete-erdos-space: has-isolated-point = false
public theorem cert15a35f01101e3da0 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
-- complete-erdos-space: nowhere-locally-compact = true
public theorem cert363800a4242edd95 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos :=
    TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
-- complete-erdos-space: rigid = false
public theorem cert3719afb293e53b1f : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_rigid
-- complete-erdos-space: separable = true
public theorem certc6885fa3b63767b9 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: sigma-compact = false
public theorem certb2dbbd9d0cc6816a : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) :=
    TopologyByExample.CompleteErdos.not_sigmaCompactSpace
-- complete-erdos-space: totally-separated = true
public theorem cert301e3fafc10627d3 : TotallySeparatedSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: zero-dimensional = false
public theorem certe36ea5d070016393 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) :=
    TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
-- Result complete-erdos-space/clopen-unbounded: Nonempty clopen sets are unbounded
noncomputable example := @TopologyByExample.CompleteErdosSpace.exists_norm_gt_of_isClopen
assert_standard_axioms TopologyByExample.CompleteErdosSpace.exists_norm_gt_of_isClopen
-- Result complete-erdos-space/compact-interior: Compact subsets have empty interior
noncomputable example := @TopologyByExample.CompleteErdos.interior_eq_empty_of_isCompact
assert_standard_axioms TopologyByExample.CompleteErdos.interior_eq_empty_of_isCompact
-- Result complete-erdos-space/dimension-one: Small inductive dimension one
noncomputable example := @TopologyByExample.CompleteErdos.smallInductiveDimension_eq_one
assert_standard_axioms TopologyByExample.CompleteErdos.smallInductiveDimension_eq_one
-- Result complete-erdos-space/no-countable-clopen-pi-base: No countable clopen refinement family
noncomputable example := @TopologyByExample.CompleteErdosSpace.no_countable_clopen_pi_base
assert_standard_axioms TopologyByExample.CompleteErdosSpace.no_countable_clopen_pi_base
-- Result complete-erdos-space/no-isolated-points: Absence of isolated points
noncomputable example := @TopologyByExample.CompleteErdos.not_isOpen_singleton
assert_standard_axioms TopologyByExample.CompleteErdos.not_isOpen_singleton
-- Result complete-erdos-space/no-small-clopen: The obstruction to a clopen basis
noncomputable example := @TopologyByExample.CompleteErdos.no_small_clopen
assert_standard_axioms TopologyByExample.CompleteErdos.no_small_clopen
-- Result complete-erdos-space/positive-closure: The positive reciprocal-coordinate closure
noncomputable example := @TopologyByExample.CompleteErdos.closure_positiveCarrier
assert_standard_axioms TopologyByExample.CompleteErdos.closure_positiveCarrier
-- Result complete-erdos-space/spheres: Zero-dimensional metric spheres
noncomputable example := @TopologyByExample.CompleteErdos.sphere_zeroDimensional
assert_standard_axioms TopologyByExample.CompleteErdos.sphere_zeroDimensional
-- Result complete-erdos-space/square: A homeomorphism with the square
noncomputable example := @TopologyByExample.CompleteErdos.squareHomeomorph
assert_standard_axioms TopologyByExample.CompleteErdos.squareHomeomorph
-- Condition nonempty of complete-erdos-space
public theorem cert87e787d7acb7f121 : Nonempty TopologyByExample.CompleteErdos :=
    inferInstance
-- corkscrew-dispersion-tree-non-urysohn-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM := inferInstance
-- corkscrew-dispersion-tree-non-urysohn-rudin: cardinality-less-than-c = false
public theorem cert3dae1422e776636b : ¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnNonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_cardinality_less_than_continuum
-- corkscrew-dispersion-tree-non-urysohn-rudin: countable-chain-condition = false
public theorem certa90604db13570d05 : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_ccc
-- corkscrew-dispersion-tree-non-urysohn-rudin: countable-tightness = false
public theorem cert96c5b3460578b6e1 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_countablyTightSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: countably-metacompact = false
public theorem certebb8f85ba61755ca : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: has-dispersion-point = true
public theorem cert0454b8b402fbeb24 : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-non-urysohn-rudin: lindelof = false
public theorem cert3199403c85369257 : ¬(LindelofSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_lindelofSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: second-category = false
public theorem cert082ef2257232d0d4 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM)) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_secondCategory
-- corkscrew-dispersion-tree-non-urysohn-rudin: semiregular = true
public theorem certf2fc4e4879638c3e : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.semiregularSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: sequentially-discrete = false
public theorem certbeb7cb36b6d75bec : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: strongly-connected = true
public theorem certd5727aed1fcc4795 : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: subsingleton = false
public theorem certd6ee3edf26e1b566 : ¬(Subsingleton TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_subsingleton
-- corkscrew-dispersion-tree-non-urysohn-rudin: t2 = true
public theorem certe232e59b3bdd98fe : T2Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.t2Space
-- corkscrew-dispersion-tree-non-urysohn-rudin: urysohn = false
public theorem certa84602e06aefaa6b : ¬(T25Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_t25Space
-- Condition nonempty of corkscrew-dispersion-tree-non-urysohn-rudin
public theorem cert5f53ce937b3b1908 : Nonempty TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-non-urysohn-rudin
public theorem certaf69cad0f8a68eb7 : Nontrivial TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.nontrivial
-- countable-power-sequential-fan
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.SequentialFan) := inferInstance
-- countable-power-sequential-fan: frechet-urysohn = false
public theorem cert88943c2e2aa8a689 : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.SequentialFan)) :=
    TopologyByExample.CorePowerTransfers.not_frechetUrysohnSpace_pi_nat_sequentialFan
-- countable-power-sequential-fan: first-countable = false
public theorem cert630a7d031f820150 : ¬(FirstCountableTopology (ℕ → TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_power))
-- countable-power-sequential-fan: countable-network = true
public theorem certa26fa8a63fee6006 : TopologyByExample.CountableNetwork (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.networkWeight_power (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- countable-power-sequential-fan: countable-pi-weight = true
public theorem certcb21305017adad82 : TopologyByExample.CountablePiWeight (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.piWeight_power (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- countable-power-sequential-fan: weight-at-most-c = true
public theorem cert698fe4eaef8af950 : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.Fan.weight_power.trans (TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum))
-- Condition nonempty of countable-power-sequential-fan
public theorem cert610f23cd5c40bf7f : Nonempty (ℕ → TopologyByExample.SequentialFan) :=
    inferInstance
-- diagonal-sequence-line
noncomputable example : TopologicalSpace TopologyByExample.DiagonalSequenceLine := inferInstance
-- diagonal-sequence-line: cardinality-c = true
public theorem cert2509b4be97edc10b : Cardinal.mk TopologyByExample.DiagonalSequenceLine = Cardinal.continuum :=
    TopologyByExample.DiagonalSequenceLine.cardinality
-- diagonal-sequence-line: countably-metacompact = false
public theorem cert018a1750bac22fc6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DiagonalSequenceLine) :=
    TopologyByExample.DiagonalSequenceLine.not_countablyMetacompactSpace
-- diagonal-sequence-line: first-countable = true
public theorem certbebacca0bb80bf70 : FirstCountableTopology TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.firstCountableTopology
-- diagonal-sequence-line: locally-compact = true
public theorem certde1cb0e3e9a2b447 : LocallyCompactSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.locallyCompactSpace
-- diagonal-sequence-line: scattered = true
public theorem cert298eb3e5c8a6224a : TopologyByExample.ScatteredSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.scatteredSpace
-- diagonal-sequence-line: submetrizable = true
public theorem certf4d43837094e5305 : TopologyByExample.SubmetrizableSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.submetrizableSpace
-- diagonal-sequence-line: zero-dimensional = true
public theorem cert029482b830f1a9b6 : ZeroDimensionalSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.zeroDimensionalSpace
-- Condition nonempty of diagonal-sequence-line
public theorem cert4b89b6b5ee454a50 : Nonempty TopologyByExample.DiagonalSequenceLine :=
    ⟨⟨0⟩⟩
-- diamond-scattered-interval-double-quotient
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) := inferInstance
-- diamond-scattered-interval-double-quotient: perfectly-normal = true
public theorem cert86879cc6bb9cdf70 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: scattered = true
public theorem cert3b3c3f5e293cc8dc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: separable = true
public theorem certb2aa8b19596052a8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceNotTS_separableSpace required_pos_diamond
-- diamond-scattered-interval-double-quotient: sequentially-compact = true
public theorem cert77976c17b2fcb518 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceNotTS_seqCompactSpace required_pos_diamond
-- diamond-scattered-interval-double-quotient: t2 = true
public theorem certb81eca0028aabcd2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: totally-separated = false
public theorem certc49af64ba3d46f29 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond)) :=
    TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS.not_totallySeparatedSpace required_pos_diamond
-- Condition nonempty of diamond-scattered-interval-double-quotient
public theorem certdeb32437efbe993d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of diamond-scattered-interval-double-quotient
public theorem cert0740990f2feed886 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- divisor-topology
noncomputable example : TopologicalSpace TopologyByExample.DivisorTopology := inferInstance
-- divisor-topology: alexandrov = true
public theorem cert3fa3acdd6a975bf2 : AlexandrovDiscrete TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: anticompact = true
public theorem cert05a6a52a24c27eeb : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.anticompactSpace
-- divisor-topology: artinian = false
public theorem cert6c95a561dc3f205f : ¬(TopologyByExample.ArtinianSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_artinian
-- divisor-topology: biconnected = false
public theorem cert41f1d70205b7bd94 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_biconnected
-- divisor-topology: coherent = true
public theorem certeb041d3e153d83d9 : TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DomainTheorySeedValues.divisorTopology_coherentSpace
-- divisor-topology: completely-normal = false
public theorem cert6237445bfff21d5a : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_completelyNormalSpace
-- divisor-topology: contractible = true
public theorem certec3eee0fb3d3ee13 : ContractibleSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.HomotopyMore.divisor
-- divisor-topology: countable = true
public theorem certb23e393d97b07b22 : Countable TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: countably-metacompact = false
public theorem cert707ae1321a3916e2 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
-- divisor-topology: d-space = true
public theorem certe8af5a8b5163bd45 : TopologyByExample.DSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DomainTheorySeedValues.divisorTopology_dSpace
-- divisor-topology: fixed-point-property = false
public theorem certface5e03461099a0 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_fixedPointProperty
-- divisor-topology: fully-t4 = false
public theorem certdd66aaec473342ee : ¬(TopologyByExample.FullyT4Space TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_fullyT4Space
-- divisor-topology: hyperconnected = false
public theorem certb9f01c215c2eadca : ¬(PreirreducibleSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_preirreducibleSpace
-- divisor-topology: locally-finite = true
public theorem certc83ef9bc8c50b3f6 : TopologyByExample.LocallyFiniteSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.locallyFinite
-- divisor-topology: locally-relatively-compact = false
public theorem cert33034f95f047d69a : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
-- divisor-topology: scattered = true
public theorem certc97eade7d85823d7 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.scatteredSpace
-- divisor-topology: semiregular = false
public theorem cert52865b2de9035ca5 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_semiregularSpace
-- divisor-topology: ultraconnected = true
public theorem cert53a6708050eb07b3 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.ultraconnectedSpace
-- Result divisor-topology/closure-of-point: The closure of a point is the set of its multiples
noncomputable example := @TopologyByExample.DivisorTopology.closure_singleton
assert_standard_axioms TopologyByExample.DivisorTopology.closure_singleton
-- Result divisor-topology/isolated-points: The isolated points are the primes
noncomputable example := @TopologyByExample.DivisorTopology.isOpen_singleton_iff
assert_standard_axioms TopologyByExample.DivisorTopology.isOpen_singleton_iff
-- Condition nonempty of divisor-topology
public theorem cert4e5f0fd4ac796136 : Nonempty TopologyByExample.DivisorTopology :=
    inferInstance
-- double-arrow
noncomputable example : TopologicalSpace TopologyByExample.DoubleArrow := inferInstance
-- double-arrow: cardinality-c = true
public theorem cert146c889b1e23e5d9 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.doubleArrow
-- double-arrow: complete-linearly-orderable = true
public theorem certd6884cef705f7fe6 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
-- double-arrow: countable = false
public theorem cert56750e1cad938ec1 : ¬(Countable TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_countable
-- double-arrow: first-countable = true
public theorem certa1c15e33abad58fc : FirstCountableTopology TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instFirstCountableTopology
-- double-arrow: hereditarily-lindelof = true
public theorem cert32809ddfd959f9de : HereditarilyLindelofSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
-- double-arrow: homogeneous = true
public theorem certf8940fcdce19d879 : TopologyByExample.HomogeneousSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.homogeneous
-- double-arrow: second-countable = false
public theorem certd1a8b196b21dbe04 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_secondCountableTopology
-- double-arrow: semimetrizable = false
public theorem cert4adba20eddb02996 : ¬(TopologyByExample.Develop.Semi TopologyByExample.DoubleArrow) :=
    TopologyByExample.Develop.doubleArrow
-- double-arrow: separable = true
public theorem certb6a81f548d614e84 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instSeparableSpace
-- double-arrow: totally-separated = true
public theorem cert589d3b7e463bbca6 : TotallySeparatedSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instTotallySeparatedSpace
-- Result double-arrow/projection: The projection onto the unit interval
noncomputable example := @TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
assert_standard_axioms TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
-- Condition nonempty of double-arrow
public theorem cert2dc09e36d7695be7 : Nonempty TopologyByExample.DoubleArrow :=
    inferInstance
-- fedorchuk-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-duplicate: cardinality-at-most-c = false
public theorem certe3bc00821520deac (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-duplicate: compact = true
public theorem cert09a6ef149f2f4582 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.compactSpace
-- fedorchuk-duplicate: completely-normal = true
public theorem certbdfcc627ee7d249e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.completelyNormalSpace
-- fedorchuk-duplicate: connected = false
public theorem cert466b10d21ca6bc80 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_preconnectedSpace
-- fedorchuk-duplicate: countable-chain-condition = false
public theorem certe8ed7daec857361d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukDuplicate.not_ccc
-- fedorchuk-duplicate: countable-tightness = true
public theorem certbe176812dfd97017 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.countablyTightSpace
-- fedorchuk-duplicate: has-nontrivial-convergent-sequence = false
public theorem cert43acfb230505e54c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-duplicate: t2 = true
public theorem cert9b8f5e99a7d6a45b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.t2Space
-- fedorchuk-duplicate: weight-at-most-c = false
public theorem cert3a518f348bd67807 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_weightAtMostContinuum
-- fedorchuk-duplicate: zero-dimensional = true
public theorem certaae2b8ce517cfbd3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-duplicate
public theorem cert5f17723f84936360 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-duplicate
public theorem cert9bf77cc0e0c73542 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- finite-support-sequences
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportSequences := inferInstance
-- finite-support-sequences: admits-topological-group-structure = true
public theorem cert3e096a6265fe102f : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- finite-support-sequences: arc-connected = true
public theorem cert8c92eb0121a54f5a : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.arcConnectedSpace
-- finite-support-sequences: has-countable-dispersion-set = false
public theorem cert04aa75530d751fd6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteSupportSequences) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.finiteSupportSequences_not_hasCountableDispersionSet
-- finite-support-sequences: locally-arc-connected = true
public theorem cert853cfdf1d4ed6312 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.locallyArcConnectedSpace
-- finite-support-sequences: metrizable = true
public theorem certc45ededb070d644c : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.metrizableSpace
-- finite-support-sequences: second-category = false
public theorem cert1648703e8e28dbe9 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) :=
    TopologyByExample.FiniteSupportSequences.not_secondCategory
-- finite-support-sequences: sigma-compact = true
public theorem cert4284b49897bc52eb : SigmaCompactSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
-- Condition nonempty of finite-support-sequences
public theorem certcd41c869e130864c : Nonempty TopologyByExample.FiniteSupportSequences :=
    inferInstance
-- Condition nontrivial of finite-support-sequences
public theorem cert6ffacab933850f92 : Nontrivial TopologyByExample.FiniteSupportSequences :=
    inferInstance
-- first-countable-corson-non-eberlein
noncomputable example : TopologicalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := inferInstance
-- first-countable-corson-non-eberlein: cardinality-c = true
public theorem cert1b82d61f8b30b129 : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.firstCountableCorsonNonEberlein_cardinalityContinuum
-- first-countable-corson-non-eberlein: compact = true
public theorem certa43a0bd7f0b2ca47 : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
-- first-countable-corson-non-eberlein: connected = false
public theorem cert130d0c058ed711ab : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
-- first-countable-corson-non-eberlein: corson-compact = true
public theorem certe33666c44589b209 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
-- first-countable-corson-non-eberlein: countable-chain-condition = false
public theorem cert6cb282cf4caa0edd : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
-- first-countable-corson-non-eberlein: eberlein-compact = false
public theorem cert28e3640c6416fcb1 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
-- first-countable-corson-non-eberlein: first-countable = true
public theorem cert687a93c6e15f8414 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
-- first-countable-corson-non-eberlein: hereditarily-paracompact = true
public theorem cert4a9e4be220caeb9f : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
-- first-countable-corson-non-eberlein: scattered = false
public theorem certd3b6d983e0c40759 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
-- first-countable-corson-non-eberlein: t2 = true
public theorem certaac1a55a2e9c540f : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
-- first-countable-corson-non-eberlein: zero-dimensional = true
public theorem cert7d2a92a26d4b7ea3 : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
-- Condition nonempty of first-countable-corson-non-eberlein
public theorem cert5103007d683d8b56 : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
-- Condition nontrivial of first-countable-corson-non-eberlein
public theorem cert3a3cc53628be00cc : Nontrivial TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.nontrivial
-- four-real-lines
noncomputable example : TopologicalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
-- Result four-real-lines/complement-closed-interior-closure: Complementing the closed interior of the closure gives four real lines
noncomputable example := @TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
-- franklin-rajagopalan-plank
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
-- Case 1 of franklin-rajagopalan-plank/cardinality-c: tower-number-continuum → cardinality-c = true
public theorem cert58c10daa15e60b44 : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.TowerCardinalityCases.plank
-- Case 2 of franklin-rajagopalan-plank/cardinality-c: ~tower-number-continuum → cardinality-c = false
public theorem certeb8d1f4c25aa9cfd : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.TowerCardinalityCases.plank
-- Case 1 of franklin-rajagopalan-plank/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
public theorem certbb38256dc93de3cc : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.TowerCardinalityCases.plank
-- Case 2 of franklin-rajagopalan-plank/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
public theorem cert053b3c59cf3243b8 : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.TowerCardinalityCases.plank
-- franklin-rajagopalan-plank: first-countable = false
public theorem certfd039441e6311a95 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
-- franklin-rajagopalan-plank: normal = false
public theorem cert83623a97f02deb94 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
-- franklin-rajagopalan-plank: scattered = true
public theorem cert25f13673f26a947a : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
-- franklin-rajagopalan-plank: separable = true
public theorem cert23d2017e843273c7 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
-- franklin-rajagopalan-plank: sequentially-compact = true
public theorem certa8fb2d44797db4e8 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
-- franklin-rajagopalan-plank: t2 = true
public theorem cert87bafd6143368b32 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
-- franklin-rajagopalan-plank: weakly-locally-compact = true
public theorem certfac45799a7461afb : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
-- franklin-rajagopalan-plank: zero-dimensional = true
public theorem cert0717c7b68c2cecef : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- Result franklin-rajagopalan-plank/compactification-not-first-countable: The one-point compactification of the Franklin–Rajagopalan space is not first countable
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
-- Result franklin-rajagopalan-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.TowerCardinalityCases.plank
assert_standard_axioms TopologyByExample.TowerCardinalityCases.plank
-- Condition nonempty of franklin-rajagopalan-plank
public theorem cert4ebb8ff816f9d6ca : Nonempty (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- gao-space
noncomputable example : TopologicalSpace TopologyByExample.Gao.Space := inferInstance
-- gao-space: anticompact = false
public theorem cert767a062d7ebcf0f6 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_anticompactSpace
-- gao-space: biconnected = false
public theorem certe937d1db385b59bd : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_biconnected
-- gao-space: coherent = true
public theorem certb11dcc780c171a5c : TopologyByExample.CoherentSpace TopologyByExample.Gao.Space :=
    TopologyByExample.TailCleanup2MainClosures.gao_coherentSpace
-- gao-space: contractible = false
public theorem cert943edc49b52fd210 : ¬(ContractibleSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_contractibleSpace
-- gao-space: countable = true
public theorem certe9da504822cf2ebb : Countable TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: countably-metacompact = false
public theorem cert1437c66963028e7d : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_countablyMetacompactSpace
-- gao-space: fully-t4 = false
public theorem cert19397b0fc36f3e8a : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_fullyT4Space
-- gao-space: homogeneous = false
public theorem certc5ab7dbe09365ad3 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_homogeneous
-- gao-space: hyperconnected = true
public theorem cert5e307a075fdeba84 : PreirreducibleSpace TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: locally-compact = true
public theorem certf203cdb063863a82 : LocallyCompactSpace TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: locally-path-connected = false
public theorem cert00f2360993be56a3 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_locallyPathConnectedSpace
-- gao-space: second-category = false
public theorem certbbba3582408d777e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) :=
    fun h ↦ h TopologyByExample.Gao.isMeagre_univ
-- gao-space: second-countable = true
public theorem cert6e2339d5cf77b2bf : SecondCountableTopology TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: simply-connected = true
public theorem certd73151b5672a184a : SimplyConnectedSpace TopologyByExample.Gao.Space :=
    TopologyByExample.HomotopyMore.gaoSimple
-- gao-space: t0 = true
public theorem cert43cac4ed40dad903 : T0Space TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: ultraconnected = true
public theorem cert91c8683962e87e6f : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space :=
    inferInstance
-- Result gao-space/point-closures: Closures of individual words
noncomputable example := @TopologyByExample.Gao.closure_singleton
assert_standard_axioms TopologyByExample.Gao.closure_singleton
-- Result gao-space/compact-subsets: Compact subsets
noncomputable example := @TopologyByExample.Gao.isCompact_iff_bddBelow
assert_standard_axioms TopologyByExample.Gao.isCompact_iff_bddBelow
-- Result gao-space/paths-above-a-cut: Paths above a fixed length
noncomputable example := @TopologyByExample.Gao.label_eq_endpoints
assert_standard_axioms TopologyByExample.Gao.label_eq_endpoints
-- Result gao-space/noncontractibility: Noncontractibility
noncomputable example := @TopologyByExample.Gao.not_contractibleSpace
assert_standard_axioms TopologyByExample.Gao.not_contractibleSpace
-- Condition nonempty of gao-space
public theorem cert68374b0947ec3089 : Nonempty TopologyByExample.Gao.Space :=
    inferInstance
-- Condition nontrivial of gao-space
public theorem certec93e34dd65cc436 : Nontrivial TopologyByExample.Gao.Space :=
    inferInstance
-- indiscrete-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteIrrationalExtension := inferInstance
-- indiscrete-irrational-extension: baire = true
public theorem cert0181efbbc46591d9 : BaireSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.baireSpace
-- indiscrete-irrational-extension: biconnected = false
public theorem cert1563af8fb582ec33 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteIrrationalExtension.denseTrace
-- indiscrete-irrational-extension: connected = true
public theorem certae46663bd663c13b : PreconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.preconnectedSpace
-- indiscrete-irrational-extension: cut-point-space = true
public theorem cert38da39ce07be5e6c : TopologyByExample.CutPointSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteExtension.cutPointSpace
-- indiscrete-irrational-extension: has-countable-dispersion-set = true
public theorem certa2516ac97585c91e : TopologyByExample.HasCountableDispersionSet TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.indiscreteIrrationalExtension_hasCountableDispersionSet
-- indiscrete-irrational-extension: locally-connected = false
public theorem certc317e2a029c7e798 : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_locallyConnectedSpace
-- indiscrete-irrational-extension: locally-pseudometrizable = false
public theorem cert98edd4098daacdd1 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_locallyPseudoMetrizable
-- indiscrete-irrational-extension: metacompact = true
public theorem certdff209d64945c002 : TopologyByExample.MetacompactSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.metacompactSpace
-- indiscrete-irrational-extension: pseudocompact = false
public theorem certb9d9268815caf60d : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_pseudocompactSpace
-- indiscrete-irrational-extension: second-countable = true
public theorem cert836914877e389526 : SecondCountableTopology TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.secondCountableTopology
-- indiscrete-irrational-extension: semiregular = false
public theorem certd406bded369ce57e : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_semiregularSpace
-- indiscrete-irrational-extension: sigma-compact = false
public theorem cert9824a6ddadd79427 : ¬(SigmaCompactSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_sigmaCompactSpace
-- indiscrete-irrational-extension: sigma-relatively-compact = true
public theorem cert60f1f4f1104a0e8d : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.CoverGames.indiscrete_irrational
-- indiscrete-irrational-extension: submetrizable = true
public theorem cert1f09af7bf2398c08 : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.submetrizableSpace
-- indiscrete-irrational-extension: totally-path-disconnected = true
public theorem cert1ac5e4702cea6f8e : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.totallyPathDisconnectedSpace
-- Result indiscrete-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.closure_eq
-- Result indiscrete-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of indiscrete-irrational-extension
public theorem cert64d3e91c72988730 : Nonempty TopologyByExample.IndiscreteIrrationalExtension :=
    inferInstance
-- infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.InfiniteBroom := inferInstance
-- infinite-broom: completely-metrizable = true
public theorem certe4e1b2e52bb4ee71 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
-- infinite-broom: connected = true
public theorem cert887818ec8f0ec406 : PreconnectedSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.preconnectedSpace
-- infinite-broom: cut-point-space = false
public theorem cert16de16cdc0481903 : ¬(TopologyByExample.CutPointSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.CutMore.broomEnd
-- infinite-broom: embeddable-in-euclidean-space = true
public theorem cert460ad6334a840df3 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteBroom :=
    TopologyByExample.EuclideanEmbeddable.planar
-- infinite-broom: embeddable-in-real-line = false
public theorem cert03b94ed1cb077a28 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
-- infinite-broom: finitely-many-orbits = true
public theorem certe901594b810a5c2e : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.HomeoGroups.BroomOrbits.infinite_finitelyManyOrbits
-- infinite-broom: fixed-point-property = false
public theorem cert6f879c5bbdd6dc66 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
-- infinite-broom: has-countable-dispersion-set = true
public theorem certb5dd1fdcb7819ce4 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom :=
    TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
-- infinite-broom: has-cut-point = true
public theorem certc01652dc9d5b9369 : TopologyByExample.HasCutPoint TopologyByExample.InfiniteBroom :=
    TopologyByExample.CutMore.broom
-- infinite-broom: homogeneous = false
public theorem certe1b4dcad46363eba : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
-- infinite-broom: locally-connected = false
public theorem certbd32bc200b880aeb : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
-- infinite-broom: path-connected = false
public theorem certe4e2ad58fff90ae6 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
-- infinite-broom: rigid = false
public theorem cert4b8bfc0f5e024107 : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
-- infinite-broom: semilocally-simply-connected = true
public theorem cert35d86399de321eb3 : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.InfiniteBroom) :=
    TopologyByExample.HomotopyMore.broom
-- infinite-broom: sigma-compact = true
public theorem certf34175f80f6ffd3c : SigmaCompactSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.sigmaCompactSpace
-- infinite-broom: sigma-connected = true
public theorem cert40a1c4e2e71bf265 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.InfiniteBroom :=
    TopologyByExample.RadialMore.broom
-- infinite-broom: totally-path-disconnected = false
public theorem cert346b3060ed5222a4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
-- infinite-broom: weakly-locally-compact = false
public theorem certc7ec3abf896e039c : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
-- Result infinite-broom/closure: The closure of the infinite broom is the closed infinite broom
noncomputable example := @TopologyByExample.Broom.closure_infiniteBroom
assert_standard_axioms TopologyByExample.Broom.closure_infiniteBroom
-- Condition nonempty of infinite-broom
public theorem cert7e8f0cf107c2116c : Nonempty TopologyByExample.InfiniteBroom :=
    inferInstance
-- irregular-lattice-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
-- irregular-lattice-bernstein-space: cardinality-c = true
public theorem cert93cf477690b7e959 : Cardinal.mk TopologyByExample.IrregularLatticeBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_cardinality_c
-- irregular-lattice-bernstein-space: connected = true
public theorem cert5ee6ca5cca662d66 : PreconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: countably-metacompact = true
public theorem certb6abf9b5602ef373 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.countablyMetacompactSpace
-- irregular-lattice-bernstein-space: frechet-urysohn = false
public theorem certdf4c1a5274bcd4c1 : ¬(FrechetUrysohnSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_frechetUrysohnSpace
-- irregular-lattice-bernstein-space: functionally-hausdorff = true
public theorem cert39b6d28f44fe51d7 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: has-countable-dispersion-set = false
public theorem cert2dddd211f66b6528 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_hasCountableDispersionSet
-- irregular-lattice-bernstein-space: lindelof = true
public theorem cert1358019829bf39d4 : LindelofSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_lindelofSpace
-- irregular-lattice-bernstein-space: locally-connected = true
public theorem cert98f5bb0f98aa4172 : LocallyConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: pseudocompact = false
public theorem cert8c5487f5e9905c68 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_pseudocompactSpace
-- irregular-lattice-bernstein-space: regular = false
public theorem certefd5822e77d5692d : ¬(RegularSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.IrregularLatticeBernsteinSpace.not_regularSpace
-- irregular-lattice-bernstein-space: second-category = false
public theorem cert2f350431fa6b8b46 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IrregularLatticeBernsteinSpace)) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_secondCategory
-- irregular-lattice-bernstein-space: semiregular = true
public theorem cert29f5cf112a59c96a : TopologyByExample.SemiregularSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_semiregularSpace
-- irregular-lattice-bernstein-space: separable = true
public theorem cert24ff1e3f551207ae : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_separableSpace
-- irregular-lattice-bernstein-space: sequential = true
public theorem certe0b5ad038c0f2a1f : SequentialSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_sequentialSpace
-- irregular-lattice-bernstein-space: sigma-compact = false
public theorem cert2a4524e05e6b5f8f : ¬(SigmaCompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_sigmaCompactSpace
-- irregular-lattice-bernstein-space: totally-path-disconnected = true
public theorem certd1141aa2738be238 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- Condition nonempty of irregular-lattice-bernstein-space
public theorem certc311a8d938ad0347 : Nonempty TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.nonempty
-- Condition nontrivial of irregular-lattice-bernstein-space
public theorem cert5214ebcaa9da2a60 : Nontrivial TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.nontrivial
-- k-modified-miller-biconnected-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) := inferInstance
-- k-modified-miller-biconnected-set: biconnected = true
public theorem cert421e424d9ae3f72a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.biconnectedSpace required_pos_ch
-- k-modified-miller-biconnected-set: countably-metacompact = true
public theorem cert195e55d37e1bcc41 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.countablyMetacompactSpace required_pos_ch
-- k-modified-miller-biconnected-set: functionally-hausdorff = true
public theorem cert1b3ab2e798ca29dd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.functionallyHausdorffSpace required_pos_ch
-- k-modified-miller-biconnected-set: has-countable-dispersion-set = true
public theorem certc70d05b5c56e3507 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.hasCountableDispersionSet required_pos_ch
-- k-modified-miller-biconnected-set: has-dispersion-point = false
public theorem cert0b61d0ad6306f265 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.not_hasDispersionPoint required_pos_ch
-- k-modified-miller-biconnected-set: pseudocompact = false
public theorem cert362e3f770afc6296 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_pseudocompactSpace required_pos_ch
-- k-modified-miller-biconnected-set: regular = false
public theorem certa6cb3395897baa3d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.not_regularSpace required_pos_ch
-- k-modified-miller-biconnected-set: second-countable = true
public theorem cert41ccb7895c761a4b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.secondCountableTopology required_pos_ch
-- k-modified-miller-biconnected-set: semiregular = false
public theorem cert8e8f98bcbd5bd897 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_semiregularSpace required_pos_ch
-- k-modified-miller-biconnected-set: sigma-compact = false
public theorem cert59ce71ab6849a897 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_sigmaCompactSpace required_pos_ch
-- Condition nonempty of k-modified-miller-biconnected-set
public theorem certb8808b014193116f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.nonempty required_pos_ch
-- Condition nontrivial of k-modified-miller-biconnected-set
public theorem cert4a5397b328f42578 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.nontrivial required_pos_ch
-- klein-bottle-cross-rp2
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) := inferInstance
-- klein-bottle-cross-rp2: euler-characteristic-zero = true
public theorem cert9d31457dba25c12a : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.eulerProduct
-- klein-bottle-cross-rp2: torsion-free-homology = false
public theorem cert8e707ee580908734 : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.homology
-- klein-bottle-cross-rp2: trivial-first-homology = false
public theorem cert3b25e123e9d5e801 : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.firstHomology
-- knaster-balogh-bouquet
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Bouquet := inferInstance
-- knaster-balogh-bouquet: baire = true
public theorem cert42c57862c47dbc52 : BaireSpace TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-balogh-bouquet: cardinality-c = true
public theorem certbf623e50b21011b8 : Cardinal.mk TopologyByExample.Balogh.Bouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.balogh_card
-- knaster-balogh-bouquet: closed-discrete-continuum = true
public theorem cert5101873eaba5bad5 : ∃ s : Set TopologyByExample.Balogh.Bouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.BouquetClassical.balogh_large
-- knaster-balogh-bouquet: completely-normal = true
public theorem certe1950496ae0a2135 : CompletelyNormalSpace TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-balogh-bouquet: countable-chain-condition = false
public theorem cert8e9a6ebe09981152 : ¬(∀ S : Set (Set TopologyByExample.Balogh.Bouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.balogh_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-balogh-bouquet: countable-dimensional = true
public theorem cert6689e1a3c29e1cd1 : TopologyByExample.CountableDimensionalSpace TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-balogh-bouquet: countably-metacompact = false
public theorem certd123834d8c7b2185 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.Balogh.not_countablyMetacompactBouquet
-- knaster-balogh-bouquet: has-dispersion-point = true
public theorem certb44e7c0abf8d8da9 : TopologyByExample.HasDispersionPoint TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-balogh-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert731c1f29a412f82a : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-balogh-bouquet: second-category = true
public theorem cert799231a1fe810ca0 : ¬ IsMeagre (Set.univ : Set TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.MainClosures.baloghBouquet_not_isMeagre_univ
-- knaster-balogh-bouquet: sequentially-discrete = false
public theorem certf2602ac620e1c889 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.MainClosures.baloghBouquet_not_sequentiallyDiscreteSpace
-- knaster-balogh-bouquet: t2 = true
public theorem cert2796f73ca099071a : T2Space TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- Condition nonempty of knaster-balogh-bouquet
public theorem cert6262dd1dc816c607 : Nonempty TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- Condition nontrivial of knaster-balogh-bouquet
public theorem cert7bcf23fe26289bfa : Nontrivial TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-tychonoff-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterTychonoffPlankBouquet := inferInstance
-- knaster-tychonoff-plank-bouquet: baire = true
public theorem cert19da1d1795cf3023 : BaireSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-tychonoff-plank-bouquet: cardinality-c = true
public theorem cert2743b008758736c0 : Cardinal.mk TopologyByExample.KnasterTychonoffPlankBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.plank_card
-- knaster-tychonoff-plank-bouquet: completely-normal = false
public theorem cert16ce735b18c244ba : ¬(CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.KnasterTychonoffPlankBouquet.not_completelyNormalSpace
-- knaster-tychonoff-plank-bouquet: countable-chain-condition = false
public theorem certaf53ac0b4915f6ae : ¬(∀ S : Set (Set TopologyByExample.KnasterTychonoffPlankBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-tychonoff-plank-bouquet: countable-dimensional = true
public theorem certe7eab0b4cc542729 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-tychonoff-plank-bouquet: countable-extent = false
public theorem certc4b4078c6e228058 : ¬(∀ s : Set TopologyByExample.KnasterTychonoffPlankBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-tychonoff-plank-bouquet: countable-tightness = false
public theorem cert4dc6af8b92ddf24e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.BouquetClassical.plank_not_tight
-- knaster-tychonoff-plank-bouquet: countably-metacompact = true
public theorem certb8756e223beb4a31 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.countablyMetacompactSpace
-- knaster-tychonoff-plank-bouquet: has-dispersion-point = true
public theorem cert3653197179554dbf : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.hasDispersionPoint
-- knaster-tychonoff-plank-bouquet: has-nontrivial-convergent-sequence = true
public theorem certa98f7593d8dc63db : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-tychonoff-plank-bouquet: lindelof = false
public theorem cert0c0b921ca1464b23 : ¬(LindelofSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_lindelofSpace
-- knaster-tychonoff-plank-bouquet: normal = true
public theorem cert105e8158fc0f5280 : NormalSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.normalSpace
-- knaster-tychonoff-plank-bouquet: paracompact = true
public theorem cert1a9ea7ad20866058 : ParacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.CompactParacompactProfiles.knasterTychonoffPlankBouquet_paracompactSpace
-- knaster-tychonoff-plank-bouquet: radial = false
public theorem certed9f7f88464f423d : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.BouquetClassical.plank_not_radial
-- knaster-tychonoff-plank-bouquet: second-category = true
public theorem certd3091bfa63875302 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_isMeagre_univ
-- knaster-tychonoff-plank-bouquet: sequentially-discrete = false
public theorem cert889d8c2dcf581aa0 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_sequentiallyDiscreteSpace
-- knaster-tychonoff-plank-bouquet: t2 = true
public theorem certb533b7ffb2b55c4d : T2Space TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.t2Space
-- Condition nonempty of knaster-tychonoff-plank-bouquet
public theorem certaa3bdd9d8943c4db : Nonempty TopologyByExample.KnasterTychonoffPlankBouquet :=
    inferInstance
-- Condition nontrivial of knaster-tychonoff-plank-bouquet
public theorem certc66b861c4d3d9893 : Nontrivial TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.nontrivial
-- kunen-ch-corson-diag-quot-prod-seq
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-diag-quot-prod-seq: cardinality-c = true
public theorem certf3b97b23262aa138 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorsonDiagQuotProdSeq_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-diag-quot-prod-seq: compact = true
public theorem cert3b8259cadda9b549 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.compactSpace
-- kunen-ch-corson-diag-quot-prod-seq: completely-normal = false
public theorem certaf373f897e552b6d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_completelyNormalSpace
-- kunen-ch-corson-diag-quot-prod-seq: corson-compact = true
public theorem cert0d5883b93adb15ef (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.corsonCompactSpace
-- kunen-ch-corson-diag-quot-prod-seq: countable-chain-condition = true
public theorem cert19837c4877384266 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.ccc
-- kunen-ch-corson-diag-quot-prod-seq: first-countable = false
public theorem cert3beef196f6b88c7f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_firstCountableTopology
-- kunen-ch-corson-diag-quot-prod-seq: separable = false
public theorem certa32149240eefef25 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_separableSpace
-- kunen-ch-corson-diag-quot-prod-seq: t2 = true
public theorem cert83786adb500c7682 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.t2Space
-- kunen-ch-corson-diag-quot-prod-seq: weight-at-most-c = true
public theorem certf9af770d75294c41 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.weightAtMostContinuum
-- kunen-ch-corson-diag-quot-prod-seq: zero-dimensional = true
public theorem certe650a9972abf9dfc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-diag-quot-prod-seq
public theorem cert63fa1f3483da4f08 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.nonempty
-- Condition nontrivial of kunen-ch-corson-diag-quot-prod-seq
public theorem cert8fd32c603151b609 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.nontrivial
-- large-cocountable-attachment-unit-interval
noncomputable example : TopologicalSpace TopologyByExample.CocountableAttachment.Large := inferInstance
-- large-cocountable-attachment-unit-interval: cardinality-at-most-2-to-c = false
public theorem certd5e3753e38be05c5 : ¬(Cardinal.mk TopologyByExample.CocountableAttachment.Large ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CocountableAttachment.Large.large
-- large-cocountable-attachment-unit-interval: hereditarily-lindelof = true
public theorem cert30b1f4b8cda0b461 : HereditarilyLindelofSpace TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- large-cocountable-attachment-unit-interval: homogeneous = false
public theorem cert5dc812a0c1d4f0f0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CocountableAttachment.Large) :=
    TopologyByExample.CocountableAttachment.Large.not_homogeneous
-- large-cocountable-attachment-unit-interval: hyperconnected = true
public theorem cert1c6fca73997867f9 : PreirreducibleSpace TopologyByExample.CocountableAttachment.Large :=
    TopologyByExample.CocountableAttachment.Large.preirreducibleSpace
-- large-cocountable-attachment-unit-interval: kc-square = true
public theorem certd0e98493c873f5ef : TopologyByExample.KCSquare TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- large-cocountable-attachment-unit-interval: totally-path-disconnected = false
public theorem cert5d9f6a46cf3a038c : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CocountableAttachment.Large) :=
    TopologyByExample.CocountableAttachment.Large.not_totallyPathDisconnected
-- Condition nonempty of large-cocountable-attachment-unit-interval
public theorem cert5129bd7890106291 : Nonempty TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- list-wedge-large-discrete-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Large := inferInstance
-- list-wedge-large-discrete-bouquet: cardinality-at-most-2-to-c = false
public theorem cert92c9327cec09c986 : ¬(Cardinal.mk TopologyByExample.ListWedge.Large ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.ListWedge.Large.not_cardinalityAtMostTwoToContinuum
-- list-wedge-large-discrete-bouquet: fixed-point-property = false
public theorem cert1da9e49e46c64bda : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Large) :=
    TopologyByExample.ListWedge.Large.not_fixedPointProperty
-- list-wedge-large-discrete-bouquet: has-dispersion-point = true
public theorem cert17c3c6ea8c15b895 : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Large :=
    inferInstance
-- list-wedge-large-discrete-bouquet: lindelof = false
public theorem certd462e4cfdf153aee : ¬(LindelofSpace TopologyByExample.ListWedge.Large) :=
    TopologyByExample.ListWedge.Large.not_lindelofSpace
-- list-wedge-large-discrete-bouquet: t1 = true
public theorem certb64511af63685863 : T1Space TopologyByExample.ListWedge.Large :=
    inferInstance
-- Condition nonempty of list-wedge-large-discrete-bouquet
public theorem cert77651974608996b0 : Nonempty TopologyByExample.ListWedge.Large :=
    inferInstance
-- luzin-comb-compact
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) := inferInstance
-- luzin-comb-compact: arc-connected = true
public theorem cert2f51e492af861ed5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ArcConnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.arcConnectedSpace
-- luzin-comb-compact: cardinality-at-most-c = true
public theorem certac873fb97936a327 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCombCompact.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.LuzinCombCompact.cardinalityAtMostContinuum
-- luzin-comb-compact: compact = true
public theorem certe73bf29fd4f63ca9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.compactSpace
-- luzin-comb-compact: completely-normal = true
public theorem cert7998c51e79c630ad (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.completelyNormalSpace
-- luzin-comb-compact: connected = true
public theorem cert80b04fc7d9658984 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.preconnectedSpace
-- luzin-comb-compact: first-countable = true
public theorem certfad91e033d3922b7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.firstCountableTopology
-- luzin-comb-compact: has-countable-dispersion-set = false
public theorem certcdd4e2a4129c505e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.not_hasCountableDispersionSet
-- luzin-comb-compact: hereditarily-paracompact = false
public theorem cert77e0bc96d2cc61b7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.LuzinCombCompact.not_hereditarilyParacompactSpace
-- luzin-comb-compact: hereditarily-separable = true
public theorem cert0983037f0fb95171 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.hereditarilySeparableSpace
-- luzin-comb-compact: locally-connected = false
public theorem certb02a3c049918e341 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.not_locallyConnectedSpace
-- luzin-comb-compact: t2 = true
public theorem certb794aaf51bf61369 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.t2Space
-- luzin-comb-compact: weight-at-most-c = true
public theorem cert4eabe1462f5a7486 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.weightAtMostContinuum
-- Condition nonempty of luzin-comb-compact
public theorem cert75d7b7e80c4e0911 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.nonempty
-- Condition nontrivial of luzin-comb-compact
public theorem cert597b25aafd91bf82 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.nontrivial
-- measure-algebra-stone-space
noncomputable example : TopologicalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := inferInstance
-- measure-algebra-stone-space: compact = true
public theorem cert295639817bf6b5ea : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
-- measure-algebra-stone-space: countable-chain-condition = true
public theorem certa713653031f46294 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
-- measure-algebra-stone-space: extremally-disconnected = true
public theorem cert2a99815e63da4183 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
-- measure-algebra-stone-space: finite = false
public theorem certcea3e20fbd51086e : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
    TopologyByExample.MeasureAlgebraStoneSpace.not_finite
-- measure-algebra-stone-space: separable = false
public theorem certbfdbdd57ee30999c : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
    TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
-- measure-algebra-stone-space: t2 = true
public theorem cert4aa95c92da08f909 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.t2Space
-- measure-algebra-stone-space: weight-at-most-c = true
public theorem cert4cf2a763dbc61ceb : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
-- Condition nonempty of measure-algebra-stone-space
public theorem certf51f394c80e3e34c : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.nonempty
-- Condition nontrivial of measure-algebra-stone-space
public theorem cert2243854a0b20c9ae : Nontrivial TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.nontrivial
-- miller-mad-psi-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) := inferInstance
-- miller-mad-psi-attachment: biconnected = true
public theorem certbda81f968cac22ed (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.biconnectedSpace required_pos_ch
-- miller-mad-psi-attachment: completely-regular = true
public theorem certfb4c8ec3e19a9e1b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.completelyRegularSpace required_pos_ch
-- miller-mad-psi-attachment: countably-metacompact = true
public theorem cert605af9532b26127c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.countablyMetacompactSpace required_pos_ch
-- miller-mad-psi-attachment: countably-paracompact = false
public theorem certf5192d9548bbc07c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_not_countablyParacompactSpace required_pos_ch
-- miller-mad-psi-attachment: first-countable = true
public theorem cert08521497396945cf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_firstCountableTopology required_pos_ch
-- miller-mad-psi-attachment: has-countable-dispersion-set = true
public theorem certf7008196bc33234b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_hasCountableDispersionSet required_pos_ch
-- miller-mad-psi-attachment: has-dispersion-point = false
public theorem cert29e988f43e644c9a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.not_hasDispersionPoint required_pos_ch
-- miller-mad-psi-attachment: normal = false
public theorem cert38612b28265957d9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.not_normalSpace required_pos_ch
-- miller-mad-psi-attachment: pseudocompact = false
public theorem cert16cdb0eac9225cc5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_not_pseudocompactSpace required_pos_ch
-- miller-mad-psi-attachment: separable = true
public theorem certec491cd3d437af93 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_separableSpace required_pos_ch
-- miller-mad-psi-attachment: t2 = true
public theorem cert99591df992d8f9fd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.t2Space required_pos_ch
-- Condition nonempty of miller-mad-psi-attachment
public theorem cert29eb6b3eaa091ffe (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.nonempty required_pos_ch
-- Condition nontrivial of miller-mad-psi-attachment
public theorem cert5c2eb6c474d8cc8d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.nontrivial required_pos_ch
-- miller-nyikos-two-limit-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-two-limit-blowup: biconnected = true
public theorem certc6005a3cfbe7487b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: cardinality-c = true
public theorem certac3928198d1621a7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.cardinality_eq_continuum required_pos_diamond
-- miller-nyikos-two-limit-blowup: coherent = false
public theorem cert2b1972f93c947a74 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_coherentSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: countably-metacompact = false
public theorem cert3b878d56adf37947 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: first-countable = true
public theorem certa546c8e673fb1381 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-two-limit-blowup: has-countable-dispersion-set = true
public theorem cert7e4c8e39b7b1c079 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-two-limit-blowup: has-dispersion-point = false
public theorem cert7a25ad904ee8fb8d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-two-limit-blowup: lindelof = false
public theorem cert548910e0ca89e1d3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: pseudocompact = false
public theorem cert4be74380199e93ee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: separable = true
public theorem certdfe9293cdd7c2df8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: strongly-connected = false
public theorem cert6f1cbc7e5c6d42ca (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: t1 = true
public theorem certcbe9a23d9e8bd80c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.t1Space required_pos_diamond
-- miller-nyikos-two-limit-blowup: t2 = false
public theorem cert4f94410bf2f68478 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_t2Space required_pos_diamond
-- miller-nyikos-two-limit-blowup: weakly-locally-compact = false
public theorem cert116d1d6d8d7c56b9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_weaklyLocallyCompactSpace required_pos_diamond
-- Condition nonempty of miller-nyikos-two-limit-blowup
public theorem cert1503541b8a9f8567 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-two-limit-blowup
public theorem certfe4e69442c2fd2fa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nontrivial required_pos_diamond
-- miller-power-sorgenfrey-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) := inferInstance
-- miller-power-sorgenfrey-blowup: biconnected = true
public theorem cert789bf4abbcb64d45 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.biconnectedSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: cardinality-c = false
public theorem cert1aa93ee78148b593 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_card_c required_pos_ch
-- miller-power-sorgenfrey-blowup: completely-regular = true
public theorem cert6e6331906e366f8e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.completelyRegularSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: countable-tightness = false
public theorem cert8f19ae9295ee4408 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_countablyTightSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: countably-metacompact = false
public theorem cert7a2a5bc48d8fce81 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: has-countable-dispersion-set = true
public theorem cert3eddeec21a38bc65 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_hasCountableDispersionSet required_pos_ch
-- miller-power-sorgenfrey-blowup: has-dispersion-point = false
public theorem cert7528d3f60201407e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-sorgenfrey-blowup: normal = false
public theorem cert3c92a5405a04b4e2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_normalSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: pseudocompact = false
public theorem certd0c26df7761f4147 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_pseudocompactSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: separable = true
public theorem certebe24b3908be4206 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_separableSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: sequentially-discrete = false
public theorem cert2813df8add66fbfd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: t2 = true
public theorem cert103af91be60cd4e8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-sorgenfrey-blowup
public theorem cert17b87118ed4a943e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-sorgenfrey-blowup
public theorem cert25cbeeee0ad877d6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.nontrivial required_pos_ch
-- nyikos-bella-ch-radial
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) := inferInstance
-- nyikos-bella-ch-radial: cardinality-at-most-c = true
public theorem certc1cf3eb8a60c824b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.NyikosBellaChRadial.cardinalityAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial: cardinality-c = true
public theorem cert45a69d258f7cfe9a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nyikosBellaChRadial_cardinalityContinuum required_pos_ch
-- nyikos-bella-ch-radial: compact = true
public theorem cert4bc4661841501fa1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.compactSpace required_pos_ch
-- nyikos-bella-ch-radial: completely-normal = false
public theorem certc6a395146336205d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_completelyNormalSpace required_pos_ch
-- nyikos-bella-ch-radial: countable-tightness = false
public theorem cert108e36676f1e3a7b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_countablyTightSpace required_pos_ch
-- nyikos-bella-ch-radial: hereditarily-separable = false
public theorem certc2ed3f9cb163eb27 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_hereditarilySeparableSpace required_pos_ch
-- nyikos-bella-ch-radial: radial = true
public theorem cert559665400635b394 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.radialSpace required_pos_ch
-- nyikos-bella-ch-radial: scattered = true
public theorem certf172ef8167cb43ee (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.scatteredSpace required_pos_ch
-- nyikos-bella-ch-radial: separable = true
public theorem cert9f56e6583d8f3cf0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.separableSpace required_pos_ch
-- nyikos-bella-ch-radial: t2 = true
public theorem cert3e4f9c20d8f31d39 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.t2Space required_pos_ch
-- nyikos-bella-ch-radial: weight-at-most-c = true
public theorem certc667b981a0833085 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.weightAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial: zero-dimensional = true
public theorem cert65af589c1ca57828 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.zeroDimensionalSpace required_pos_ch
-- Condition nonempty of nyikos-bella-ch-radial
public theorem certcb6878a378ba580d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.nonempty required_pos_ch
-- Condition nontrivial of nyikos-bella-ch-radial
public theorem cert54ff0616f62c10bd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.nontrivial required_pos_ch
-- omega-one-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) := inferInstance
-- omega-one-succ-scott
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
-- omega-one-succ-scott: arc-connected = false
public theorem cert999ade447a36d19b : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_arcConnectedSpace
-- omega-one-succ-scott: b-space = true
public theorem cert43a30ab5ab8b6c2b : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: cardinality-at-most-2-to-c = true
public theorem certf122eb13c14eb3c5 : Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOneSuccScottSpace_cardinality_at_most
-- Case 1 of omega-one-succ-scott/cardinality-c: ch → cardinality-c = true
public theorem cert85c12441a2dafe71 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 2 of omega-one-succ-scott/cardinality-c: ~ch → cardinality-c = false
public theorem certa85fc5f552e81064 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 1 of omega-one-succ-scott/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certad320ef12cb852e8 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 2 of omega-one-succ-scott/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert8fa99134ab400b7d : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- omega-one-succ-scott: completely-normal = true
public theorem cert0d205e5f8e96d089 : CompletelyNormalSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.omegaOneSuccScottSpace_completelyNormalSpace
-- omega-one-succ-scott: countable-tightness = false
public theorem certb340f79375ef397b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_countablyTightSpace
-- omega-one-succ-scott: countable = false
public theorem cert7f1513d6c3a3935b : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_countable
-- omega-one-succ-scott: d-space = true
public theorem cert58814d46bdeb0ccb : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: first-countable = false
public theorem cert7439242ae753c8a7 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
-- omega-one-succ-scott: has-countable-dispersion-set = false
public theorem certf6b20ba391eae4d4 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_hasCountableDispersionSet
-- omega-one-succ-scott: hyperconnected = true
public theorem certd24166e8d8971bad : PreirreducibleSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.OmegaOneSuccScottSpace.preirreducibleSpace
-- omega-one-succ-scott: noetherian = true
public theorem certb8e4c198baa91e96 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: scattered = false
public theorem cert0de5708a8621da8d : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_scatteredSpace
-- omega-one-succ-scott: separable = true
public theorem certbd80b5a2cd7966df : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.omegaOneSuccScottSpace_separableSpace
-- omega-one-succ-scott: t-d = false
public theorem cert47979b7111dce6d3 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
-- omega-one-succ-scott: t0 = true
public theorem certb204c4d5a874e330 : T0Space TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: ultraconnected = true
public theorem cert849c11d3fba8649c : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.OmegaOneSuccScottSpace.ultraconnectedSpace
-- Condition nonempty of omega-one-succ-scott
public theorem cert0ac0d59219092c17 : Nonempty TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-tail-circle-plus-point
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailCirclePlusPoint := inferInstance
-- omega-one-tail-circle-plus-point: arc-connected = false
public theorem cert7dc7225e91b159ba : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_arcConnectedSpace
-- omega-one-tail-circle-plus-point: biconnected = false
public theorem certe29af0eb558bebf2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_biconnectedSpace
-- omega-one-tail-circle-plus-point: cardinality-c = true
public theorem certfe9774b91f465bd9 : Cardinal.mk TopologyByExample.OmegaOneTailCirclePlusPoint = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.card_c
-- omega-one-tail-circle-plus-point: coherent = true
public theorem cert937deda921f06e38 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.coherent
-- omega-one-tail-circle-plus-point: compact = false
public theorem certbdcb1741cfd449aa : ¬(CompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_compactSpace
-- omega-one-tail-circle-plus-point: completely-normal = true
public theorem certd1080110580c8b62 : CompletelyNormalSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.completelyNormalSpace
-- omega-one-tail-circle-plus-point: contractible = true
public theorem cert69a352c83526618d : ContractibleSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-circle-plus-point: countably-compact = true
public theorem cert4f16e916d3d4b811 : CountablyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.countablyCompactSpace
-- omega-one-tail-circle-plus-point: extremally-disconnected = false
public theorem cert60433f1364bb47ba : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.not_extremallyDisconnected
-- omega-one-tail-circle-plus-point: finitely-many-orbits = false
public theorem cert70fde02c6c9f582a : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-circle-plus-point: first-countable = true
public theorem cert958a0c405815c669 : FirstCountableTopology TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.firstCountable
-- omega-one-tail-circle-plus-point: h-space = true
public theorem cert3927c6833e7cf493 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-circle-plus-point: has-countable-dispersion-set = false
public theorem certf92bc51c5dd64074 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-circle-plus-point: homeomorphism-fixed-point-property = true
public theorem certf83759ced24bb253 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-circle-plus-point: locally-compact = true
public theorem certb8d6d3f868383332 : LocallyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.locallyCompact
-- omega-one-tail-circle-plus-point: locally-path-connected = true
public theorem cert58ed445a4bfd8806 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.locallyPathConnectedSpace
-- omega-one-tail-circle-plus-point: locally-relatively-compact = false
public theorem certa57d6d3f1ef5545f : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-circle-plus-point: omega-bounded = false
public theorem certedbbe5a1861c519f : ¬(∀ s : Set TopologyByExample.OmegaOneTailCirclePlusPoint, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-circle-plus-point: scattered = false
public theorem certfe5d7c7851afa19a : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_scatteredSpace
-- omega-one-tail-circle-plus-point: second-category = true
public theorem cert1a052f5bb84779dc : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.secondCategory
-- omega-one-tail-circle-plus-point: semiregular = false
public theorem cert3d2a5f142e415c62 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-circle-plus-point: separable = true
public theorem certb9991c217f26b718 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.separable
-- omega-one-tail-circle-plus-point: sequentially-compact = true
public theorem cert60a5a638bdc294ec : SeqCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-circle-plus-point: t0 = true
public theorem cert8e7f32e63b39e383 : T0Space TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.t0Space
-- omega-one-tail-circle-plus-point: ultraconnected = true
public theorem cert213542ad4422c80b : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.ultraconnectedSpace
-- omega-one-tail-circle-plus-point: weakly-locally-compact = true
public theorem cert9e4961c9cfe84337 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-circle-plus-point: weight-at-most-c = true
public theorem cert10ab125350e078e8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-circle-plus-point: hereditarily-separable = true
public theorem cert700b6aa9e021183d : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-circle-plus-point
public theorem cert6e8d58b8d787c9fe : Nonempty TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.nonempty
-- Condition nontrivial of omega-one-tail-circle-plus-point
public theorem cert4f15eb1c5cabfac1 : Nontrivial TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.nontrivial
-- omega-one-tail-half-disc
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHalfDisc := inferInstance
-- omega-one-tail-half-disc: arc-connected = true
public theorem cert6c7b153aa581bc41 : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.arcConnectedSpace
-- omega-one-tail-half-disc: biconnected = false
public theorem certd84946cb71072f5d : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_biconnectedSpace
-- omega-one-tail-half-disc: cardinality-c = true
public theorem cert243eab263615643e : Cardinal.mk TopologyByExample.OmegaOneTailHalfDisc = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.card_c
-- omega-one-tail-half-disc: coherent = true
public theorem cert503a35eb1a9700dc : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.coherent
-- omega-one-tail-half-disc: compact = false
public theorem certaac349b0da423054 : ¬(CompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_compactSpace
-- omega-one-tail-half-disc: completely-normal = false
public theorem certf1b067b8344f3cc4 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_completelyNormalSpace
-- omega-one-tail-half-disc: contractible = true
public theorem certbf1208dc230f4d59 : ContractibleSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-half-disc: countably-compact = true
public theorem certbefa4eaa4426a7fe : CountablyCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.countablyCompactSpace
-- omega-one-tail-half-disc: extremally-disconnected = false
public theorem certc46e00c881608a17 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.not_extremallyDisconnected
-- omega-one-tail-half-disc: finitely-many-orbits = false
public theorem cert903db490c2e55b3c : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-half-disc: first-countable = true
public theorem cert98d571bcd9676021 : FirstCountableTopology TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.firstCountable
-- omega-one-tail-half-disc: h-space = true
public theorem cert840292233a2e92af : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-half-disc: has-countable-dispersion-set = false
public theorem certf9ebc220fb23b565 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-half-disc: homeomorphism-fixed-point-property = true
public theorem cert04e468b48fcb4aa5 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-half-disc: locally-arc-connected = true
public theorem cert7d383c9c18cc8ef8 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.locallyArcConnectedSpace
-- omega-one-tail-half-disc: locally-compact = false
public theorem cert3a324bbf628f9a55 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.not_locallyCompact
-- omega-one-tail-half-disc: locally-relatively-compact = false
public theorem certb29c1658e8a4ff3a : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-half-disc: omega-bounded = false
public theorem cert142d534d0bf68f17 : ¬(∀ s : Set TopologyByExample.OmegaOneTailHalfDisc, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-half-disc: second-category = true
public theorem cert3efb49c5b35367f2 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.secondCategory
-- omega-one-tail-half-disc: semiregular = false
public theorem cert3dfa56893036c654 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-half-disc: separable = true
public theorem cert1d9de751d420b439 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.separable
-- omega-one-tail-half-disc: sequentially-compact = true
public theorem certd70c676377cc5e98 : SeqCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-half-disc: t0 = true
public theorem certae6dfdc25f4ac79c : T0Space TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.t0Space
-- omega-one-tail-half-disc: ultraconnected = true
public theorem cert9b1d7bc9ca471a8f : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.ultraconnectedSpace
-- omega-one-tail-half-disc: weakly-locally-compact = true
public theorem certa8fddbc54ec3e7f9 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-half-disc: lindelof = false
public theorem certece8d60ace9451d8 : ¬(LindelofSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-half-disc: countable-spread = false
public theorem cert89af71819928b9af : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailHalfDisc) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.spread_tail_halfDisc))
-- Condition nonempty of omega-one-tail-half-disc
public theorem cert44d4bc20280728f7 : Nonempty TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.nonempty
-- Condition nontrivial of omega-one-tail-half-disc
public theorem cert31d618d0a3c84063 : Nontrivial TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.nontrivial
-- one-point-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension Unit) := inferInstance
-- one-point-open-extension: subsingleton = false
public theorem certddfb189475df8469 : ¬(Subsingleton (TopologyByExample.OpenExtension Unit)) :=
    mt Cardinal.le_one_iff_subsingleton.mpr (by rw [TopologyByExample.Cardinals.Sizes.onePointOpenExtension]; norm_num)
-- one-point-open-extension: at-least-three-points = false
public theorem certdba7bd920614816d : ¬(3 ≤ Cardinal.mk (TopologyByExample.OpenExtension Unit)) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointOpenExtension]; norm_num
-- opc-cofinite-with-discrete-tail
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.CofiniteWithDiscreteTail) := inferInstance
-- Condition nonempty of opc-cofinite-with-discrete-tail
public theorem cert123907eabcaca3c4 : Nonempty (OnePoint TopologyByExample.CofiniteWithDiscreteTail) :=
    inferInstance
-- open-extension-branching-chains-scott
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) := inferInstance
-- Condition nonempty of open-extension-branching-chains-scott
public theorem certc1fe1aee87a2d683 : Nonempty (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) :=
    inferInstance
-- Condition nontrivial of open-extension-branching-chains-scott
public theorem cert0e6de7ccca9fdab1 : Nontrivial (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) :=
    inferInstance
-- open-rigid-dendrite
noncomputable example : TopologicalSpace TopologyByExample.OpenRigidDendrite := inferInstance
-- open-rigid-dendrite: compact = false
public theorem certfc25591db89d76ea : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_compactSpace
-- open-rigid-dendrite: completely-metrizable = true
public theorem certbd631f222e09cb77 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
-- open-rigid-dendrite: contractible = true
public theorem cert2e8591b169e025e5 : ContractibleSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.contractibleSpace
-- open-rigid-dendrite: embeddable-in-real-line = false
public theorem cert14da8b443f51f65e : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
-- open-rigid-dendrite: fixed-point-property = false
public theorem cert824c4aaf879830f6 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
-- open-rigid-dendrite: has-countable-dispersion-set = true
public theorem certc8c4747e7347369f : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
-- open-rigid-dendrite: locally-compact = true
public theorem cert2d0425e900ab1478 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.locallyCompactSpace
-- open-rigid-dendrite: locally-connected = true
public theorem certe1f691634548a694 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
-- open-rigid-dendrite: rigid = true
public theorem cert8066aa1499a07f2d : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.rigidSpace
-- open-rigid-dendrite: second-countable = true
public theorem cert3bf63c56be1623f2 : SecondCountableTopology TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.secondCountableTopology
-- open-rigid-dendrite: t2 = true
public theorem cert47a43ee4f4a76ff3 : T2Space TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.t2Space
-- Condition nonempty of open-rigid-dendrite
public theorem cert7d227bbd713a0131 : Nonempty TopologyByExample.OpenRigidDendrite :=
    (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
-- Condition nontrivial of open-rigid-dendrite
public theorem cert9b351d07a075d77a : Nontrivial TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.nontrivial
-- rationals-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension ℚ) := inferInstance
-- ray-extension-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionBernsteinCone := inferInstance
-- ray-extension-bernstein-cone: arc-connected = true
public theorem cert87b632b3d679ff72 : TopologyByExample.ArcConnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.arcConnectedSpace
-- ray-extension-bernstein-cone: biconnected = false
public theorem cert8f6a51d6e68eed16 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_biconnectedSpace
-- ray-extension-bernstein-cone: coherent = true
public theorem cert857b7d03c8da3460 : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.coherentSpace
-- ray-extension-bernstein-cone: completely-normal = true
public theorem cert500e34acb6d5d4c6 : CompletelyNormalSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.completelyNormalSpace
-- ray-extension-bernstein-cone: countably-metacompact = false
public theorem cert5d6969963fcbc5bc : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_countablyMetacompactSpace
-- ray-extension-bernstein-cone: has-countable-dispersion-set = false
public theorem cert19a276f6cec8ebd2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_hasCountableDispersionSet
-- ray-extension-bernstein-cone: locally-compact = false
public theorem cert70f87c9e444a2ace : ¬(LocallyCompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_locallyCompactSpace
-- ray-extension-bernstein-cone: locally-connected = true
public theorem certf67475180ae95732 : LocallyConnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.locallyConnectedSpace
-- ray-extension-bernstein-cone: locally-path-connected = false
public theorem certe774d74759b4880e : ¬(LocallyPathConnectedSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_locallyPathConnectedSpace
-- ray-extension-bernstein-cone: locally-relatively-compact = false
public theorem certf9cd215061022821 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_locallyRelativelyCompactSpace
-- ray-extension-bernstein-cone: scattered = false
public theorem certff94d4c2941f1ca8 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_scatteredSpace
-- ray-extension-bernstein-cone: second-countable = true
public theorem cert2935f2cc999f4a1e : SecondCountableTopology TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.secondCountableTopology
-- ray-extension-bernstein-cone: semiregular = false
public theorem cert1515d5941a8876de : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_semiregularSpace
-- ray-extension-bernstein-cone: t0 = true
public theorem cert105e2fe0526b8faf : T0Space TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.t0Space
-- ray-extension-bernstein-cone: ultraconnected = true
public theorem cert63f7063835328be5 : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.ultraconnectedSpace
-- ray-extension-bernstein-cone: weakly-locally-compact = true
public theorem cert18c179d753babecf : WeaklyLocallyCompactSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.weaklyLocallyCompactSpace
-- Condition nonempty of ray-extension-bernstein-cone
public theorem cert416838037984351a : Nonempty TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.nonempty
-- Condition nontrivial of ray-extension-bernstein-cone
public theorem certb5139943d327c750 : Nontrivial TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.nontrivial
-- real-power
noncomputable example : TopologicalSpace (ℕ → ℝ) := inferInstance
-- real-power: admits-topological-group-structure = true
public theorem cert3e988ea65f193402 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
-- real-power: compact-open-homeo-group = false
public theorem cert50a0d78f0991fd5f : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) :=
    TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
-- real-power: contractible = true
public theorem certeb34f337aed71f61 : ContractibleSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_contractible
-- real-power: countable-dense-homogeneous = true
public theorem cert2c475f82740867b1 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
-- real-power: embeddable-in-euclidean-space = false
public theorem cert0a0640a40c082677 : ¬(TopologyByExample.EuclideanEmbeddable (ℕ → ℝ)) :=
    TopologyByExample.EuclideanEmbeddable.noRealPower
-- real-power: embeddable-in-real-line = false
public theorem certb25f3c7709c06874 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
-- real-power: has-countable-dispersion-set = false
public theorem cert870bbacc53374cb5 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
-- real-power: has-cut-point = false
public theorem certb06b839b28a472eb : ¬(TopologyByExample.HasCutPoint (ℕ → ℝ)) :=
    TopologyByExample.CutMore.realPower
-- real-power: nowhere-locally-compact = true
public theorem cert099e1ad942e02e45 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
-- real-power: real-tvs-topology = true
public theorem certdcdc12e541919210 : TopologyByExample.RealVectorTopologySpace (ℕ → ℝ) :=
    TopologyByExample.vectorTopology
-- real-power: weakly-infinite-dimensional = false
public theorem cert2325d55ba5e2ea42 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
-- Result real-power/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.RealPower.exists_isEmbedding
assert_standard_axioms TopologyByExample.RealPower.exists_isEmbedding
-- Condition nonempty of real-power
public theorem cert9100d13445d2e947 : Nonempty (ℕ → ℝ) :=
    inferInstance
-- Condition nontrivial of real-power
public theorem cert2d6bf058c90dce45 : Nontrivial (ℕ → ℝ) :=
    inferInstance
-- right-order-integers
noncomputable example : TopologicalSpace TopologyByExample.RightOrderIntegers := inferInstance
-- right-order-integers: abelian-homeomorphism-group = true
public theorem cert21e49007a6dcb0fb : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.abelian
-- right-order-integers: anticompact = false
public theorem cert728abe50a82fbd77 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.not_anticompactSpace
-- right-order-integers: coherent = true
public theorem certd17353dd8d15b668 : TopologyByExample.CoherentSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.coherentSpace
-- right-order-integers: compact-open-homeo-group = false
public theorem certf460c295766c91bd : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
-- right-order-integers: compact = false
public theorem cert6bba76fd325b117a : ¬(CompactSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_compact
-- right-order-integers: completely-normal = true
public theorem certe8c693c1c00aa846 : CompletelyNormalSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.completelyNormalSpace
-- right-order-integers: connected = true
public theorem certf72e6f834f9e2237 : PreconnectedSpace TopologyByExample.RightOrderIntegers :=
    inferInstance
-- right-order-integers: countable-dense-homogeneous = false
public theorem cert626471e77636ee63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_cdh
-- right-order-integers: countable-homeomorphism-group = true
public theorem cert14a79e6020b2f8a7 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.countableHomeo
-- right-order-integers: hyperconnected = true
public theorem cert92f10c799aefc565 : PreirreducibleSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.preirreducibleSpace
-- right-order-integers: locally-compact = true
public theorem cert97737d4c79d1c6ff : LocallyCompactSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.locallyCompactSpace
-- right-order-integers: second-countable = true
public theorem certee07fb5dbc166650 : SecondCountableTopology TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology
-- right-order-integers: t0 = true
public theorem cert2c3a2f3fa7e12f05 : T0Space TopologyByExample.RightOrderIntegers :=
    inferInstance
-- right-order-integers: t1 = false
public theorem certf2973df87320e3e4 : ¬(T1Space TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_t1
-- right-order-integers: torsion-homeomorphism-group = false
public theorem cert55c6dd158edd25e7 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_torsion
-- right-order-integers: ultraconnected = true
public theorem cert8198f147ac6247c2 : TopologyByExample.UltraconnectedSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.ultraconnectedSpace
-- right-order-integers: uniquely-homogeneous = true
public theorem cert9da7f6cf81b6ef96 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
-- Condition nonempty of right-order-integers
public theorem certd7724f7070897131 : Nonempty TopologyByExample.RightOrderIntegers :=
    inferInstance
-- Condition nontrivial of right-order-integers
public theorem cert1f6f55053a3b81e9 : Nontrivial TopologyByExample.RightOrderIntegers :=
    inferInstance
-- rp2-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.RealProjectivePlane × unitInterval) := inferInstance
-- rp2-cylinder: homogeneous = false
public theorem cert144b77e9a380b19b : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectivePlane × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectivePlane
-- rsw-two-coordinate-section
noncomputable example : TopologicalSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
-- rsw-two-coordinate-section: completely-metrizable = true
public theorem cert94cc8b2c8c683188 : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- rsw-two-coordinate-section: dim-at-most-one = false
public theorem cert4f885063e373e0b0 : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
    TopologyByExample.FiniteRSW.not_dimAtMostOne
-- rsw-two-coordinate-section: finite-dimensional = true
public theorem certe54675b7ec9bf8cc : TopologyByExample.FiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_two_finiteDimensional
-- rsw-two-coordinate-section: separable = true
public theorem cert2fe7df720db9e7c1 : TopologicalSpace.SeparableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- rsw-two-coordinate-section: totally-separated = true
public theorem cert7c2b83e12058b195 : TotallySeparatedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_two_totallySeparated
-- Condition nonempty of rsw-two-coordinate-section
public theorem cert234261f29202edf5 : Nonempty (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- Condition nontrivial of rsw-two-coordinate-section
public theorem certe377f019f9eb09da : Nontrivial (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_nontrivial
-- sigma-compact-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne := inferInstance
-- sigma-compact-uniform-ultrafilter-omega1: baire = false
public theorem cert688257d76158574a : ¬(BaireSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_baireSpace
-- sigma-compact-uniform-ultrafilter-omega1: biconnected = true
public theorem cert6aa24b7e070d257c : TopologyByExample.BiconnectedSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.biconnectedSpace
-- sigma-compact-uniform-ultrafilter-omega1: compact = false
public theorem cert28845a885927741f : ¬(CompactSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_compactSpace
-- sigma-compact-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
public theorem cert002dec85672a39a6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- sigma-compact-uniform-ultrafilter-omega1: has-dispersion-point = false
public theorem certca9d4b072058f661 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- sigma-compact-uniform-ultrafilter-omega1: homogeneous = false
public theorem cert999c20d5b308f963 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_homogeneousSpace
-- sigma-compact-uniform-ultrafilter-omega1: locally-connected = true
public theorem cert116c3dda18a9c697 : LocallyConnectedSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.locallyConnectedSpace
-- sigma-compact-uniform-ultrafilter-omega1: separable = false
public theorem certc33613d671aa6a5e : ¬(TopologicalSpace.SeparableSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_separableSpace
-- sigma-compact-uniform-ultrafilter-omega1: sigma-compact = true
public theorem cert4463d93cf02f3a8b : SigmaCompactSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.sigmaCompactSpace
-- sigma-compact-uniform-ultrafilter-omega1: t1 = true
public theorem cert58f5ad5b0c220fac : T1Space TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.t1Space
-- sigma-compact-uniform-ultrafilter-omega1: t2 = false
public theorem certfc34ae74f4651aa9 : ¬(T2Space TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_t2Space
-- sigma-compact-uniform-ultrafilter-omega1: gdelta-points = false
public theorem cert6ccbce4af1b5c10a : ¬(∀ x : TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- sigma-compact-uniform-ultrafilter-omega1: countable-spread = false
public theorem cert55b3c689f0f201a1 : ¬(TopologyByExample.CountableSpread TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_spread))
-- sigma-compact-uniform-ultrafilter-omega1: countable-tightness = false
public theorem cert03e8f383a802cf74 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_tightness))
-- sigma-compact-uniform-ultrafilter-omega1: cardinality-aleph-one = true
public theorem certe10de876bcc0a576 : Cardinal.mk TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.sigmaUniform_size
-- sigma-compact-uniform-ultrafilter-omega1: countable-pi-character = false
public theorem cert49f799451a685e56 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.sigmaUniform_piCharacter))
-- Condition nonempty of sigma-compact-uniform-ultrafilter-omega1
public theorem certc5256bd6cc8fc8c1 : Nonempty TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of sigma-compact-uniform-ultrafilter-omega1
public theorem certe401505bc062fc8f : Nontrivial TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.nontrivial
-- smyth-powerdomain-rationals
noncomputable example : TopologicalSpace (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
-- smyth-powerdomain-rationals: baire = false
public theorem certda8ac02e2a4cb333 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.rat_not_baireSpace
-- smyth-powerdomain-rationals: compact = false
public theorem cert9746669b74139fc3 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.not_compactSpace
-- smyth-powerdomain-rationals: core-compact = false
public theorem cert889a7d7052a7906c : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
-- smyth-powerdomain-rationals: countable = false
public theorem cert4613686acdb7a0a6 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.not_countable
-- smyth-powerdomain-rationals: cardinality-c = true
public theorem certcfdef321753d9d29 : Cardinal.mk (TopologyByExample.SmythPowerdomain ℚ) = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_smythRat
-- Condition nonempty of smyth-powerdomain-rationals
public theorem cert6225899daf4a1a29 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) :=
    inferInstance
-- sphere-cross-rp2
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := inferInstance
-- sphere-cross-rp2: euler-characteristic-zero = false
public theorem cert570d4d8f3e0e6c35 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.eulerProduct
-- sphere-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × unitInterval) := inferInstance
-- sphere-cylinder: homogeneous = false
public theorem certa9726ad16bbd468d : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × unitInterval)) :=
    TopologyByExample.Cylinders.sphere
-- three-closed-intervals
noncomputable example : TopologicalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
-- three-closed-intervals: countable-dense-homogeneous = false
public theorem cert3d501453110f5a72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.threeClosedIntervals_not_cdh
-- Result three-closed-intervals/closure-interior-closure: The corresponding closure–complement subset is a finite interval sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
-- three-sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PThree := inferInstance
-- three-sphere-paired-cylinders: compact = true
public theorem certe7e9022dfca8f4e4 : CompactSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.compact
-- three-sphere-paired-cylinders: connected = true
public theorem cert55d1ef5aca589212 : PreconnectedSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.connected
-- three-sphere-paired-cylinders: cw-complex = true
public theorem cert15880446cc45dfc1 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.cw
-- three-sphere-paired-cylinders: euler-characteristic-zero = true
public theorem certdaba76eafa312691 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.euler
-- three-sphere-paired-cylinders: finitely-many-orbits = false
public theorem certdc574389cf3a280a : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree) :=
    TopologyByExample.Wild.PThree.orbits
-- three-sphere-paired-cylinders: h-space = true
public theorem certa8e37f5e613a7ac8 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.hspace
-- three-sphere-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert4908ff87d4b6ab10 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree) :=
    TopologyByExample.Wild.PThree.hfpp
-- three-sphere-paired-cylinders: simply-connected = true
public theorem cert2fb20040e61c3e0a : SimplyConnectedSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.simply
-- three-sphere-paired-cylinders: torsion-free-homology = true
public theorem cert8643d2bb0f9a2199 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.hom
-- Condition nonempty of three-sphere-paired-cylinders
public theorem cert89b4aed6b5530bed : Nonempty TopologyByExample.Wild.PThree :=
    inferInstance
-- two-point-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete := inferInstance
-- two-point-indiscrete: abelian-homeomorphism-group = true
public theorem certdde2f75ebac6a139 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    TopologyByExample.SampleTrivialResolutions.twoPointIndiscrete_abelianHomeo
-- two-point-indiscrete: finite = true
public theorem cert225a72d919d21160 : Finite TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    inferInstance
-- two-point-indiscrete: indiscrete = true
public theorem certff086c353280a571 : IndiscreteTopology TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    inferInstance
-- two-point-indiscrete: uniquely-homogeneous = true
public theorem cert1e62d6abce8c4085 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    TopologyByExample.SampleTrivialResolutions.twoPointIndiscrete_uniquelyHomogeneous
-- two-point-indiscrete: subsingleton = false
public theorem certb2d25e01e63b58ee : ¬(Subsingleton TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete) :=
    mt Cardinal.le_one_iff_subsingleton.mpr (by rw [TopologyByExample.SmallCardinalities.pair]; norm_num)
-- two-point-indiscrete: at-least-three-points = false
public theorem certf65d4e60dd843174 : ¬(3 ≤ Cardinal.mk TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete) :=
    by rw [TopologyByExample.SmallCardinalities.pair]; norm_num
-- Condition nonempty of two-point-indiscrete
public theorem cert028dbf6d99f9a97f : Nonempty TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    ⟨(WithTopology.equiv Bool ⊤).symm false⟩
-- Condition nontrivial of two-point-indiscrete
public theorem cert596d5f634fa88480 : Nontrivial TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    ⟨(WithTopology.equiv Bool ⊤).symm false, (WithTopology.equiv Bool ⊤).symm true, fun h ↦ Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective h)⟩

end TopologyByExample.Generated.ContentCheck.Spaces09
