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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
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
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CocountableFibreProperties
public import TopologyByExample.Spaces.CocountableFibreSpace
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.FiniteRSW
public import TopologyByExample.Spaces.FiniteRSWProfile
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FivePresentation
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedMiller
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OnePointCompactificationL2CocountableHedgehog
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.Presentation.Relations
public import TopologyByExample.Spaces.Presentation.Results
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
public import TopologyByExample.Spaces.SingularToronto
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SumOfFiniteIndiscreteSpaces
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
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPointExamples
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
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PointGames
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaVectors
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

namespace TopologyByExample.Generated.ContentCheck.Spaces09

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-duplicate-indiscrete-irrational-extension
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) := inferInstance
-- alexandroff-duplicate-indiscrete-irrational-extension: semiregular = true
example : TopologyByExample.SemiregularSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.semiregularSpace_indiscreteIrrationalExtension
-- Condition nonempty of alexandroff-duplicate-indiscrete-irrational-extension
example : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-indiscrete-irrational-extension
example : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- almost-disjoint-noetherian-nat
noncomputable example : TopologicalSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
-- almost-disjoint-noetherian-nat: baire = false
example : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
-- almost-disjoint-noetherian-nat: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.almostDisjointNoetherianNat_not_biconnectedSpace
-- almost-disjoint-noetherian-nat: c-space = false
example : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
-- almost-disjoint-noetherian-nat: compact-open-basis = true
example : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: countable = true
example : Countable TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: finite = false
example : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_finite
-- almost-disjoint-noetherian-nat: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
-- almost-disjoint-noetherian-nat: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    TopologyByExample.almostDisjointNoetherianNat_frechetUrysohnSpace
-- almost-disjoint-noetherian-nat: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    TopologyByExample.almostDisjointNoetherianNat_preirreducibleSpace
-- almost-disjoint-noetherian-nat: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: scott = false
example : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
-- almost-disjoint-noetherian-nat: t1 = true
example : T1Space TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- almost-disjoint-noetherian-nat: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
    TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
-- almost-disjoint-noetherian-nat: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight TopologyByExample.AlmostDisjointNoetherianNat) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.almostDisjoint_piWeight))
-- Condition nonempty of almost-disjoint-noetherian-nat
example : Nonempty TopologyByExample.AlmostDisjointNoetherianNat :=
    inferInstance
-- beta-half-line-remainder
noncomputable example : TopologicalSpace TopologyByExample.BetaHalfLineRemainder.Space := inferInstance
-- beta-half-line-remainder: compact = true
example : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.compactSpace
-- beta-half-line-remainder: connected = true
example : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
-- beta-half-line-remainder: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
-- beta-half-line-remainder: f-space = true
example : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.fSpace
-- beta-half-line-remainder: t2 = true
example : T2Space TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.t2Space
-- beta-half-line-remainder: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
-- Condition nonempty of beta-half-line-remainder
example : Nonempty TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.nonempty_space
-- Condition nontrivial of beta-half-line-remainder
example : Nontrivial TopologyByExample.BetaHalfLineRemainder.Space :=
    TopologyByExample.BetaHalfLineRemainder.nontrivial
-- bridge-tree-omega-one-plus-one
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal := inferInstance
-- bridge-tree-omega-one-plus-one: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.biconnectedSpace
-- bridge-tree-omega-one-plus-one: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.ClosedOrdinal = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.treeCard
-- bridge-tree-omega-one-plus-one: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.ClosedOrdinal, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-omega-one-plus-one: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.completelyNormalSpace
-- bridge-tree-omega-one-plus-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.ClosedOrdinal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-omega-one-plus-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_tightness
-- bridge-tree-omega-one-plus-one: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.countablyMetacompactSpace
-- bridge-tree-omega-one-plus-one: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-omega-one-plus-one: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_hasDispersionPoint
-- bridge-tree-omega-one-plus-one: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-omega-one-plus-one: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-omega-one-plus-one: lindelof = false
example : ¬(LindelofSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_lindelofSpace
-- bridge-tree-omega-one-plus-one: paracompact = true
example : ParacompactSpace TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.paracompactSpace
-- bridge-tree-omega-one-plus-one: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_perfectlyNormalSpace
-- bridge-tree-omega-one-plus-one: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-omega-one-plus-one: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.ClosedOrdinal)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-omega-one-plus-one: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.ClosedOrdinal) :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.not_sequentiallyDiscreteSpace
-- bridge-tree-omega-one-plus-one: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    TopologyByExample.BridgeProfiles.ClosedOrdinal.t2Space
-- Condition nonempty of bridge-tree-omega-one-plus-one
example : Nonempty TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    inferInstance
-- Condition nontrivial of bridge-tree-omega-one-plus-one
example : Nontrivial TopologyByExample.BridgeProfiles.ClosedOrdinal :=
    inferInstance
-- bridge-tree-plank-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.PlankBalogh := inferInstance
-- bridge-tree-plank-balogh: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.biconnectedSpace
-- bridge-tree-plank-balogh: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.PlankBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.PlankBalogh.treeCard
-- bridge-tree-plank-balogh: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.PlankBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank-balogh: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_completelyNormalSpace
-- bridge-tree-plank-balogh: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.PlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank-balogh: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_tightness
-- bridge-tree-plank-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_countablyMetacompactSpace
-- bridge-tree-plank-balogh: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank-balogh: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_hasDispersionPoint
-- bridge-tree-plank-balogh: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank-balogh: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank-balogh: normal = true
example : NormalSpace TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.normalSpace
-- bridge-tree-plank-balogh: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank-balogh: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.PlankBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank-balogh: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.PlankBalogh) :=
    TopologyByExample.BridgeProfiles.PlankBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-plank-balogh: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.PlankBalogh :=
    TopologyByExample.BridgeProfiles.PlankBalogh.t2Space
-- Condition nonempty of bridge-tree-plank-balogh
example : Nonempty TopologyByExample.BridgeProfiles.PlankBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank-balogh
example : Nontrivial TopologyByExample.BridgeProfiles.PlankBalogh :=
    inferInstance
-- circle-cross-rp3-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTubeP3 := inferInstance
-- circle-cross-rp3-paired-cylinders: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.asph
-- circle-cross-rp3-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.compact
-- circle-cross-rp3-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.connected
-- circle-cross-rp3-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.cw
-- circle-cross-rp3-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.euler
-- circle-cross-rp3-paired-cylinders: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.finite
-- circle-cross-rp3-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.orbits
-- circle-cross-rp3-paired-cylinders: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3 :=
    TopologyByExample.Wild.PTubeP3.hspace
-- circle-cross-rp3-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.hfpp
-- circle-cross-rp3-paired-cylinders: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) :=
    TopologyByExample.Wild.PTubeP3.torsion
-- Condition nonempty of circle-cross-rp3-paired-cylinders
example : Nonempty TopologyByExample.Wild.PTubeP3 :=
    inferInstance
-- circle-rp2-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- circle-rp2-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectivePlaneCircle
-- circle-with-attached-lines
noncomputable example : TopologicalSpace (TopologyByExample.AttachedLines Circle) := inferInstance
-- Condition nonempty of circle-with-attached-lines
example : Nonempty (TopologyByExample.AttachedLines Circle) :=
    inferInstance
-- Condition nontrivial of circle-with-attached-lines
example : Nontrivial (TopologyByExample.AttachedLines Circle) :=
    inferInstance
-- closed-long-ray
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.LongRay) := inferInstance
-- closed-long-ray: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.CozeroMore.closedRay
-- closed-long-ray: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.LongRay.not_hereditarilyRealcompact
-- closed-long-ray: linearly-orderable = true
example : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder :=
    TopologyByExample.ClosedLongRay.linearlyOrderable
-- closed-long-ray: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
-- closed-long-ray: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_sequentialSpace
-- closed-long-ray: well-based = true
example : TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.RadialMore.closedLong
-- closed-long-ray: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_closedLongRay.trans Cardinal.aleph_one_le_continuum)
-- closed-long-ray: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.LongRay)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_closedLongRay))
-- Result closed-long-ray/long-ray-with-top: The space is the long ray with a greatest point added
noncomputable example := @TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
assert_standard_axioms TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
-- Condition nonempty of closed-long-ray
example : Nonempty (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- Condition nontrivial of closed-long-ray
example : Nontrivial (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- closed-ordinal-c-plus
noncomputable example : TopologicalSpace TopologyByExample.ClosedOrdinalCPlus.Space := inferInstance
-- closed-ordinal-c-plus: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.closedOrdinalCPlus_cardinalityAtMostTwoToC
-- closed-ordinal-c-plus: compact = true
example : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.compactSpace
-- closed-ordinal-c-plus: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
-- closed-ordinal-c-plus: hereditarily-paracompact = false
example : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
-- closed-ordinal-c-plus: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.hfpp
-- closed-ordinal-c-plus: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder :=
    TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
-- closed-ordinal-c-plus: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.ordinal
-- closed-ordinal-c-plus: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
-- closed-ordinal-c-plus: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) :=
    TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
-- closed-ordinal-c-plus: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
    not_le_of_gt ((Order.lt_succ _).trans_le (TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus.trans (TopologyByExample.Cardinals.cellularity_le_density _)))
-- closed-ordinal-c-plus: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus))
-- closed-ordinal-c-plus: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ClosedOrdinalCPlus.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.piCharacter_closedOrdinalCPlus))
-- closed-ordinal-c-plus: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.tightness_closedOrdinalCPlus))
-- closed-ordinal-c-plus: gdelta-points = false
example : ¬(∀ x : TopologyByExample.ClosedOrdinalCPlus.Space, IsGδ ({x} : Set TopologyByExample.ClosedOrdinalCPlus.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.pseudocharacter_closedOrdinalCPlus)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of closed-ordinal-c-plus
example : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.nonempty
-- Condition nontrivial of closed-ordinal-c-plus
example : Nontrivial TopologyByExample.ClosedOrdinalCPlus.Space :=
    TopologyByExample.ClosedOrdinalCPlus.nontrivial
-- cocountable-copies-real-projective-plane
noncomputable example : TopologicalSpace (TopologyByExample.CocountableCopies (TopologyByExample.RealProjectivePlane)) := inferInstance
-- Condition nonempty of cocountable-copies-real-projective-plane
example : Nonempty (TopologyByExample.CocountableCopies (TopologyByExample.RealProjectivePlane)) :=
    inferInstance
-- cocountable-fibre-attachment
noncomputable example : TopologicalSpace TopologyByExample.CocountableFibre.RealSpace := inferInstance
-- cocountable-fibre-attachment: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CocountableFibre.RealSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CocountableFibre.real_cardinalityAtMostTwoToContinuum
-- cocountable-fibre-attachment: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.CocountableFibre.RealSpace = Cardinal.continuum) :=
    TopologyByExample.CocountableFibre.real_not_cardinalityContinuum
-- cocountable-fibre-attachment: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CocountableFibre.RealSpace < Cardinal.continuum) :=
    TopologyByExample.CocountableFibre.real_not_cardinalityLessThanContinuum
-- cocountable-fibre-attachment: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CocountableFibre.RealSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CocountableFibre.not_countableChainCondition (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.TailCleanup2MainClosures.cocountableFibre_not_countablyTightSpace
-- cocountable-fibre-attachment: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_countablyMetacompactSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.real_not_extremallyDisconnected
-- cocountable-fibre-attachment: lindelof = false
example : ¬(LindelofSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_lindelofSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_pseudocompactSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_semiregularSpace (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: t1 = true
example : T1Space TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cocountable-fibre-attachment: t2 = false
example : ¬(T2Space TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_t2Space (ℝ ⊕ ℝ)
-- cocountable-fibre-attachment: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CocountableFibre.RealSpace) :=
    TopologyByExample.CocountableFibre.not_weaklyLocallyCompactSpace (ℝ ⊕ ℝ)
-- Condition nonempty of cocountable-fibre-attachment
example : Nonempty TopologyByExample.CocountableFibre.RealSpace :=
    inferInstance
-- cofinite-point-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) := inferInstance
-- cofinite-point-countable-branch-space: second-countable = false
example : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofiniteBranch_weight))
-- cofinite-point-countable-branch-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.cofiniteBranch_piWeight)
-- Condition nonempty of cofinite-point-countable-branch-space
example : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    inferInstance
-- Condition nontrivial of cofinite-point-countable-branch-space
example : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
    inferInstance
-- compact-dispersion-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactDispersionCantor := inferInstance
-- compact-dispersion-cantor: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_coherentSpace
-- compact-dispersion-cantor: compact = true
example : CompactSpace TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.compactSpace
-- compact-dispersion-cantor: first-countable = true
example : FirstCountableTopology TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.MainClosures.compactDispersionCantor_firstCountableTopology
-- compact-dispersion-cantor: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.hasDispersionPoint
-- compact-dispersion-cantor: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_locallyCompactSpace
-- compact-dispersion-cantor: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_isMeagre_univ
-- compact-dispersion-cantor: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_semiregularSpace
-- compact-dispersion-cantor: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.MainClosures.compactDispersionCantor_separableSpace
-- compact-dispersion-cantor: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.MainClosures.compactDispersionCantor_not_sigmaLocallyFiniteBase
-- compact-dispersion-cantor: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.CompactDispersionCantor.not_stronglyConnectedSpace
-- compact-dispersion-cantor: t1 = true
example : T1Space TopologyByExample.CompactDispersionCantor :=
    TopologyByExample.CompactDispersionCantor.t1Space
-- compact-dispersion-cantor: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactDispersionCantor) :=
    TopologyByExample.CantorDoubleLimits.dispersion
-- Condition nonempty of compact-dispersion-cantor
example : Nonempty TopologyByExample.CompactDispersionCantor :=
    inferInstance
-- Condition nontrivial of compact-dispersion-cantor
example : Nontrivial TopologyByExample.CompactDispersionCantor :=
    inferInstance
-- complete-erdos-space
noncomputable example : TopologicalSpace TopologyByExample.CompleteErdos := inferInstance
-- complete-erdos-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompleteErdos = Cardinal.continuum :=
    TopologyByExample.CompleteErdos.cardinal_mk
-- complete-erdos-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdos) :=
    TopologyByExample.CompleteErdos.not_compactOpenHomeoGroup
-- complete-erdos-space: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdos :=
    TopologyByExample.PolishSpaces.completeErdos_dimAtMostOne
-- complete-erdos-space: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_embeddableInRealLine
-- complete-erdos-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
-- complete-erdos-space: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos :=
    TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
-- complete-erdos-space: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdos) :=
    TopologyByExample.PolishSpaces.completeErdos_not_rigid
-- complete-erdos-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) :=
    TopologyByExample.CompleteErdos.not_sigmaCompactSpace
-- complete-erdos-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.CompleteErdos :=
    inferInstance
-- complete-erdos-space: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) :=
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
example : Nonempty TopologyByExample.CompleteErdos :=
    inferInstance
-- corkscrew-dispersion-tree-non-urysohn-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM := inferInstance
-- corkscrew-dispersion-tree-non-urysohn-rudin: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnNonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_cardinality_less_than_continuum
-- corkscrew-dispersion-tree-non-urysohn-rudin: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_ccc
-- corkscrew-dispersion-tree-non-urysohn-rudin: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_countablyTightSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-non-urysohn-rudin: lindelof = false
example : ¬(LindelofSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_lindelofSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM)) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_secondCategory
-- corkscrew-dispersion-tree-non-urysohn-rudin: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.semiregularSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.MediumCluster8MainClosures.CorkscrewDispersionTreeNonUrysohnRudin.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-non-urysohn-rudin: subsingleton = false
example : ¬(Subsingleton TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_subsingleton
-- corkscrew-dispersion-tree-non-urysohn-rudin: t2 = true
example : T2Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.t2Space
-- corkscrew-dispersion-tree-non-urysohn-rudin: urysohn = false
example : ¬(T25Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_t25Space
-- Condition nonempty of corkscrew-dispersion-tree-non-urysohn-rudin
example : Nonempty TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-non-urysohn-rudin
example : Nontrivial TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnNonCM.nontrivial
-- countable-power-sequential-fan
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.SequentialFan) := inferInstance
-- countable-power-sequential-fan: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.SequentialFan)) :=
    TopologyByExample.CorePowerTransfers.not_frechetUrysohnSpace_pi_nat_sequentialFan
-- countable-power-sequential-fan: first-countable = false
example : ¬(FirstCountableTopology (ℕ → TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_power))
-- countable-power-sequential-fan: countable-network = true
example : TopologyByExample.CountableNetwork (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.networkWeight_power (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- countable-power-sequential-fan: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.piWeight_power (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- countable-power-sequential-fan: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.Fan.weight_power.trans (TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum))
-- Condition nonempty of countable-power-sequential-fan
example : Nonempty (ℕ → TopologyByExample.SequentialFan) :=
    inferInstance
-- diagonal-sequence-line
noncomputable example : TopologicalSpace TopologyByExample.DiagonalSequenceLine := inferInstance
-- diagonal-sequence-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.DiagonalSequenceLine = Cardinal.continuum :=
    TopologyByExample.DiagonalSequenceLine.cardinality
-- diagonal-sequence-line: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DiagonalSequenceLine) :=
    TopologyByExample.DiagonalSequenceLine.not_countablyMetacompactSpace
-- diagonal-sequence-line: first-countable = true
example : FirstCountableTopology TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.firstCountableTopology
-- diagonal-sequence-line: locally-compact = true
example : LocallyCompactSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.locallyCompactSpace
-- diagonal-sequence-line: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.scatteredSpace
-- diagonal-sequence-line: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.submetrizableSpace
-- diagonal-sequence-line: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DiagonalSequenceLine :=
    TopologyByExample.DiagonalSequenceLine.zeroDimensionalSpace
-- Condition nonempty of diagonal-sequence-line
example : Nonempty TopologyByExample.DiagonalSequenceLine :=
    ⟨⟨0⟩⟩
-- diamond-scattered-interval-double-quotient
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) := inferInstance
-- diamond-scattered-interval-double-quotient: perfectly-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: scattered = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceNotTS_separableSpace required_pos_diamond
-- diamond-scattered-interval-double-quotient: sequentially-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceNotTS_seqCompactSpace required_pos_diamond
-- diamond-scattered-interval-double-quotient: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-double-quotient: totally-separated = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond)) :=
    TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS.not_totallySeparatedSpace required_pos_diamond
-- Condition nonempty of diamond-scattered-interval-double-quotient
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of diamond-scattered-interval-double-quotient
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS required_pos_diamond) :=
    inferInstance
-- divisor-topology
noncomputable example : TopologicalSpace TopologyByExample.DivisorTopology := inferInstance
-- divisor-topology: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.anticompactSpace
-- divisor-topology: artinian = false
example : ¬(TopologyByExample.ArtinianSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_artinian
-- divisor-topology: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_biconnected
-- divisor-topology: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DomainTheorySeedValues.divisorTopology_coherentSpace
-- divisor-topology: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_completelyNormalSpace
-- divisor-topology: contractible = true
example : ContractibleSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.HomotopyMore.divisor
-- divisor-topology: countable = true
example : Countable TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
-- divisor-topology: d-space = true
example : TopologyByExample.DSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DomainTheorySeedValues.divisorTopology_dSpace
-- divisor-topology: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_fixedPointProperty
-- divisor-topology: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_fullyT4Space
-- divisor-topology: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_preirreducibleSpace
-- divisor-topology: locally-finite = true
example : TopologyByExample.LocallyFiniteSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.locallyFinite
-- divisor-topology: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
-- divisor-topology: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.scatteredSpace
-- divisor-topology: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_semiregularSpace
-- divisor-topology: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.ultraconnectedSpace
-- Result divisor-topology/closure-of-point: The closure of a point is the set of its multiples
noncomputable example := @TopologyByExample.DivisorTopology.closure_singleton
assert_standard_axioms TopologyByExample.DivisorTopology.closure_singleton
-- Result divisor-topology/isolated-points: The isolated points are the primes
noncomputable example := @TopologyByExample.DivisorTopology.isOpen_singleton_iff
assert_standard_axioms TopologyByExample.DivisorTopology.isOpen_singleton_iff
-- Condition nonempty of divisor-topology
example : Nonempty TopologyByExample.DivisorTopology :=
    inferInstance
-- double-arrow
noncomputable example : TopologicalSpace TopologyByExample.DoubleArrow := inferInstance
-- double-arrow: cardinality-c = true
example : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.doubleArrow
-- double-arrow: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.DoubleArrow.completeOrderWitness
-- double-arrow: countable = false
example : ¬(Countable TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_countable
-- double-arrow: first-countable = true
example : FirstCountableTopology TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instFirstCountableTopology
-- double-arrow: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
-- double-arrow: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.homogeneous
-- double-arrow: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_secondCountableTopology
-- double-arrow: semimetrizable = false
example : ¬(TopologyByExample.Develop.Semi TopologyByExample.DoubleArrow) :=
    TopologyByExample.Develop.doubleArrow
-- double-arrow: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instSeparableSpace
-- double-arrow: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instTotallySeparatedSpace
-- Result double-arrow/projection: The projection onto the unit interval
noncomputable example := @TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
assert_standard_axioms TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
-- Condition nonempty of double-arrow
example : Nonempty TopologyByExample.DoubleArrow :=
    inferInstance
-- fedorchuk-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-duplicate: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.compactSpace
-- fedorchuk-duplicate: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.completelyNormalSpace
-- fedorchuk-duplicate: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_preconnectedSpace
-- fedorchuk-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukDuplicate.not_ccc
-- fedorchuk-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.countablyTightSpace
-- fedorchuk-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.t2Space
-- fedorchuk-duplicate: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukDuplicate.not_weightAtMostContinuum
-- fedorchuk-duplicate: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukDuplicate.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- finite-support-sequences
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportSequences := inferInstance
-- finite-support-sequences: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- finite-support-sequences: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.injectivelyPathConnectedSpace
-- finite-support-sequences: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteSupportSequences) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.finiteSupportSequences_not_hasCountableDispersionSet
-- finite-support-sequences: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.locallyInjectivelyPathConnectedSpace
-- finite-support-sequences: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.metrizableSpace
-- finite-support-sequences: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) :=
    TopologyByExample.FiniteSupportSequences.not_secondCategory
-- finite-support-sequences: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.FiniteSupportSequences :=
    TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
-- Condition nonempty of finite-support-sequences
example : Nonempty TopologyByExample.FiniteSupportSequences :=
    inferInstance
-- Condition nontrivial of finite-support-sequences
example : Nontrivial TopologyByExample.FiniteSupportSequences :=
    inferInstance
-- first-countable-corson-non-eberlein
noncomputable example : TopologicalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := inferInstance
-- first-countable-corson-non-eberlein: cardinality-c = true
example : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.firstCountableCorsonNonEberlein_cardinalityContinuum
-- first-countable-corson-non-eberlein: compact = true
example : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
-- first-countable-corson-non-eberlein: connected = false
example : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
-- first-countable-corson-non-eberlein: corson-compact = true
example : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
-- first-countable-corson-non-eberlein: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
-- first-countable-corson-non-eberlein: eberlein-compact = false
example : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
-- first-countable-corson-non-eberlein: first-countable = true
example : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
-- first-countable-corson-non-eberlein: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
-- first-countable-corson-non-eberlein: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
    TopologyByExample.FirstCountableCorsonNonEberlein.not_scatteredSpace
-- first-countable-corson-non-eberlein: t2 = true
example : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
-- first-countable-corson-non-eberlein: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.zeroDimensionalSpace
-- Condition nonempty of first-countable-corson-non-eberlein
example : Nonempty TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
-- Condition nontrivial of first-countable-corson-non-eberlein
example : Nontrivial TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
    TopologyByExample.FirstCountableCorsonNonEberlein.nontrivial
-- five-sheet-presentation
noncomputable example : TopologicalSpace TopologyByExample.Presentation.Five.Space := inferInstance
-- five-sheet-presentation: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Presentation.Five.Space) :=
    TopologyByExample.Presentation.Five.not_abelian
-- five-sheet-presentation: acyclic = true
example : TopologyByExample.AcyclicSpace TopologyByExample.Presentation.Five.Space :=
    TopologyByExample.Presentation.Five.acyclic
-- five-sheet-presentation: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Presentation.Five.Space) :=
    TopologyByExample.Presentation.Five.not_aspherical
-- five-sheet-presentation: compact = true
example : CompactSpace TopologyByExample.Presentation.Five.Space :=
    TopologyByExample.Presentation.Five.compact
-- five-sheet-presentation: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Presentation.Five.Space :=
    TopologyByExample.Presentation.Five.cw
-- five-sheet-presentation: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Presentation.Five.Space) :=
    TopologyByExample.FivePresentation.not_torsionFree
-- Result five-sheet-presentation/relations: Relations from the two attached faces
noncomputable example := @TopologyByExample.FivePresentation.relations
assert_standard_axioms TopologyByExample.FivePresentation.relations
-- Result five-sheet-presentation/generators: The two petal classes are distinct
noncomputable example := @TopologyByExample.FivePresentation.generators_ne
assert_standard_axioms TopologyByExample.FivePresentation.generators_ne
-- Condition nonempty of five-sheet-presentation
example : Nonempty TopologyByExample.Presentation.Five.Space :=
    TopologyByExample.FivePresentation.nonempty
-- Condition nontrivial of five-sheet-presentation
example : Nontrivial TopologyByExample.Presentation.Five.Space :=
    TopologyByExample.FivePresentation.nontrivial
-- four-real-lines
noncomputable example : TopologicalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
-- Result four-real-lines/complement-closed-interior-closure: Complementing the closed interior of the closure gives four real lines
noncomputable example := @TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
-- franklin-rajagopalan-plank
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
-- Case 1 of franklin-rajagopalan-plank/cardinality-c: tower-number-continuum → cardinality-c = true
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.TowerCardinalityCases.plank
-- Case 2 of franklin-rajagopalan-plank/cardinality-c: ~tower-number-continuum → cardinality-c = false
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.TowerCardinalityCases.plank
-- Case 1 of franklin-rajagopalan-plank/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.TowerCardinalityCases.plank
-- Case 2 of franklin-rajagopalan-plank/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.TowerCardinalityCases.plank
-- franklin-rajagopalan-plank: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
-- franklin-rajagopalan-plank: normal = false
example : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
-- franklin-rajagopalan-plank: scattered = true
example : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
-- franklin-rajagopalan-plank: separable = true
example : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
-- franklin-rajagopalan-plank: sequentially-compact = true
example : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
-- franklin-rajagopalan-plank: t2 = true
example : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
-- franklin-rajagopalan-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
-- franklin-rajagopalan-plank: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- Result franklin-rajagopalan-plank/compactification-not-first-countable: The one-point compactification of the Franklin–Rajagopalan space is not first countable
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
-- Result franklin-rajagopalan-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.TowerCardinalityCases.plank
assert_standard_axioms TopologyByExample.TowerCardinalityCases.plank
-- Condition nonempty of franklin-rajagopalan-plank
example : Nonempty (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- gao-space
noncomputable example : TopologicalSpace TopologyByExample.Gao.Space := inferInstance
-- gao-space: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_anticompactSpace
-- gao-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_biconnected
-- gao-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Gao.Space :=
    TopologyByExample.TailCleanup2MainClosures.gao_coherentSpace
-- gao-space: contractible = false
example : ¬(ContractibleSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_contractibleSpace
-- gao-space: countable = true
example : Countable TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_countablyMetacompactSpace
-- gao-space: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_fullyT4Space
-- gao-space: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_homogeneous
-- gao-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) :=
    TopologyByExample.Gao.not_locallyPathConnectedSpace
-- gao-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) :=
    fun h ↦ h TopologyByExample.Gao.isMeagre_univ
-- gao-space: second-countable = true
example : SecondCountableTopology TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Gao.Space :=
    TopologyByExample.HomotopyMore.gaoSimple
-- gao-space: t0 = true
example : T0Space TopologyByExample.Gao.Space :=
    inferInstance
-- gao-space: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space :=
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
example : Nonempty TopologyByExample.Gao.Space :=
    inferInstance
-- Condition nontrivial of gao-space
example : Nontrivial TopologyByExample.Gao.Space :=
    inferInstance
-- indiscrete-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteIrrationalExtension := inferInstance
-- indiscrete-irrational-extension: baire = true
example : BaireSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.baireSpace
-- indiscrete-irrational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteIrrationalExtension.denseTrace
-- indiscrete-irrational-extension: connected = true
example : PreconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.preconnectedSpace
-- indiscrete-irrational-extension: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteExtension.cutPointSpace
-- indiscrete-irrational-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.indiscreteIrrationalExtension_hasCountableDispersionSet
-- indiscrete-irrational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_locallyConnectedSpace
-- indiscrete-irrational-extension: locally-pseudometrizable = false
example : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_locallyPseudoMetrizable
-- indiscrete-irrational-extension: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.metacompactSpace
-- indiscrete-irrational-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_pseudocompactSpace
-- indiscrete-irrational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.secondCountableTopology
-- indiscrete-irrational-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_semiregularSpace
-- indiscrete-irrational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_sigmaCompactSpace
-- indiscrete-irrational-extension: sigma-relatively-compact = true
example : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.CoverGames.indiscrete_irrational
-- indiscrete-irrational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.submetrizableSpace
-- indiscrete-irrational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.totallyPathDisconnectedSpace
-- Result indiscrete-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.closure_eq
-- Result indiscrete-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of indiscrete-irrational-extension
example : Nonempty TopologyByExample.IndiscreteIrrationalExtension :=
    inferInstance
-- infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.InfiniteBroom := inferInstance
-- infinite-broom: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
-- infinite-broom: connected = true
example : PreconnectedSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.preconnectedSpace
-- infinite-broom: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.CutMore.broomEnd
-- infinite-broom: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteBroom :=
    TopologyByExample.EuclideanEmbeddable.planar
-- infinite-broom: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_embeddableInRealLine
-- infinite-broom: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.HomeoGroups.BroomOrbits.infinite_finitelyManyOrbits
-- infinite-broom: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_fixedPointProperty
-- infinite-broom: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteBroom :=
    TopologyByExample.PolishSpaces.infiniteBroom_hasCountableDispersionSet
-- infinite-broom: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.InfiniteBroom :=
    TopologyByExample.CutMore.broom
-- infinite-broom: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_homogeneous
-- infinite-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
-- infinite-broom: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
-- infinite-broom: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.PolishSpaces.infiniteBroom_not_rigid
-- infinite-broom: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.InfiniteBroom) :=
    TopologyByExample.HomotopyMore.broom
-- infinite-broom: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.sigmaCompactSpace
-- infinite-broom: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.InfiniteBroom :=
    TopologyByExample.RadialMore.broom
-- infinite-broom: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
-- infinite-broom: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
-- Result infinite-broom/closure: The closure of the infinite broom is the closed infinite broom
noncomputable example := @TopologyByExample.Broom.closure_infiniteBroom
assert_standard_axioms TopologyByExample.Broom.closure_infiniteBroom
-- Condition nonempty of infinite-broom
example : Nonempty TopologyByExample.InfiniteBroom :=
    inferInstance
-- irregular-lattice-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
-- irregular-lattice-bernstein-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.IrregularLatticeBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_cardinality_c
-- irregular-lattice-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.countablyMetacompactSpace
-- irregular-lattice-bernstein-space: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_frechetUrysohnSpace
-- irregular-lattice-bernstein-space: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_hasCountableDispersionSet
-- irregular-lattice-bernstein-space: lindelof = true
example : LindelofSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_lindelofSpace
-- irregular-lattice-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- irregular-lattice-bernstein-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_pseudocompactSpace
-- irregular-lattice-bernstein-space: regular = false
example : ¬(RegularSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.IrregularLatticeBernsteinSpace.not_regularSpace
-- irregular-lattice-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IrregularLatticeBernsteinSpace)) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_secondCategory
-- irregular-lattice-bernstein-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_semiregularSpace
-- irregular-lattice-bernstein-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_separableSpace
-- irregular-lattice-bernstein-space: sequential = true
example : SequentialSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_sequentialSpace
-- irregular-lattice-bernstein-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
    TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_sigmaCompactSpace
-- irregular-lattice-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace :=
    inferInstance
-- Condition nonempty of irregular-lattice-bernstein-space
example : Nonempty TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.nonempty
-- Condition nontrivial of irregular-lattice-bernstein-space
example : Nontrivial TopologyByExample.IrregularLatticeBernsteinSpace :=
    TopologyByExample.IrregularLatticeBernsteinSpace.nontrivial
-- k-modified-miller-biconnected-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) := inferInstance
-- k-modified-miller-biconnected-set: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.biconnectedSpace required_pos_ch
-- k-modified-miller-biconnected-set: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.countablyMetacompactSpace required_pos_ch
-- k-modified-miller-biconnected-set: functionally-hausdorff = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.functionallyHausdorffSpace required_pos_ch
-- k-modified-miller-biconnected-set: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.hasCountableDispersionSet required_pos_ch
-- k-modified-miller-biconnected-set: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.not_hasDispersionPoint required_pos_ch
-- k-modified-miller-biconnected-set: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_pseudocompactSpace required_pos_ch
-- k-modified-miller-biconnected-set: regular = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(RegularSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.not_regularSpace required_pos_ch
-- k-modified-miller-biconnected-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.secondCountableTopology required_pos_ch
-- k-modified-miller-biconnected-set: semiregular = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_semiregularSpace required_pos_ch
-- k-modified-miller-biconnected-set: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_sigmaCompactSpace required_pos_ch
-- Condition nonempty of k-modified-miller-biconnected-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.nonempty required_pos_ch
-- Condition nontrivial of k-modified-miller-biconnected-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.KModifiedMiller.nontrivial required_pos_ch
-- klein-bottle-cross-rp2
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) := inferInstance
-- klein-bottle-cross-rp2: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.eulerProduct
-- klein-bottle-cross-rp2: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.homology
-- klein-bottle-cross-rp2: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.KleinProducts.RealProjectivePlane.firstHomology
-- knaster-balogh-bouquet
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Bouquet := inferInstance
-- knaster-balogh-bouquet: baire = true
example : BaireSpace TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-balogh-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.Balogh.Bouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.balogh_card
-- knaster-balogh-bouquet: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.Balogh.Bouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.BouquetClassical.balogh_large
-- knaster-balogh-bouquet: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-balogh-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Balogh.Bouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.balogh_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-balogh-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-balogh-bouquet: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.Balogh.not_countablyMetacompactBouquet
-- knaster-balogh-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-balogh-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Balogh.Bouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-balogh-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.MainClosures.baloghBouquet_not_isMeagre_univ
-- knaster-balogh-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Balogh.Bouquet) :=
    TopologyByExample.MainClosures.baloghBouquet_not_sequentiallyDiscreteSpace
-- knaster-balogh-bouquet: t2 = true
example : T2Space TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- Condition nonempty of knaster-balogh-bouquet
example : Nonempty TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- Condition nontrivial of knaster-balogh-bouquet
example : Nontrivial TopologyByExample.Balogh.Bouquet :=
    inferInstance
-- knaster-tychonoff-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterTychonoffPlankBouquet := inferInstance
-- knaster-tychonoff-plank-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-tychonoff-plank-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterTychonoffPlankBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.plank_card
-- knaster-tychonoff-plank-bouquet: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.KnasterTychonoffPlankBouquet.not_completelyNormalSpace
-- knaster-tychonoff-plank-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterTychonoffPlankBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-tychonoff-plank-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-tychonoff-plank-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterTychonoffPlankBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-tychonoff-plank-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.BouquetClassical.plank_not_tight
-- knaster-tychonoff-plank-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.countablyMetacompactSpace
-- knaster-tychonoff-plank-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.hasDispersionPoint
-- knaster-tychonoff-plank-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-tychonoff-plank-bouquet: lindelof = false
example : ¬(LindelofSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_lindelofSpace
-- knaster-tychonoff-plank-bouquet: normal = true
example : NormalSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.normalSpace
-- knaster-tychonoff-plank-bouquet: paracompact = true
example : ParacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.CompactParacompactProfiles.knasterTychonoffPlankBouquet_paracompactSpace
-- knaster-tychonoff-plank-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.BouquetClassical.plank_not_radial
-- knaster-tychonoff-plank-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_isMeagre_univ
-- knaster-tychonoff-plank-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
    TopologyByExample.MediumCluster10.knasterTychonoffPlankBouquet_not_sequentiallyDiscreteSpace
-- knaster-tychonoff-plank-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.t2Space
-- Condition nonempty of knaster-tychonoff-plank-bouquet
example : Nonempty TopologyByExample.KnasterTychonoffPlankBouquet :=
    inferInstance
-- Condition nontrivial of knaster-tychonoff-plank-bouquet
example : Nontrivial TopologyByExample.KnasterTychonoffPlankBouquet :=
    TopologyByExample.KnasterTychonoffPlankBouquet.nontrivial
-- kunen-ch-corson-diag-quot-prod-seq
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-diag-quot-prod-seq: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorsonDiagQuotProdSeq_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-diag-quot-prod-seq: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.compactSpace
-- kunen-ch-corson-diag-quot-prod-seq: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_completelyNormalSpace
-- kunen-ch-corson-diag-quot-prod-seq: corson-compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.corsonCompactSpace
-- kunen-ch-corson-diag-quot-prod-seq: countable-chain-condition = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.ccc
-- kunen-ch-corson-diag-quot-prod-seq: first-countable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_firstCountableTopology
-- kunen-ch-corson-diag-quot-prod-seq: separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.not_separableSpace
-- kunen-ch-corson-diag-quot-prod-seq: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.t2Space
-- kunen-ch-corson-diag-quot-prod-seq: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.weightAtMostContinuum
-- kunen-ch-corson-diag-quot-prod-seq: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-diag-quot-prod-seq
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.nonempty
-- Condition nontrivial of kunen-ch-corson-diag-quot-prod-seq
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonDiagQuotProdSeq.nontrivial
-- large-cocountable-attachment-unit-interval
noncomputable example : TopologicalSpace TopologyByExample.CocountableAttachment.Large := inferInstance
-- large-cocountable-attachment-unit-interval: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.CocountableAttachment.Large ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CocountableAttachment.Large.large
-- large-cocountable-attachment-unit-interval: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- large-cocountable-attachment-unit-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CocountableAttachment.Large) :=
    TopologyByExample.CocountableAttachment.Large.not_homogeneous
-- large-cocountable-attachment-unit-interval: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CocountableAttachment.Large :=
    TopologyByExample.CocountableAttachment.Large.preirreducibleSpace
-- large-cocountable-attachment-unit-interval: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- large-cocountable-attachment-unit-interval: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CocountableAttachment.Large) :=
    TopologyByExample.CocountableAttachment.Large.not_totallyPathDisconnected
-- Condition nonempty of large-cocountable-attachment-unit-interval
example : Nonempty TopologyByExample.CocountableAttachment.Large :=
    inferInstance
-- list-wedge-large-discrete-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Large := inferInstance
-- list-wedge-large-discrete-bouquet: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.ListWedge.Large ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.ListWedge.Large.not_cardinalityAtMostTwoToContinuum
-- list-wedge-large-discrete-bouquet: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Large) :=
    TopologyByExample.ListWedge.Large.not_fixedPointProperty
-- list-wedge-large-discrete-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Large :=
    inferInstance
-- list-wedge-large-discrete-bouquet: lindelof = false
example : ¬(LindelofSpace TopologyByExample.ListWedge.Large) :=
    TopologyByExample.ListWedge.Large.not_lindelofSpace
-- list-wedge-large-discrete-bouquet: t1 = true
example : T1Space TopologyByExample.ListWedge.Large :=
    inferInstance
-- Condition nonempty of list-wedge-large-discrete-bouquet
example : Nonempty TopologyByExample.ListWedge.Large :=
    inferInstance
-- luzin-comb-compact
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) := inferInstance
-- luzin-comb-compact: arc-connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.injectivelyPathConnectedSpace
-- luzin-comb-compact: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCombCompact.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.LuzinCombCompact.cardinalityAtMostContinuum
-- luzin-comb-compact: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.compactSpace
-- luzin-comb-compact: completely-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.completelyNormalSpace
-- luzin-comb-compact: connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.preconnectedSpace
-- luzin-comb-compact: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.firstCountableTopology
-- luzin-comb-compact: has-countable-dispersion-set = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.not_hasCountableDispersionSet
-- luzin-comb-compact: hereditarily-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.LuzinCombCompact.not_hereditarilyParacompactSpace
-- luzin-comb-compact: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.hereditarilySeparableSpace
-- luzin-comb-compact: locally-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.LuzinCombCompact.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster5MainClosures.LuzinCombCompactClosures.not_locallyConnectedSpace
-- luzin-comb-compact: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.t2Space
-- luzin-comb-compact: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.weightAtMostContinuum
-- Condition nonempty of luzin-comb-compact
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.nonempty
-- Condition nontrivial of luzin-comb-compact
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.LuzinCombCompact.Space required_pos_ch) :=
    TopologyByExample.LuzinCombCompact.nontrivial
-- marked-balogh-fan-plus-figure-eight
noncomputable example : TopologicalSpace (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space) ⊕ TopologyByExample.FigureEight) := inferInstance
-- marked-balogh-fan-plus-figure-eight: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space) ⊕ TopologyByExample.FigureEight) :=
    TopologyByExample.IntervalFan.marked_sum
-- Condition nonempty of marked-balogh-fan-plus-figure-eight
example : Nonempty (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space) ⊕ TopologyByExample.FigureEight) :=
    inferInstance
-- measure-algebra-stone-space
noncomputable example : TopologicalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := inferInstance
-- measure-algebra-stone-space: compact = true
example : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
-- measure-algebra-stone-space: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
-- measure-algebra-stone-space: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
-- measure-algebra-stone-space: finite = false
example : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
    TopologyByExample.MeasureAlgebraStoneSpace.not_finite
-- measure-algebra-stone-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
    TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
-- measure-algebra-stone-space: t2 = true
example : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.t2Space
-- measure-algebra-stone-space: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
-- Condition nonempty of measure-algebra-stone-space
example : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.nonempty
-- Condition nontrivial of measure-algebra-stone-space
example : Nontrivial TopologyByExample.MeasureAlgebraStoneSpace.Space :=
    TopologyByExample.MeasureAlgebraStoneSpace.nontrivial
-- miller-mad-psi-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) := inferInstance
-- miller-mad-psi-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.biconnectedSpace required_pos_ch
-- miller-mad-psi-attachment: completely-regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.completelyRegularSpace required_pos_ch
-- miller-mad-psi-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.countablyMetacompactSpace required_pos_ch
-- miller-mad-psi-attachment: countably-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_not_countablyParacompactSpace required_pos_ch
-- miller-mad-psi-attachment: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_firstCountableTopology required_pos_ch
-- miller-mad-psi-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_hasCountableDispersionSet required_pos_ch
-- miller-mad-psi-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.not_hasDispersionPoint required_pos_ch
-- miller-mad-psi-attachment: normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.not_normalSpace required_pos_ch
-- miller-mad-psi-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_not_pseudocompactSpace required_pos_ch
-- miller-mad-psi-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerMADPsi_separableSpace required_pos_ch
-- miller-mad-psi-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.t2Space required_pos_ch
-- Condition nonempty of miller-mad-psi-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.nonempty required_pos_ch
-- Condition nontrivial of miller-mad-psi-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerMADPsi required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerMADPsi.nontrivial required_pos_ch
-- miller-nyikos-two-limit-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-two-limit-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.cardinality_eq_continuum required_pos_diamond
-- miller-nyikos-two-limit-blowup: coherent = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_coherentSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-two-limit-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-two-limit-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-two-limit-blowup: lindelof = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: strongly-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-two-limit-blowup: t1 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.t1Space required_pos_diamond
-- miller-nyikos-two-limit-blowup: t2 = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.not_t2Space required_pos_diamond
-- miller-nyikos-two-limit-blowup: weakly-locally-compact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerNyikosTwoLimitBlowUp.not_weaklyLocallyCompactSpace required_pos_diamond
-- Condition nonempty of miller-nyikos-two-limit-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-two-limit-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp required_pos_diamond) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.nontrivial required_pos_diamond
-- miller-power-sorgenfrey-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) := inferInstance
-- miller-power-sorgenfrey-blowup: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.biconnectedSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: cardinality-c = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_card_c required_pos_ch
-- miller-power-sorgenfrey-blowup: completely-regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.completelyRegularSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_countablyTightSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: countably-metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_hasCountableDispersionSet required_pos_ch
-- miller-power-sorgenfrey-blowup: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-sorgenfrey-blowup: normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(NormalSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.not_normalSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_pseudocompactSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_separableSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.sorgenfrey_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-sorgenfrey-blowup: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-sorgenfrey-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-sorgenfrey-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerSorgenfreyBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerSorgenfreyBlowUp.nontrivial required_pos_ch
-- nyikos-bella-ch-radial
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) := inferInstance
-- nyikos-bella-ch-radial: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.NyikosBellaChRadial.cardinalityAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nyikosBellaChRadial_cardinalityContinuum required_pos_ch
-- nyikos-bella-ch-radial: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.compactSpace required_pos_ch
-- nyikos-bella-ch-radial: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_completelyNormalSpace required_pos_ch
-- nyikos-bella-ch-radial: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_countablyTightSpace required_pos_ch
-- nyikos-bella-ch-radial: hereditarily-separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadial.not_hereditarilySeparableSpace required_pos_ch
-- nyikos-bella-ch-radial: radial = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.radialSpace required_pos_ch
-- nyikos-bella-ch-radial: scattered = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.scatteredSpace required_pos_ch
-- nyikos-bella-ch-radial: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.separableSpace required_pos_ch
-- nyikos-bella-ch-radial: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.t2Space required_pos_ch
-- nyikos-bella-ch-radial: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.weightAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.zeroDimensionalSpace required_pos_ch
-- Condition nonempty of nyikos-bella-ch-radial
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.nonempty required_pos_ch
-- Condition nontrivial of nyikos-bella-ch-radial
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.NyikosBellaChRadial.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadial.nontrivial required_pos_ch
-- omega-one-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) := inferInstance
-- omega-one-succ-scott
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
-- omega-one-succ-scott: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_injectivelyPathConnectedSpace
-- omega-one-succ-scott: b-space = true
example : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOneSuccScottSpace_cardinality_at_most
-- Case 1 of omega-one-succ-scott/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 2 of omega-one-succ-scott/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 1 of omega-one-succ-scott/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- Case 2 of omega-one-succ-scott/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneSuccScottSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.omegaOneSuccScottSpace_mk
-- omega-one-succ-scott: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.omegaOneSuccScottSpace_completelyNormalSpace
-- omega-one-succ-scott: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_piCharacter
-- omega-one-succ-scott: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_countablyTightSpace
-- omega-one-succ-scott: countable = false
example : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_countable
-- omega-one-succ-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
-- omega-one-succ-scott: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_hasCountableDispersionSet
-- omega-one-succ-scott: hereditarily-connected = true
example : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.OmegaOneSuccScottSpace.hereditarilyConnected
-- omega-one-succ-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.OmegaOneSuccScottSpace.preirreducibleSpace
-- omega-one-succ-scott: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.omegaOneSuccScottSpace_not_scatteredSpace
-- omega-one-succ-scott: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.omegaOneSuccScottSpace_separableSpace
-- omega-one-succ-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) :=
    TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
-- omega-one-succ-scott: t0 = true
example : T0Space TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-succ-scott: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneSuccScottSpace :=
    TopologyByExample.OmegaOneSuccScottSpace.ultraconnectedSpace
-- Condition nonempty of omega-one-succ-scott
example : Nonempty TopologyByExample.OmegaOneSuccScottSpace :=
    inferInstance
-- omega-one-tail-circle-plus-point
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailCirclePlusPoint := inferInstance
-- omega-one-tail-circle-plus-point: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_injectivelyPathConnectedSpace
-- omega-one-tail-circle-plus-point: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_biconnectedSpace
-- omega-one-tail-circle-plus-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailCirclePlusPoint = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.card_c
-- omega-one-tail-circle-plus-point: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.coherent
-- omega-one-tail-circle-plus-point: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_compactSpace
-- omega-one-tail-circle-plus-point: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.completelyNormalSpace
-- omega-one-tail-circle-plus-point: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-circle-plus-point: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.countablyCompactSpace
-- omega-one-tail-circle-plus-point: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.not_extremallyDisconnected
-- omega-one-tail-circle-plus-point: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-circle-plus-point: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.firstCountable
-- omega-one-tail-circle-plus-point: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-circle-plus-point: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-circle-plus-point: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-circle-plus-point: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.locallyCompact
-- omega-one-tail-circle-plus-point: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.locallyPathConnectedSpace
-- omega-one-tail-circle-plus-point: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-circle-plus-point: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailCirclePlusPoint, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-circle-plus-point: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.not_scatteredSpace
-- omega-one-tail-circle-plus-point: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.secondCategory
-- omega-one-tail-circle-plus-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailCirclePlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-circle-plus-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.CirclePlusPoint.separable
-- omega-one-tail-circle-plus-point: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-circle-plus-point: t0 = true
example : T0Space TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.t0Space
-- omega-one-tail-circle-plus-point: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.ultraconnectedSpace
-- omega-one-tail-circle-plus-point: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-circle-plus-point: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-circle-plus-point: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-circle-plus-point
example : Nonempty TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.nonempty
-- Condition nontrivial of omega-one-tail-circle-plus-point
example : Nontrivial TopologyByExample.OmegaOneTailCirclePlusPoint :=
    TopologyByExample.OmegaOneTailCirclePlusPoint.nontrivial
-- omega-one-tail-half-disc
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHalfDisc := inferInstance
-- omega-one-tail-half-disc: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.injectivelyPathConnectedSpace
-- omega-one-tail-half-disc: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_biconnectedSpace
-- omega-one-tail-half-disc: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailHalfDisc = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.card_c
-- omega-one-tail-half-disc: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.coherent
-- omega-one-tail-half-disc: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_compactSpace
-- omega-one-tail-half-disc: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.OmegaOneTailHalfDisc.not_completelyNormalSpace
-- omega-one-tail-half-disc: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-half-disc: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.countablyCompactSpace
-- omega-one-tail-half-disc: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.not_extremallyDisconnected
-- omega-one-tail-half-disc: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-half-disc: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.firstCountable
-- omega-one-tail-half-disc: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-half-disc: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-half-disc: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-half-disc: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.locallyInjectivelyPathConnectedSpace
-- omega-one-tail-half-disc: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.not_locallyCompact
-- omega-one-tail-half-disc: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-half-disc: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailHalfDisc, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-half-disc: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.secondCategory
-- omega-one-tail-half-disc: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-half-disc: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHalfDisc.separable
-- omega-one-tail-half-disc: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-half-disc: t0 = true
example : T0Space TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.t0Space
-- omega-one-tail-half-disc: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.ultraconnectedSpace
-- omega-one-tail-half-disc: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-half-disc: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailHalfDisc) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-half-disc: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailHalfDisc) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.spread_tail_halfDisc))
-- Condition nonempty of omega-one-tail-half-disc
example : Nonempty TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.nonempty
-- Condition nontrivial of omega-one-tail-half-disc
example : Nontrivial TopologyByExample.OmegaOneTailHalfDisc :=
    TopologyByExample.OmegaOneTailHalfDisc.nontrivial
-- one-point-compactification-l2-cocountable-hedgehog
noncomputable example : TopologicalSpace TopologyByExample.SatW2CocountableHedgehog.Space := inferInstance
-- one-point-compactification-l2-cocountable-hedgehog: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- one-point-compactification-l2-cocountable-hedgehog: compact = true
example : CompactSpace TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- one-point-compactification-l2-cocountable-hedgehog: k2-hausdorff = true
example : TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- one-point-compactification-l2-cocountable-hedgehog: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.SatW2CocountableHedgehog.Space) :=
    TopologyByExample.SatW2CocountableHedgehog.not_kcSpace
-- one-point-compactification-l2-cocountable-hedgehog: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- one-point-compactification-l2-cocountable-hedgehog: t2 = false
example : ¬(T2Space TopologyByExample.SatW2CocountableHedgehog.Space) :=
    TopologyByExample.SatW2CocountableHedgehog.not_t2Space
-- Condition nonempty of one-point-compactification-l2-cocountable-hedgehog
example : Nonempty TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- Condition nontrivial of one-point-compactification-l2-cocountable-hedgehog
example : Nontrivial TopologyByExample.SatW2CocountableHedgehog.Space :=
    inferInstance
-- one-point-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension Unit) := inferInstance
-- one-point-open-extension: subsingleton = false
example : ¬(Subsingleton (TopologyByExample.OpenExtension Unit)) :=
    mt Cardinal.le_one_iff_subsingleton.mpr (by rw [TopologyByExample.Cardinals.Sizes.onePointOpenExtension]; norm_num)
-- one-point-open-extension: at-least-three-points = false
example : ¬(3 ≤ Cardinal.mk (TopologyByExample.OpenExtension Unit)) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointOpenExtension]; norm_num
-- opc-cofinite-with-discrete-tail
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.CofiniteWithDiscreteTail) := inferInstance
-- Condition nonempty of opc-cofinite-with-discrete-tail
example : Nonempty (OnePoint TopologyByExample.CofiniteWithDiscreteTail) :=
    inferInstance
-- open-extension-branching-chains-scott
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) := inferInstance
-- Condition nonempty of open-extension-branching-chains-scott
example : Nonempty (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) :=
    inferInstance
-- Condition nontrivial of open-extension-branching-chains-scott
example : Nontrivial (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) :=
    inferInstance
-- open-extension-cofinite-naturals
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) := inferInstance
-- Condition nonempty of open-extension-cofinite-naturals
example : Nonempty (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
    inferInstance
-- Condition nontrivial of open-extension-cofinite-naturals
example : Nontrivial (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
    inferInstance
-- open-rigid-dendrite
noncomputable example : TopologicalSpace TopologyByExample.OpenRigidDendrite := inferInstance
-- open-rigid-dendrite: compact = false
example : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_compactSpace
-- open-rigid-dendrite: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
-- open-rigid-dendrite: contractible = true
example : ContractibleSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.contractibleSpace
-- open-rigid-dendrite: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
-- open-rigid-dendrite: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
-- open-rigid-dendrite: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
-- open-rigid-dendrite: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.locallyCompactSpace
-- open-rigid-dendrite: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
-- open-rigid-dendrite: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.rigidSpace
-- open-rigid-dendrite: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.secondCountableTopology
-- open-rigid-dendrite: t2 = true
example : T2Space TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.t2Space
-- Condition nonempty of open-rigid-dendrite
example : Nonempty TopologyByExample.OpenRigidDendrite :=
    (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
-- Condition nontrivial of open-rigid-dendrite
example : Nontrivial TopologyByExample.OpenRigidDendrite :=
    TopologyByExample.OpenRigidDendrite.nontrivial
-- rationals-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension ℚ) := inferInstance
-- ray-extension-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionBernsteinCone := inferInstance
-- ray-extension-bernstein-cone: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.injectivelyPathConnectedSpace
-- ray-extension-bernstein-cone: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_biconnectedSpace
-- ray-extension-bernstein-cone: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.coherentSpace
-- ray-extension-bernstein-cone: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.completelyNormalSpace
-- ray-extension-bernstein-cone: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_countablyMetacompactSpace
-- ray-extension-bernstein-cone: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_hasCountableDispersionSet
-- ray-extension-bernstein-cone: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_locallyCompactSpace
-- ray-extension-bernstein-cone: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.locallyConnectedSpace
-- ray-extension-bernstein-cone: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_locallyPathConnectedSpace
-- ray-extension-bernstein-cone: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_locallyRelativelyCompactSpace
-- ray-extension-bernstein-cone: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.RayExtensionBernsteinCone.not_scatteredSpace
-- ray-extension-bernstein-cone: second-countable = true
example : SecondCountableTopology TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.secondCountableTopology
-- ray-extension-bernstein-cone: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionBernsteinCone) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.not_semiregularSpace
-- ray-extension-bernstein-cone: t0 = true
example : T0Space TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.t0Space
-- ray-extension-bernstein-cone: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.ultraconnectedSpace
-- ray-extension-bernstein-cone: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionBernsteinConeClosures.weaklyLocallyCompactSpace
-- Condition nonempty of ray-extension-bernstein-cone
example : Nonempty TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.nonempty
-- Condition nontrivial of ray-extension-bernstein-cone
example : Nontrivial TopologyByExample.RayExtensionBernsteinCone :=
    TopologyByExample.RayExtensionBernsteinCone.nontrivial
-- real-power
noncomputable example : TopologicalSpace (ℕ → ℝ) := inferInstance
-- real-power: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
-- real-power: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) :=
    TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
-- real-power: contractible = true
example : ContractibleSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_contractible
-- real-power: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
-- real-power: embeddable-in-euclidean-space = false
example : ¬(TopologyByExample.EuclideanEmbeddable (ℕ → ℝ)) :=
    TopologyByExample.EuclideanEmbeddable.noRealPower
-- real-power: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
-- real-power: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
-- real-power: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint (ℕ → ℝ)) :=
    TopologyByExample.CutMore.realPower
-- real-power: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) :=
    TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
-- real-power: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace (ℕ → ℝ) :=
    TopologyByExample.vectorTopology
-- real-power: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) :=
    TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
-- Result real-power/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.RealPower.exists_isEmbedding
assert_standard_axioms TopologyByExample.RealPower.exists_isEmbedding
-- Condition nonempty of real-power
example : Nonempty (ℕ → ℝ) :=
    inferInstance
-- Condition nontrivial of real-power
example : Nontrivial (ℕ → ℝ) :=
    inferInstance
-- right-order-integers
noncomputable example : TopologicalSpace TopologyByExample.RightOrderIntegers := inferInstance
-- right-order-integers: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.abelian
-- right-order-integers: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.not_anticompactSpace
-- right-order-integers: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.coherentSpace
-- right-order-integers: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
-- right-order-integers: compact = false
example : ¬(CompactSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_compact
-- right-order-integers: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.completelyNormalSpace
-- right-order-integers: connected = true
example : PreconnectedSpace TopologyByExample.RightOrderIntegers :=
    inferInstance
-- right-order-integers: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_cdh
-- right-order-integers: countable-homeomorphism-group = true
example : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.countableHomeo
-- right-order-integers: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.preirreducibleSpace
-- right-order-integers: locally-compact = true
example : LocallyCompactSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.locallyCompactSpace
-- right-order-integers: second-countable = true
example : SecondCountableTopology TopologyByExample.RightOrderIntegers :=
    TopologyByExample.MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology
-- right-order-integers: t0 = true
example : T0Space TopologyByExample.RightOrderIntegers :=
    inferInstance
-- right-order-integers: t1 = false
example : ¬(T1Space TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_t1
-- right-order-integers: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
    TopologyByExample.RightOrderIntegers.not_torsion
-- right-order-integers: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.ultraconnectedSpace
-- right-order-integers: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers :=
    TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
-- Condition nonempty of right-order-integers
example : Nonempty TopologyByExample.RightOrderIntegers :=
    inferInstance
-- Condition nontrivial of right-order-integers
example : Nontrivial TopologyByExample.RightOrderIntegers :=
    inferInstance
-- rp2-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.RealProjectivePlane × unitInterval) := inferInstance
-- rp2-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectivePlane × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectivePlane
-- rsw-two-coordinate-section
noncomputable example : TopologicalSpace (TopologyByExample.FiniteRSW.Cut 2) := inferInstance
-- rsw-two-coordinate-section: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- rsw-two-coordinate-section: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FiniteRSW.Cut 2)) :=
    TopologyByExample.FiniteRSW.not_dimAtMostOne
-- rsw-two-coordinate-section: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_two_finiteDimensional
-- rsw-two-coordinate-section: separable = true
example : TopologicalSpace.SeparableSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- rsw-two-coordinate-section: totally-separated = true
example : TotallySeparatedSpace (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_two_totallySeparated
-- Condition nonempty of rsw-two-coordinate-section
example : Nonempty (TopologyByExample.FiniteRSW.Cut 2) :=
    inferInstance
-- Condition nontrivial of rsw-two-coordinate-section
example : Nontrivial (TopologyByExample.FiniteRSW.Cut 2) :=
    TopologyByExample.FiniteRSW.cut_nontrivial
-- sigma-compact-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne := inferInstance
-- sigma-compact-uniform-ultrafilter-omega1: baire = false
example : ¬(BaireSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_baireSpace
-- sigma-compact-uniform-ultrafilter-omega1: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.biconnectedSpace
-- sigma-compact-uniform-ultrafilter-omega1: compact = false
example : ¬(CompactSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_compactSpace
-- sigma-compact-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- sigma-compact-uniform-ultrafilter-omega1: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- sigma-compact-uniform-ultrafilter-omega1: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_homogeneousSpace
-- sigma-compact-uniform-ultrafilter-omega1: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.locallyConnectedSpace
-- sigma-compact-uniform-ultrafilter-omega1: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_separableSpace
-- sigma-compact-uniform-ultrafilter-omega1: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.sigmaCompactSpace
-- sigma-compact-uniform-ultrafilter-omega1: t1 = true
example : T1Space TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.t1Space
-- sigma-compact-uniform-ultrafilter-omega1: t2 = false
example : ¬(T2Space TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.not_t2Space
-- sigma-compact-uniform-ultrafilter-omega1: gdelta-points = false
example : ¬(∀ x : TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- sigma-compact-uniform-ultrafilter-omega1: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_spread))
-- sigma-compact-uniform-ultrafilter-omega1: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.sigmaUniform_tightness))
-- sigma-compact-uniform-ultrafilter-omega1: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.sigmaUniform_size
-- sigma-compact-uniform-ultrafilter-omega1: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.sigmaUniform_piCharacter))
-- Condition nonempty of sigma-compact-uniform-ultrafilter-omega1
example : Nonempty TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of sigma-compact-uniform-ultrafilter-omega1
example : Nontrivial TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
    TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.nontrivial
-- sigma-product-real-lines
noncomputable example : TopologicalSpace (↥(TopologyByExample.PointGames.sigmaGroup ℝ)) := inferInstance
-- sigma-product-real-lines: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (↥(TopologyByExample.PointGames.sigmaGroup ℝ))) :=
    TopologyByExample.PointGames.sigma_not_piCharacter
-- sigma-product-real-lines: dieudonne-complete = false
example : ¬(TopologyByExample.DieudonneCompleteSpace (↥(TopologyByExample.PointGames.sigmaGroup ℝ))) :=
    TopologyByExample.PointGames.sigma_not_dieudonne
-- sigma-product-real-lines: proximal = true
example : TopologyByExample.ProximalSpace (↥(TopologyByExample.PointGames.sigmaGroup ℝ)) :=
    TopologyByExample.PointGames.sigma_proximal
-- sigma-product-real-lines: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace (↥(TopologyByExample.PointGames.sigmaGroup ℝ)) :=
    TopologyByExample.PointGames.sigma_vector
-- Result sigma-product-real-lines/countable-support-cube: A closed countably compact noncompact cube
noncomputable example := @TopologyByExample.PointGames.sigma_cube_properties
assert_standard_axioms TopologyByExample.PointGames.sigma_cube_properties
-- Condition nonempty of sigma-product-real-lines
example : Nonempty (↥(TopologyByExample.PointGames.sigmaGroup ℝ)) :=
    inferInstance
-- singular-toronto
noncomputable example : TopologicalSpace TopologyByExample.SingularToronto.Space := inferInstance
-- singular-toronto: countable-sets-closed = true
example : TopologyByExample.CountableSetsClosed TopologyByExample.SingularToronto.Space :=
    TopologyByExample.SingularToronto.countable_closed
-- singular-toronto: pseudoradial = false
example : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.SingularToronto.Space) :=
    TopologyByExample.SingularToronto.not_pseudo
-- singular-toronto: toronto = true
example : TopologyByExample.TorontoSpace TopologyByExample.SingularToronto.Space :=
    TopologyByExample.SingularToronto.toronto
-- Result singular-toronto/cardinality: Cardinality of the union of the layers
noncomputable example := @TopologyByExample.SingularToronto.size
assert_standard_axioms TopologyByExample.SingularToronto.size
-- Condition nonempty of singular-toronto
example : Nonempty TopologyByExample.SingularToronto.Space :=
    inferInstance
-- Condition nontrivial of singular-toronto
example : Nontrivial TopologyByExample.SingularToronto.Space :=
    inferInstance
-- smyth-powerdomain-rationals
noncomputable example : TopologicalSpace (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
-- smyth-powerdomain-rationals: baire = false
example : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.rat_not_baireSpace
-- smyth-powerdomain-rationals: compact = false
example : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.not_compactSpace
-- smyth-powerdomain-rationals: core-compact = false
example : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
-- smyth-powerdomain-rationals: countable = false
example : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) :=
    TopologyByExample.SmythPowerdomain.not_countable
-- smyth-powerdomain-rationals: cardinality-c = true
example : Cardinal.mk (TopologyByExample.SmythPowerdomain ℚ) = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_smythRat
-- Condition nonempty of smyth-powerdomain-rationals
example : Nonempty (TopologyByExample.SmythPowerdomain ℚ) :=
    inferInstance
-- sphere-cross-rp2
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := inferInstance
-- sphere-cross-rp2: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.eulerProduct
-- sphere-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × unitInterval) := inferInstance
-- sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × unitInterval)) :=
    TopologyByExample.Cylinders.sphere
-- sum-of-indiscrete-spaces-of-all-finite-sizes
noncomputable example : TopologicalSpace TopologyByExample.SatW2SumFiniteIndiscrete.Space := inferInstance
-- sum-of-indiscrete-spaces-of-all-finite-sizes: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SatW2SumFiniteIndiscrete.Space) :=
    TopologyByExample.SatW2SumFiniteIndiscrete.not_finitelyManyOrbitsSpace
-- sum-of-indiscrete-spaces-of-all-finite-sizes: open-orbits = true
example : TopologyByExample.OpenOrbitsSpace TopologyByExample.SatW2SumFiniteIndiscrete.Space :=
    inferInstance
-- sum-of-indiscrete-spaces-of-all-finite-sizes: t1 = false
example : ¬(T1Space TopologyByExample.SatW2SumFiniteIndiscrete.Space) :=
    TopologyByExample.SatW2SumFiniteIndiscrete.not_t1Space
-- Condition nonempty of sum-of-indiscrete-spaces-of-all-finite-sizes
example : Nonempty TopologyByExample.SatW2SumFiniteIndiscrete.Space :=
    inferInstance
-- Condition nontrivial of sum-of-indiscrete-spaces-of-all-finite-sizes
example : Nontrivial TopologyByExample.SatW2SumFiniteIndiscrete.Space :=
    inferInstance
-- three-closed-intervals
noncomputable example : TopologicalSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval) := inferInstance
-- three-closed-intervals: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((unitInterval ⊕ unitInterval) ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.threeClosedIntervals_not_cdh
-- Result three-closed-intervals/closure-interior-closure: The corresponding closure–complement subset is a finite interval sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
-- three-sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PThree := inferInstance
-- three-sphere-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.compact
-- three-sphere-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.connected
-- three-sphere-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.cw
-- three-sphere-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.euler
-- three-sphere-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree) :=
    TopologyByExample.Wild.PThree.orbits
-- three-sphere-paired-cylinders: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.hspace
-- three-sphere-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree) :=
    TopologyByExample.Wild.PThree.hfpp
-- three-sphere-paired-cylinders: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.simply
-- three-sphere-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree :=
    TopologyByExample.Wild.PThree.hom
-- Condition nonempty of three-sphere-paired-cylinders
example : Nonempty TopologyByExample.Wild.PThree :=
    inferInstance
-- two-point-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete := inferInstance
-- two-point-indiscrete: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    TopologyByExample.SampleTrivialResolutions.twoPointIndiscrete_abelianHomeo
-- two-point-indiscrete: at-least-three-points = false
example : ¬(3 ≤ Cardinal.mk TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete) :=
    TopologyByExample.SmallCardinalities.not_three TopologyByExample.SmallCardinalities.pair
-- two-point-indiscrete: finite = true
example : Finite TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    inferInstance
-- two-point-indiscrete: indiscrete = true
example : IndiscreteTopology TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    inferInstance
-- two-point-indiscrete: nondegenerate = true
example : Nontrivial TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    ⟨(WithTopology.equiv Bool ⊤).symm false, (WithTopology.equiv Bool ⊤).symm true, fun h ↦ Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective h)⟩
-- two-point-indiscrete: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    TopologyByExample.SampleTrivialResolutions.twoPointIndiscrete_uniquelyHomogeneous
-- two-point-indiscrete: subsingleton = false
example : ¬(Subsingleton TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete) :=
    mt Cardinal.le_one_iff_subsingleton.mpr (by rw [TopologyByExample.SmallCardinalities.pair]; norm_num)
-- Condition nonempty of two-point-indiscrete
example : Nonempty TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    ⟨(WithTopology.equiv Bool ⊤).symm false⟩
-- Condition nontrivial of two-point-indiscrete
example : Nontrivial TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete :=
    ⟨(WithTopology.equiv Bool ⊤).symm false, (WithTopology.equiv Bool ⊤).symm true, fun h ↦ Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective h)⟩

end TopologyByExample.Generated.ContentCheck.Spaces09
