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
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardCPlus
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardNovakPowers
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTreeProducts
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CorePowerTransfers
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
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableRealCone
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.ComplementClosureIntervals
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.CuratedPruningPass3Spaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubledBaireMillerSet
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FenceFan
public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportFilters
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InterlaceCompact
public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicDowkerCone
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.ListDispersion
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProducts
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.Spaces.OpenLongRaySigmaBasis
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RefinementOrder
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidCWComponent
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Spaces.TranslationHomeoFixed
public import TopologyByExample.Spaces.TychonoffCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.BroomOrbits
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CutMore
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
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMoreSlope
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IrrationalSlopeBiconnected
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareAttachments
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreBoundary
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenLongRayMetacompact
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderedOrbitCountsPlus
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PositiveExtentExamples
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderLeftRay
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
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SplittingNumber
public import TopologyByExample.Theorems.SquareConeArcs
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch7Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterAttachmentTransfers
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 03)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces03

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- indiscrete-spaces: Indiscrete spaces
noncomputable example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] : TopologicalSpace (X) := inferInstance
-- Family value indiscrete-spaces/compact: compact = true
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance
-- Family value indiscrete-spaces/indiscrete: indiscrete = true
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    IndiscreteTopology X :=
    inferInstance
-- Family value indiscrete-spaces/nonempty: nonempty = true when nontrivial
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X :=
    inferInstance
-- Family value indiscrete-spaces/nontrivial: subsingleton = false when nontrivial
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton X
-- Family value indiscrete-spaces/second-countable: second-countable = true
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- Result indiscrete-spaces/open-sets: The open sets
noncomputable example := @TopologyByExample.IndiscreteTopology.isOpen_iff
assert_standard_axioms TopologyByExample.IndiscreteTopology.isOpen_iff
-- Result indiscrete-spaces/every-map-continuous: Every map into the space is continuous
noncomputable example := @TopologyByExample.IndiscreteTopology.continuous
assert_standard_axioms TopologyByExample.IndiscreteTopology.continuous
-- Result indiscrete-spaces/every-sequence-converges: Every sequence converges to every point
noncomputable example := @TopologyByExample.IndiscreteTopology.tendsto
assert_standard_axioms TopologyByExample.IndiscreteTopology.tendsto
-- alexandroff-duplicate-cofinite-naturals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) := inferInstance
-- alexandroff-duplicate-cofinite-naturals: extremally-disconnected = false
public theorem certe3c14231cc3f3b03 : ¬(ExtremallyDisconnected (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
    TopologyByExample.AlexandroffDuplicate.not_extremallyDisconnected_cofiniteNat
-- Condition nonempty of alexandroff-duplicate-cofinite-naturals
public theorem cert13e5532beef36864 : Nonempty (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-cofinite-naturals
public theorem certa60e89b57336a6f7 : Nontrivial (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- attached-compact-dispersion-cantor
noncomputable example : TopologicalSpace TopologyByExample.AttachedCompactDispersionCantor := inferInstance
-- attached-compact-dispersion-cantor: cardinality-c = true
public theorem cert1a7a143d93826303 : Cardinal.mk TopologyByExample.AttachedCompactDispersionCantor = Cardinal.continuum :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_cardinal_eq
-- attached-compact-dispersion-cantor: coherent = false
public theorem cert3af1583a11381c9f : ¬(TopologyByExample.CoherentSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_coherentSpace
-- attached-compact-dispersion-cantor: compact = true
public theorem certcaab92a9c6e33e3a : CompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.compactSpace
-- attached-compact-dispersion-cantor: first-countable = true
public theorem certd21dc47c3655cfc9 : FirstCountableTopology TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_firstCountableTopology
-- attached-compact-dispersion-cantor: has-dispersion-point = true
public theorem certe488967332456c53 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
-- attached-compact-dispersion-cantor: locally-compact = false
public theorem certba622c09b7cf3df4 : ¬(LocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_locallyCompactSpace
-- attached-compact-dispersion-cantor: second-category = true
public theorem cert88dea73cc3180e76 : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_isMeagre_univ
-- attached-compact-dispersion-cantor: semiregular = false
public theorem cert63d19e82da0af798 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_semiregularSpace
-- attached-compact-dispersion-cantor: separable = true
public theorem certa153ad7ad96bccf3 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_separableSpace
-- attached-compact-dispersion-cantor: sigma-locally-finite-base = false
public theorem cert5eedca4d8d6edd84 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_sigmaLocallyFiniteBase
-- attached-compact-dispersion-cantor: strongly-connected = false
public theorem certd919fcc635c9001d : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
-- attached-compact-dispersion-cantor: t0 = true
public theorem certb965932a90080038 : T0Space TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.t0Space
-- attached-compact-dispersion-cantor: t1 = false
public theorem certf7f01e6a45a0ace5 : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
-- Condition nonempty of attached-compact-dispersion-cantor
public theorem certd2b8330678386a5c : Nonempty TopologyByExample.AttachedCompactDispersionCantor :=
    inferInstance
-- Condition nontrivial of attached-compact-dispersion-cantor
public theorem cert0cfd570184337599 : Nontrivial TopologyByExample.AttachedCompactDispersionCantor :=
    inferInstance
-- balogh-dowker
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Space := inferInstance
-- balogh-dowker: cardinality-c = true
public theorem certa8e32001dbcb9d7c : Cardinal.mk TopologyByExample.Balogh.Space = Cardinal.continuum :=
    TopologyByExample.MainClosures.baloghDowker_cardinal_eq
-- balogh-dowker: completely-normal = true
public theorem cert7f87adc4ee3f3012 : CompletelyNormalSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: countable-chain-condition = false
public theorem certf3cc653c574c2352 : ¬(∀ S : Set (Set TopologyByExample.Balogh.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.baloghDowker_not_ccc
-- balogh-dowker: countably-metacompact = false
public theorem certd078d221a87ae7f5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) :=
    TopologyByExample.Balogh.not_countablyMetacompactSpace
-- balogh-dowker: scattered = true
public theorem certbe9fe90cd6f71ab3 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: t2 = true
public theorem cert535f52eba6bc8415 : T2Space TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: zero-dimensional = true
public theorem certe4b5413678d98519 : ZeroDimensionalSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- Condition nonempty of balogh-dowker
public theorem cert90946359e219da9e : Nonempty TopologyByExample.Balogh.Space :=
    inferInstance
-- Condition nontrivial of balogh-dowker
public theorem cert7d8deb1f38eef90f : Nontrivial TopologyByExample.Balogh.Space :=
    inferInstance
-- beta-nat-identified-pair
noncomputable example : TopologicalSpace TopologyByExample.BetaNatIdentifiedPair.Space := inferInstance
-- beta-nat-identified-pair: compact = true
public theorem cert73db9f294be2f538 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.compactSpace
-- beta-nat-identified-pair: contains-beta-nat = true
public theorem certb0beba36b8d41300 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
-- beta-nat-identified-pair: f-space = false
public theorem certfcfc6b35016b1bea : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
    TopologyByExample.BetaNatIdentifiedPair.not_fSpace
-- beta-nat-identified-pair: has-nontrivial-convergent-sequence = false
public theorem cert50e63a41287dc3d5 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) :=
    TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
-- beta-nat-identified-pair: separable = true
public theorem cert56ef11f246c22f5d : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.separableSpace
-- beta-nat-identified-pair: t2 = true
public theorem certb438902ebc0412cc : T2Space TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.t2Space
-- beta-nat-identified-pair: zero-dimensional = true
public theorem certa72ee68b2202251f : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
-- Condition nonempty of beta-nat-identified-pair
public theorem certad816860b33c001c : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.nonempty_space
-- Condition nontrivial of beta-nat-identified-pair
public theorem certf98c00fe785e6a3f : Nontrivial TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.nontrivial
-- ch-sequential-scattered-s
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) := inferInstance
-- ch-sequential-scattered-s: cardinality-at-most-c = true
public theorem cert0d0f7a301d6f6088 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ChSequentialScatteredS.cardinalityAtMostContinuum required_pos_ch
-- ch-sequential-scattered-s: cardinality-c = true
public theorem certb799aebf93f907d7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.chSequentialScatteredS_cardinalityContinuum required_pos_ch
-- ch-sequential-scattered-s: compact = true
public theorem cert58cf50cb133b0fe4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.compactSpace required_pos_ch
-- ch-sequential-scattered-s: completely-normal = false
public theorem cert9c033761c7c8a454 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_completelyNormalSpace required_pos_ch
-- ch-sequential-scattered-s: frechet-urysohn = false
public theorem cert65602b5e3b683c0c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FrechetUrysohnSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_frechetUrysohnSpace required_pos_ch
-- ch-sequential-scattered-s: hereditarily-separable = true
public theorem certa0da3335378d3722 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.hereditarilySeparableSpace required_pos_ch
-- ch-sequential-scattered-s: radial = false
public theorem certab414ea558678945 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_radialSpace required_pos_ch
-- ch-sequential-scattered-s: scattered = true
public theorem cert0b7aaef3d54e39f3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.scatteredSpace required_pos_ch
-- ch-sequential-scattered-s: separable = true
public theorem cert764234e2cac6a9d2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.separableSpace required_pos_ch
-- ch-sequential-scattered-s: sequential = true
public theorem certcec77a989e2af2a4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.sequentialSpace required_pos_ch
-- ch-sequential-scattered-s: t2 = true
public theorem cert4e0fb3a4a9cef4a3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.t2Space required_pos_ch
-- ch-sequential-scattered-s: weight-at-most-c = true
public theorem certec26e5c76e0b0285 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.weightAtMostContinuum required_pos_ch
-- ch-sequential-scattered-s: zero-dimensional = true
public theorem cert163d7044fadd1949 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.zeroDimensionalSpace required_pos_ch
-- Condition nonempty of ch-sequential-scattered-s
public theorem cert91f644c9a8fdca92 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.nonempty required_pos_ch
-- Condition nontrivial of ch-sequential-scattered-s
public theorem certdf6434bdb4c18416 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.nontrivial required_pos_ch
-- circle-doubled-sequence
noncomputable example : TopologicalSpace TopologyByExample.CircleDoubledSequence := inferInstance
-- circle-doubled-sequence: arc-connected = true
public theorem certb5dc5d13a9557f50 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.arcConnectedSpace
-- circle-doubled-sequence: coherent = false
public theorem certfbe6bf2cecf4b632 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.not_coherentSpace
-- circle-doubled-sequence: compact = true
public theorem certd474a57827d456e9 : CompactSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.compactSpace
-- circle-doubled-sequence: has-countable-dispersion-set = true
public theorem cert5ed45b2af09fde7c : TopologyByExample.HasCountableDispersionSet TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.hasCountableDispersionSet
-- circle-doubled-sequence: locally-arc-connected = false
public theorem cert2ae8e50869b9cf11 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
-- circle-doubled-sequence: locally-compact = true
public theorem cert85e1221e8b92b045 : LocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.locallyCompactSpace
-- circle-doubled-sequence: locally-path-connected = true
public theorem certb1bf5ec1051ded1b : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
-- circle-doubled-sequence: second-category = true
public theorem certecdfd620f87bd279 : ¬ IsMeagre (Set.univ : Set TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.secondCategory
-- circle-doubled-sequence: second-countable = true
public theorem cert11741763c1168bb9 : SecondCountableTopology TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.secondCountableTopology
-- circle-doubled-sequence: semiregular = false
public theorem cert43c6b593c7ff484c : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.not_semiregularSpace
-- circle-doubled-sequence: strongly-connected = false
public theorem cert7bfb1bbce8f231ed : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.CircleDoubledSequence.not_stronglyConnectedSpace
-- circle-doubled-sequence: t1 = true
public theorem cert8ecf8af42138839e : T1Space TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.t1Space
-- circle-doubled-sequence: unique-sequential-limits = false
public theorem certa72d67935155751b : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.EmbeddedDoubleLimits.circleBase
-- Condition nonempty of circle-doubled-sequence
public theorem certdaeecb5c612bde63 : Nonempty TopologyByExample.CircleDoubledSequence :=
    inferInstance
-- Condition nontrivial of circle-doubled-sequence
public theorem certd0ecd31ff5767a05 : Nontrivial TopologyByExample.CircleDoubledSequence :=
    inferInstance
-- closed-infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.ClosedInfiniteBroom := inferInstance
-- closed-infinite-broom: arc-connected = true
public theorem certbd5673322a46563b : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
-- closed-infinite-broom: compact = true
public theorem cert239d31680f4a1082 : CompactSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.instCompactSpace
-- closed-infinite-broom: contractible = true
public theorem certc83013b1f43f84d5 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
-- closed-infinite-broom: embeddable-in-euclidean-space = true
public theorem cert3a0e7f7a5871a07a : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.EuclideanEmbeddable.planar
-- closed-infinite-broom: embeddable-in-real-line = false
public theorem cert6796626028ff99b4 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_embeddableInRealLine
-- closed-infinite-broom: finitely-many-orbits = true
public theorem cert8ed31605172e2eba : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
-- closed-infinite-broom: fixed-point-property = true
public theorem cert06a6b60bbdff9782 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
-- closed-infinite-broom: has-countable-dispersion-set = true
public theorem certdfbc44e986c3587f : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_hasCountableDispersionSet
-- closed-infinite-broom: has-cut-point = true
public theorem certf2b31f0f4704a6f8 : TopologyByExample.HasCutPoint TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.CutMore.closedBroom
-- closed-infinite-broom: homogeneous = false
public theorem cert7dbfdede926df6d4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
-- closed-infinite-broom: locally-connected = false
public theorem cert99d295bffd94be4d : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
-- closed-infinite-broom: metrizable = true
public theorem cert027171ae2d6010bc : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.metrizableSpace
-- closed-infinite-broom: rigid = false
public theorem certb0f2ff63ee582e38 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
-- Result closed-infinite-broom/one-segment: A connected set off the vertical axis lies on one segment
noncomputable example := @TopologyByExample.Broom.slope_eq_of_isPreconnected
assert_standard_axioms TopologyByExample.Broom.slope_eq_of_isPreconnected
-- Condition nonempty of closed-infinite-broom
public theorem cert4c3801c895ada9d3 : Nonempty TopologyByExample.ClosedInfiniteBroom :=
    inferInstance
-- closed-long-ray-c-plus
noncomputable example : TopologicalSpace TopologyByExample.ClosedLongRayCPlus.Space := inferInstance
-- closed-long-ray-c-plus: cardinality-at-most-2-to-c = true
public theorem cert949e0e57ae8fc8cd : Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_card_le
-- closed-long-ray-c-plus: compact = true
public theorem cert49756df1bc955950 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.compactSpace
-- closed-long-ray-c-plus: connected = true
public theorem cert603fc7562b89dd98 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
-- closed-long-ray-c-plus: countable-tightness = false
public theorem cert08f1cc389194d75c : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
-- closed-long-ray-c-plus: finitely-many-orbits = false
public theorem certcf53d9559b1d25e6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
-- closed-long-ray-c-plus: has-countable-dispersion-set = false
public theorem certdd5f256832bb0ce3 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_hasCountableDispersionSet
-- closed-long-ray-c-plus: has-nontrivial-convergent-sequence = true
public theorem cert790eca68d3949a06 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
-- closed-long-ray-c-plus: linearly-orderable = true
public theorem certe015796e1d83da7a : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder :=
    TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
-- closed-long-ray-c-plus: path-connected = false
public theorem certbd0a3a6f458b51fa : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_pathPreconnectedSpace
-- closed-long-ray-c-plus: t2 = true
public theorem certbbfa3eca859d13b7 : T2Space TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.t2Space
-- closed-long-ray-c-plus: totally-path-disconnected = false
public theorem certa47b01cdc00c72b7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_totallyPathDisconnectedSpace
-- closed-long-ray-c-plus: weight-at-most-c = false
public theorem certfbbfd9f1c92ae157 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
-- closed-long-ray-c-plus: density-at-most-c = false
public theorem cert91be9383d1255373 : ¬(TopologyByExample.Cardinals.density TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
    not_le_of_gt ((Order.lt_succ _).trans_le (TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus.trans (TopologyByExample.Cardinals.cellularity_le_density _)))
-- closed-long-ray-c-plus: countable-chain-condition = false
public theorem cert22000b48f41ad5bc : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus))
-- closed-long-ray-c-plus: countable-pi-character = false
public theorem cert3029eeb129ef42b1 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ClosedLongRayCPlus.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.piCharacter_closedLongRayCPlus))
-- closed-long-ray-c-plus: gdelta-points = false
public theorem cert52edb92b720926da : ¬(∀ x : TopologyByExample.ClosedLongRayCPlus.Space, IsGδ ({x} : Set TopologyByExample.ClosedLongRayCPlus.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.pseudocharacter_closedLongRayCPlus)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of closed-long-ray-c-plus
public theorem cert4af6989125f97a37 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.nonempty
-- Condition nontrivial of closed-long-ray-c-plus
public theorem certead73e885682bb1b : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.nontrivial
-- cofinite-real-chain
noncomputable example : TopologicalSpace TopologyByExample.CofiniteRealChain := inferInstance
-- cofinite-real-chain: arc-connected = true
public theorem cert8f880de6025a0799 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.arcConnectedSpace
-- cofinite-real-chain: cardinality-c = true
public theorem cert190fed74a3c974d6 : Cardinal.mk TopologyByExample.CofiniteRealChain = Cardinal.continuum :=
    TopologyByExample.MainClosures.cofiniteRealChain_cardinal_eq
-- cofinite-real-chain: coherent = true
public theorem cert01795e08b27a9ac0 : TopologyByExample.CoherentSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_coherentSpace
-- cofinite-real-chain: compact = false
public theorem cert3fd267edc9a299a9 : ¬(CompactSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.CofiniteRealChain.not_compactSpace
-- cofinite-real-chain: first-countable = false
public theorem cert643531f3f41326ec : ¬(FirstCountableTopology TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_firstCountableTopology
-- cofinite-real-chain: frechet-urysohn = true
public theorem certfd2528089958c6d8 : FrechetUrysohnSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_frechetUrysohnSpace
-- cofinite-real-chain: has-countable-dispersion-set = false
public theorem certa7ed7caa3453df42 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_hasCountableDispersionSet
-- cofinite-real-chain: locally-arc-connected = true
public theorem cert33b875964bb81b4b : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
-- cofinite-real-chain: locally-compact = true
public theorem certc03f8f9d2d0a0bc4 : LocallyCompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyCompactSpace
-- cofinite-real-chain: locally-relatively-compact = true
public theorem certd6d1a55cc3c11b94 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
-- cofinite-real-chain: paracompact = true
public theorem certbbd228021f4c0a67 : ParacompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.paracompactSpace
-- cofinite-real-chain: second-category = true
public theorem certb844a367f2d14a4d : ¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_isMeagre_univ
-- cofinite-real-chain: semiregular = false
public theorem cert5675d6328f1b3c03 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteChain_not_semiregularSpace
-- cofinite-real-chain: separable = true
public theorem certdaa1dc9e16941f52 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_separableSpace
-- cofinite-real-chain: strongly-connected = true
public theorem cert3b67fa31dc3bb0da : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
-- cofinite-real-chain: t1 = true
public theorem cert11803d9bd548cced : T1Space TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.t1Space
-- cofinite-real-chain: unique-sequential-limits = false
public theorem cert5602238d623451cb : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MultipleLimits.chain ℝ
-- Condition nonempty of cofinite-real-chain
public theorem certbc23043d79696e29 : Nonempty TopologyByExample.CofiniteRealChain :=
    inferInstance
-- Condition nontrivial of cofinite-real-chain
public theorem cert2c93565084fd0e96 : Nontrivial TopologyByExample.CofiniteRealChain :=
    inferInstance
-- coherent-fan
noncomputable example : TopologicalSpace TopologyByExample.CoherentFan := inferInstance
-- coherent-fan: biconnected = false
public theorem cert4834db65283869fa : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.MediumCluster3MainClosures.coherentFan_not_biconnectedSpace
-- coherent-fan: coherent = true
public theorem cert2be3400a07e407ef : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instCoherentSpace
-- coherent-fan: compact = true
public theorem certc7e1bb4fa6e35f0f : CompactSpace TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instCompactSpace
-- coherent-fan: countable = true
public theorem cert7ecfb7ff97703d53 : Countable TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.countable
-- coherent-fan: first-countable = true
public theorem cert39f7062ae313f66b : FirstCountableTopology TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instFirstCountableTopology
-- coherent-fan: hyperconnected = true
public theorem certf299aa4e38a01037 : PreirreducibleSpace TopologyByExample.CoherentFan :=
    TopologyByExample.MediumCluster3MainClosures.coherentFan_preirreducibleSpace
-- coherent-fan: locally-compact = false
public theorem cert5d0d9413efdcbff7 : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.CoherentFan.not_locallyCompactSpace
-- coherent-fan: t1 = true
public theorem certd354dd1f50d57614 : T1Space TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instT1Space
-- coherent-fan: unique-sequential-limits = false
public theorem cert92ef59f0cca59bb6 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
-- Condition nonempty of coherent-fan
public theorem certa7634397c4f9d69f : Nonempty TopologyByExample.CoherentFan :=
    ⟨TopologyByExample.CoherentFan.q⟩
-- complete-q-branching-tree
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree := inferInstance
-- complete-q-branching-tree: completely-metrizable = true
public theorem cert3138d102478314cd : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    inferInstance
-- complete-q-branching-tree: fixed-point-property = true
public theorem certd32bfcb12e536dce : TopologyByExample.FixedPointProperty TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_fpp
-- complete-q-branching-tree: has-countable-dispersion-set = true
public theorem certe9f3694d495a83da : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemSpacesMainClosures.completeQBranchingTree_hasCountableDispersionSet
-- complete-q-branching-tree: locally-path-connected = true
public theorem cert350e428ecf8952a5 : LocallyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemSpacesMainClosures.completeQBranchingTree_locallyPathConnected
-- complete-q-branching-tree: nowhere-locally-compact = true
public theorem cert205d19df32bae433 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_nowhereLocallyCompact
-- complete-q-branching-tree: separable = true
public theorem cert7178a37a2c9e677b : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    inferInstance
-- complete-q-branching-tree: sigma-compact = false
public theorem certf88fb8ecb5cdca23 : ¬(SigmaCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree) :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact
-- Condition nonempty of complete-q-branching-tree
public theorem cert7e27ff1cc7cd494a : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact)
-- cone-lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.ConeLexicographicSquare := inferInstance
-- cone-lexicographic-square: arc-connected = true
public theorem cert56e8ea4d4a4df0c6 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
-- cone-lexicographic-square: cardinality-c = true
public theorem cert81db66047a0a664d : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
-- cone-lexicographic-square: compact = true
public theorem cert05c1415f28938e78 : CompactSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instCompactSpace
-- cone-lexicographic-square: completely-normal = false
public theorem cert62f64d6028cb4652 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
-- cone-lexicographic-square: corson-compact = false
public theorem cert1e978e8294cbba0c : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
-- cone-lexicographic-square: countable-chain-condition = false
public theorem cert3afca2a34b093750 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
-- cone-lexicographic-square: first-countable = true
public theorem cert0966d64f9366bae6 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
-- cone-lexicographic-square: has-countable-dispersion-set = false
public theorem cert8bd5f6d14a553ddd : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.coneLexicographicSquare_not_hasCountableDispersionSet
-- cone-lexicographic-square: locally-connected = true
public theorem cert413638c9c877a4dc : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
-- cone-lexicographic-square: locally-path-connected = false
public theorem cert2e1793a82b317769 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
-- cone-lexicographic-square: separable = false
public theorem cert56353be7c18b4ff7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_separableSpace
-- cone-lexicographic-square: t2 = true
public theorem cert3e6d71bef030b9c6 : T2Space TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instT2Space
-- Result cone-lexicographic-square/apex-path-connected-neighbourhoods: The apex has a neighbourhood base of path connected sets
noncomputable example := @TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
-- Result cone-lexicographic-square/paths-avoiding-apex: Paths avoiding the apex keep their first coordinate
noncomputable example := @TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
-- Condition nonempty of cone-lexicographic-square
public theorem cert3135ca4e98910ef3 : Nonempty TopologyByExample.ConeLexicographicSquare :=
    inferInstance
-- converging-sequence-non-hausdorff
noncomputable example : TopologicalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
-- converging-sequence-non-hausdorff: alpha-4 = false
public theorem certfa1e6db686d8be76 : ¬(TopologyByExample.Alpha.Space .four (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.Alpha.convergingSequence
-- converging-sequence-non-hausdorff: compact = true
public theorem certb39946b60ac8cfc6 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- converging-sequence-non-hausdorff: countable = true
public theorem cert6ca00eb5a8dbe3b2 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.countable
-- converging-sequence-non-hausdorff: finitely-many-orbits = true
public theorem cert3c337393e637666e : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.HomeoGroups.sequence_finiteOrbits
-- converging-sequence-non-hausdorff: first-countable = false
public theorem cert1302e9a6009d5f81 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
-- converging-sequence-non-hausdorff: frechet-urysohn = true
public theorem cert18a3f2e958610583 : FrechetUrysohnSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.convergingSequenceNonHausdorff_frechetUrysohnSpace
-- converging-sequence-non-hausdorff: kc-space = true
public theorem certaf5be1484e3c4f09 : TopologyByExample.KCSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.kc
-- converging-sequence-non-hausdorff: locally-hausdorff = false
public theorem cert4fecdd0edc340017 : ¬(TopologyByExample.LocallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.LocallyHausdorffSpace.sequence
-- converging-sequence-non-hausdorff: scattered = true
public theorem cert0d54f3b6c515144a : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
-- converging-sequence-non-hausdorff: semiregular = true
public theorem certa2d9e105e2724c36 : TopologyByExample.SemiregularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace
-- converging-sequence-non-hausdorff: t1 = true
public theorem cert6f3d53aa8783062c : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
-- Result converging-sequence-non-hausdorff/neighbourhoods-of-infinity: The copies of $Y$ converge to $\infty$
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
-- Result converging-sequence-non-hausdorff/not-homeomorphic-to-opc-sequential-fan: Not homeomorphic to the one-point compactification of the sequential fan
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
-- Condition nonempty of converging-sequence-non-hausdorff
public theorem cert6c49f1dafef5860d : Nonempty (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- corkscrew-dispersion-tree
noncomputable example : TopologicalSpace TopologyByExample.CorkscrewDispersionTreeUnit := inferInstance
-- corkscrew-dispersion-tree: cardinality-at-most-2-to-c = true
public theorem cert8142faf55e0a50ad : Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.cardinal_le_two_pow_continuum
-- Case 1 of corkscrew-dispersion-tree/cardinality-c: ch → cardinality-c = true
public theorem cert3e5b17a4907ff2e6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 2 of corkscrew-dispersion-tree/cardinality-c: ~ch → cardinality-c = false
public theorem certab21e8848a5343a2 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 1 of corkscrew-dispersion-tree/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certe1c6aeaa210aebb9 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 2 of corkscrew-dispersion-tree/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certa7880c5e877b42bf : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- corkscrew-dispersion-tree: countable-chain-condition = false
public theorem cert1a1cd69db868967a : ¬(∀ S : Set (Set TopologyByExample.CorkscrewDispersionTreeUnit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_ccc
-- corkscrew-dispersion-tree: countable-tightness = false
public theorem certed600ec0d750fd90 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_countablyTightSpace
-- corkscrew-dispersion-tree: countably-metacompact = true
public theorem cert459ec8376a19ce0e : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.countablyMetacompactSpace
-- corkscrew-dispersion-tree: countably-paracompact = false
public theorem cert3fb259c3f98b8feb : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_countablyParacompactSpace
-- corkscrew-dispersion-tree: has-dispersion-point = true
public theorem certe48fef0df9fc701e : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.hasDispersionPoint
-- corkscrew-dispersion-tree: metacompact = false
public theorem cert53b1d70b52156c6a : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_metacompactSpace
-- corkscrew-dispersion-tree: regular = true
public theorem certa5254b43e712b735 : RegularSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.regularSpace
-- corkscrew-dispersion-tree: second-category = false
public theorem cert2c42c80d88a155ed : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CorkscrewDispersionTreeUnit)) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_secondCategory
-- corkscrew-dispersion-tree: sequentially-discrete = false
public theorem cert25d6dcb34e64cb3a : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree: strongly-connected = true
public theorem certa388f389a3fcbf43 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.stronglyConnectedSpace
-- corkscrew-dispersion-tree: subsingleton = false
public theorem certdd534f50779df217 : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.CorkscrewDispersionTreeUnit.not_subsingleton
-- corkscrew-dispersion-tree: t1 = true
public theorem cert5386d9af5501a509 : T1Space TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.t1Space
-- Condition nonempty of corkscrew-dispersion-tree
public theorem cert54d948f906873349 : Nonempty TopologyByExample.CorkscrewDispersionTreeUnit :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree
public theorem certc3c9a099e1263d0a : Nontrivial TopologyByExample.CorkscrewDispersionTreeUnit :=
    inferInstance
-- countable-power-novak-cofinite-extension
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) := inferInstance
-- countable-power-novak-cofinite-extension: countably-metacompact = false
public theorem certd655be4b071d404b : ¬(TopologyByExample.CountablyMetacompactSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    TopologyByExample.CorePowerTransfers.not_countablyMetacompactSpace_pi_nat_novakCofiniteExtension
-- countable-power-novak-cofinite-extension: cardinality-2-to-c = true
public theorem cert77c55c93cb9c5660 : Cardinal.mk (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofinitePower_size
-- countable-power-novak-cofinite-extension: weight-at-most-c = true
public theorem certf33c9a66236202e8 : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofinitePower_weight)
-- countable-power-novak-cofinite-extension: countable-spread = false
public theorem cert7ddb19eaf2cb3786 : ¬(TopologyByExample.CountableSpread (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_spread))
-- countable-power-novak-cofinite-extension: countable-tightness = false
public theorem cert9bff9ae2a2c74abf : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_tightness))
-- countable-power-novak-cofinite-extension: gdelta-points = false
public theorem certbb55ba5363a251f2 : ¬(∀ x : (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space), IsGδ ({x} : Set (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-novak-cofinite-extension: lindelof = false
public theorem cert3b973208605943f0 : ¬(LindelofSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_lindelofDegree))
-- countable-power-novak-cofinite-extension: countable-pi-character = false
public theorem cert087a9276882551db : ¬(TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_piCharacter))
-- Condition nonempty of countable-power-novak-cofinite-extension
public theorem cert782eed3b9bca249c : Nonempty (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    inferInstance
-- countable-power-pseudo-arc
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
-- countable-power-pseudo-arc: weakly-infinite-dimensional = false
public theorem cert202de72726aa6fb9 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
-- Condition nonempty of countable-power-pseudo-arc
public theorem cert04f3d1075642a756 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
    inferInstance
-- double-pointed-reals
noncomputable example : TopologicalSpace (ℝ × WithTopology Bool ⊤) := inferInstance
-- double-pointed-reals: arc-connected = true
public theorem cert597573094c1e62ee : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.arcConnectedSpace_real_prod_indiscrete
-- double-pointed-reals: locally-arc-connected = true
public theorem cert4ac5fc8778001863 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
-- doubled-baire-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.DoubledBaireMillerSet := inferInstance
-- doubled-baire-miller-set: baire = true
public theorem cert3d565c96fa3f247c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.baireSpace required_pos_ch
-- doubled-baire-miller-set: biconnected = true
public theorem certec5cba1159371481 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.biconnectedSpace required_pos_ch
-- doubled-baire-miller-set: countable-dense-homogeneous = false
public theorem cert3672a1235b589a5a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_countableDenseHomogeneousSpace required_pos_ch
-- doubled-baire-miller-set: has-countable-dispersion-set = true
public theorem certd565988fd1dec8ab (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.hasCountableDispersionSet required_pos_ch
-- doubled-baire-miller-set: has-dispersion-point = false
public theorem cert4bf33768cb117d32 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_hasDispersionPoint required_pos_ch
-- doubled-baire-miller-set: homogeneous = false
public theorem cert93563bbdc9e07350 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_homogeneousSpace required_pos_ch
-- doubled-baire-miller-set: locally-connected = false
public theorem cert89a115c7234bd54b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_locallyConnectedSpace required_pos_ch
-- doubled-baire-miller-set: paracompact = true
public theorem cert73c193e11c504ef4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.paracompactSpace required_pos_ch
-- doubled-baire-miller-set: second-countable = true
public theorem certf66d31a0eabc9974 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.secondCountableTopology required_pos_ch
-- doubled-baire-miller-set: sigma-compact = false
public theorem certe0da9b56fb3a96f6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_sigmaCompactSpace required_pos_ch
-- doubled-baire-miller-set: t1 = true
public theorem cert352a03584e4ace94 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.t1Space required_pos_ch
-- doubled-baire-miller-set: t2 = false
public theorem cert1243850e7b77ca15 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_t2Space required_pos_ch
-- Condition nonempty of doubled-baire-miller-set
public theorem cert7513cb0765674a1c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.nonempty required_pos_ch
-- Condition nontrivial of doubled-baire-miller-set
public theorem cert0280c83863b0fe32 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.nontrivial required_pos_ch
-- fedorchuk-parovicenko-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) := inferInstance
-- fedorchuk-parovicenko-zd: cardinality-at-most-c = false
public theorem cert4875251d86412140 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukParovicenkoZd.not_cardinalityAtMostContinuum
-- fedorchuk-parovicenko-zd: compact = true
public theorem certf3ad467f49c3feee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.compactSpace
-- fedorchuk-parovicenko-zd: completely-normal = false
public theorem cert40095649a7a1de7b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_completelyNormalSpace
-- fedorchuk-parovicenko-zd: contains-beta-nat = false
public theorem cert7a12392a9e39317b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_containsBetaNat
-- fedorchuk-parovicenko-zd: countable-tightness = true
public theorem certfa73dcbe157ed48b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.countablyTightSpace
-- fedorchuk-parovicenko-zd: has-nontrivial-convergent-sequence = false
public theorem cert691409baf16e0838 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_hasNontrivialConvergentSequence
-- fedorchuk-parovicenko-zd: hereditarily-separable = false
public theorem certa57a577449b4e055 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_hereditarilySeparableSpace
-- fedorchuk-parovicenko-zd: separable = true
public theorem cert6171cf85c346c3b7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.separableSpace
-- fedorchuk-parovicenko-zd: t2 = true
public theorem certdfb368c1aaed6b77 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.t2Space
-- fedorchuk-parovicenko-zd: weight-at-most-c = true
public theorem cert10cb53d835dd7262 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.weightAtMostContinuum
-- fedorchuk-parovicenko-zd: zero-dimensional = true
public theorem cert53e6b16ec7f36de8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-parovicenko-zd
public theorem cert8579463ef99dd28f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.nonempty
-- Condition nontrivial of fedorchuk-parovicenko-zd
public theorem certacfb73508a6bfe15 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.nontrivial
-- fence-fan
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FenceFan.Space := inferInstance
-- fence-fan: compact = false
public theorem certc6b8b8a34b6336b8 : ¬(CompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_compactSpace
-- fence-fan: countable-chain-condition = false
public theorem cert9e287ba8cdce2225 : ¬(∀ S : Set (Set TopologyByExample.Spaces.FenceFan.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.FenceFan.not_countableChainCondition
-- fence-fan: countably-compact = false
public theorem certb62e2f607bf4aea4 : ¬(CountablyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_countablyCompactSpace
-- fence-fan: hereditarily-paracompact = true
public theorem cert7646b9f3fa2c23c4 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: limit-point-compact = false
public theorem cert89719289bd7ebae8 : ¬(∀ s : Set TopologyByExample.Spaces.FenceFan.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Spaces.FenceFan.not_limitPointCompact
-- fence-fan: lindelof = false
public theorem certbe8c6ddc385e42e8 : ¬(LindelofSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_lindelofSpace
-- fence-fan: locally-relatively-compact = false
public theorem certc31e6c0201f30de6 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_locallyRelativelyCompactSpace
-- fence-fan: paracompact = true
public theorem cert065ac9c1bf0b60a0 : ParacompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    TopologyByExample.Spaces.FenceFan.paracompactSpace
-- fence-fan: pseudocompact = true
public theorem cert985a8ab19600557a : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    TopologyByExample.Spaces.FenceFan.pseudocompactSpace
-- fence-fan: second-countable = false
public theorem cert34ea8e603f0c8328 : ¬(SecondCountableTopology TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_secondCountableTopology
-- fence-fan: sequentially-compact = false
public theorem cert6e3b34bdb3aa19e1 : ¬(SeqCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_seqCompactSpace
-- fence-fan: sigma-compact = false
public theorem cert4b3b899b622a322e : ¬(SigmaCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_sigmaCompactSpace
-- fence-fan: sigma-locally-finite-base = true
public theorem cert7915fb4a58f65447 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: strongly-connected = true
public theorem cert5b1849c02cbace14 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: weakly-locally-compact = false
public theorem certdf4d241ea9490053 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_weaklyLocallyCompactSpace
-- fence-fan: weight-at-most-c = false
public theorem certa8b5ad07ca7c0719 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_weightAtMostContinuum
-- filippov-disk
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.FilippovDisk required_pos_ch) := inferInstance
-- filippov-disk: compact = true
public theorem cert52cf202cbb65aee4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.compactSpace required_pos_ch
-- filippov-disk: connected = true
public theorem certfce23c36ea20901d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.preconnectedSpace required_pos_ch
-- filippov-disk: has-countable-dispersion-set = false
public theorem cert8ee1c28a445557bf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FilippovDisk required_pos_ch)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.filippovDisk_not_hasCountableDispersionSet required_pos_ch
-- filippov-disk: hereditarily-separable = true
public theorem cert069bd1eb589d6aa4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.CompactHausdorff.filippovDisk_hereditarilySeparable required_pos_ch
-- filippov-disk: linearly-orderable = false
public theorem cert2cdc517f3ef5260a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∃ o : LinearOrder (TopologyByExample.FilippovDisk required_pos_ch), @OrderTopology (TopologyByExample.FilippovDisk required_pos_ch) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.filippovDisk_not_linearlyOrderable required_pos_ch
-- filippov-disk: locally-path-connected = true
public theorem cert0b60d567eed13a44 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : LocallyPathConnectedSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.locallyPathConnectedSpace required_pos_ch
-- filippov-disk: metrizable = false
public theorem cert0d2a40213e0f9edb (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk required_pos_ch)) :=
    TopologyByExample.FilippovDisk.not_metrizableSpace required_pos_ch
-- filippov-disk: perfectly-normal = true
public theorem certf255f7563aeefb9b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.perfectlyNormalSpace required_pos_ch
-- filippov-disk: t2 = true
public theorem cert0e8c679adb675a8d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.t2Space required_pos_ch
-- Condition nonempty of filippov-disk
public theorem cert39d08b742acd06a7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.nonempty required_pos_ch
-- Condition nontrivial of filippov-disk
public theorem cert507936e8438c6c80 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.nontrivial required_pos_ch
-- finite-presentation-22851dff
noncomputable example : TopologicalSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space := inferInstance
-- finite-presentation-22851dff: acyclic = true
public theorem cert9fb08b536c06519e : TopologyByExample.AcyclicSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_acyclic
-- finite-presentation-22851dff: finite = true
public theorem certfe20f2b9a4075c71 : Finite TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    inferInstance
-- finite-presentation-22851dff: path-connected = true
public theorem certa05c71d41f911608 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_pathPreconnectedSpace
-- finite-presentation-22851dff: t0 = true
public theorem certe5f03e4f78a96003 : T0Space TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    inferInstance
-- finite-presentation-22851dff: at-least-four-points = true
public theorem certa950cb17063ef750 : 4 ≤ Cardinal.mk TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    by rw [TopologyByExample.Cardinals.Sizes.finitePresentation]; norm_num
-- finite-support-extension-single-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.SingleFilter := inferInstance
-- finite-support-extension-single-ultrafilter: anticompact = true
public theorem cert44edd201fa24b262 : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.anticompactSpace
-- finite-support-extension-single-ultrafilter: countable = true
public theorem cert00525d13921424e1 : Countable TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- finite-support-extension-single-ultrafilter: locally-connected = false
public theorem certbcda6f2797b04f3b : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportExtension.SingleFilter) :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.not_locallyConnectedSpace
-- finite-support-extension-single-ultrafilter: scattered = true
public theorem cert31871b29396b7f8b : TopologyByExample.ScatteredSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.scatteredSpace
-- finite-support-extension-single-ultrafilter: ultraconnected = true
public theorem cert3702fadcd0864968 : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- Condition nonempty of finite-support-extension-single-ultrafilter
public theorem cert0d8f204c9c15525d : Nonempty TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- Condition nontrivial of finite-support-extension-single-ultrafilter
public theorem cert67ad1313829e1710 : Nontrivial TopologyByExample.FiniteSupportExtension.SingleFilter :=
    ⟨⟨TopologyByExample.FiniteSupportExtension.vertex ∅, TopologyByExample.FiniteSupportExtension.vertex {TopologyByExample.SingleUltrafilter.point (Filter.hyperfilter ℕ)}, by simp⟩⟩
-- fraga-rodrigues-countably-compact-group
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup := inferInstance
-- fraga-rodrigues-countably-compact-group: admits-topological-group-structure = true
public theorem certd69e9355d39fdccf : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_admitsTopologicalGroupStructure
-- fraga-rodrigues-countably-compact-group: cardinality-c = true
public theorem cert1eb2757471934973 : Cardinal.mk TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup = Cardinal.continuum :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_card_eq_continuum
-- fraga-rodrigues-countably-compact-group: countably-compact = true
public theorem cert973f346cbf4207ca : CountablyCompactSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_countablyCompactSpace
-- fraga-rodrigues-countably-compact-group: has-nontrivial-convergent-sequence = false
public theorem certafba9b648b58678f : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_not_hasNontrivialConvergentSequence
-- fraga-rodrigues-countably-compact-group: omega-bounded = false
public theorem cert24dc4d5380665f4d : ¬(∀ s : Set TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_not_omegaBounded
-- fraga-rodrigues-countably-compact-group: t2 = true
public theorem certba5c25859bf37bcc : T2Space TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_t2Space
-- Condition nonempty of fraga-rodrigues-countably-compact-group
public theorem cert7db530d2c34c036e : Nonempty TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    inferInstance
-- Condition nontrivial of fraga-rodrigues-countably-compact-group
public theorem cert0dbfcedeaaa988bf : Nontrivial TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    inferInstance
-- franklin-rajagopalan-plus-compactification
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- franklin-rajagopalan-plus-compactification: cardinality-c = true
public theorem certd29c97dee0b5c94d : Cardinal.mk (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) = Cardinal.continuum :=
    TopologyByExample.TowerCardinalityCases.plusCompactification
-- indiscrete-naturals
noncomputable example : TopologicalSpace (WithTopology (ℕ) ⊤) := inferInstance
-- member indiscrete-naturals of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology (ℕ) ⊤
noncomputable example : TopologicalSpace (WithTopology (ℕ) ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology (ℕ) ⊤) := inferInstance
example : Nontrivial (WithTopology (ℕ) ⊤) :=
    inferInstance
-- indiscrete-naturals: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-naturals: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-naturals: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-naturals: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-naturals: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-naturals: biconnected = false
public theorem cert771020802cf2826f : ¬(TopologyByExample.BiconnectedSpace (WithTopology (ℕ) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_naturals_not_biconnected
-- indiscrete-naturals: countable = true
public theorem certfb19a522da7b2a95 : Countable (WithTopology (ℕ) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (ℕ)
-- indiscrete-naturals: finite = false
public theorem certbf25aa530d56edc2 : ¬(Finite (WithTopology (ℕ) ⊤)) :=
    TopologyByExample.BasicSeparation.indiscreteNat_not_finite
-- indiscrete-pair
noncomputable example : TopologicalSpace (WithTopology Bool ⊤) := inferInstance
-- member indiscrete-pair of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology Bool ⊤
noncomputable example : TopologicalSpace (WithTopology Bool ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology Bool ⊤) := inferInstance
example : Nontrivial (WithTopology Bool ⊤) :=
    inferInstance
-- indiscrete-pair: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-pair: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-pair: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-pair: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-pair: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-pair: at-least-three-points = false
public theorem cert604ef76992ef23f0 : ¬(3 ≤ Cardinal.mk (WithTopology Bool ⊤)) :=
    TopologyByExample.SmallCardinalities.not_three TopologyByExample.SmallCardinalities.pair
-- indiscrete-pair: countable = true
public theorem cert6802fc5d983dcad6 : Countable (WithTopology Bool ⊤) :=
    inferInstance
-- indiscrete-pair: has-dispersion-point = true
public theorem cert47fb5332ccf5d6c1 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
-- indiscrete-pair: uniquely-homogeneous = true
public theorem cert8dbec3c189455774 : TopologyByExample.UniquelyHomogeneousSpace (WithTopology Bool ⊤) :=
    TopologyByExample.ForbiddenTriples.indiscrete_pair_uniquelyHomogeneous
-- indiscrete-reals
noncomputable example : TopologicalSpace (WithTopology (ℝ) ⊤) := inferInstance
-- member indiscrete-reals of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology (ℝ) ⊤
noncomputable example : TopologicalSpace (WithTopology (ℝ) ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology (ℝ) ⊤) := inferInstance
example : Nontrivial (WithTopology (ℝ) ⊤) :=
    inferInstance
-- indiscrete-reals: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-reals: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-reals: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-reals: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-reals: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-reals: arc-connected = true
public theorem certfecf33bcf12f677e : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_arc
-- indiscrete-reals: cardinality-c = true
public theorem cert2ed7283899aafcea : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum :=
    TopologyByExample.IndiscreteCardinality.real_continuum
-- indiscrete-reals: countable = false
public theorem certb1c18988a810a86a : ¬(Countable (WithTopology (ℝ) ⊤)) :=
    TopologyByExample.IndiscreteCardinality.real_not_countable
-- indiscrete-reals: has-countable-dispersion-set = false
public theorem cert7ef2c3db48766f53 : ¬(TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)) :=
    TopologyByExample.FamilyMainClosures.indiscreteReals_not_hasCountableDispersionSet
-- indiscrete-reals: locally-arc-connected = true
public theorem cert33f10ce9c9533d83 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local
-- indiscrete-supercontinuum
noncomputable example : TopologicalSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := inferInstance
-- member indiscrete-supercontinuum of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
noncomputable example : TopologicalSpace (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) := inferInstance
example : Nontrivial (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) :=
    TopologyByExample.SizeTwoGapResolutions.indiscreteSuperContinuum_nontrivial
-- indiscrete-supercontinuum: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-supercontinuum: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-supercontinuum: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-supercontinuum: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-supercontinuum: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-supercontinuum: cardinality-at-most-2-to-c = false
public theorem cert0431289a6a764302 : ¬(Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.SizeTwoGapResolutions.indiscreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
-- indiscrete-three
noncomputable example : TopologicalSpace (WithTopology (Fin 3) ⊤) := inferInstance
-- member indiscrete-three of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology (Fin 3) ⊤
noncomputable example : TopologicalSpace (WithTopology (Fin 3) ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology (Fin 3) ⊤) := inferInstance
example : Nontrivial (WithTopology (Fin 3) ⊤) :=
    (WithTopology.equiv (Fin 3) ⊤).nontrivial
-- indiscrete-three: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-three: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-three: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-three: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-three: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-three: at-least-four-points = false
public theorem certf37eedbffe5addb9 : ¬(4 ≤ Cardinal.mk (WithTopology (Fin 3) ⊤)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.triple)
-- indiscrete-three: at-least-three-points = true
public theorem cert50277cddfb814212 : 3 ≤ Cardinal.mk (WithTopology (Fin 3) ⊤) :=
    (TopologyByExample.SmallCardinalities.triple).ge
-- indiscrete-three: biconnected = true
public theorem cert8da69ab317e966ca : TopologyByExample.BiconnectedSpace (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_three_biconnected
-- indiscrete-three: countable = true
public theorem certfc672cbdef2f96f8 : Countable (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (Fin 3)
-- indiscrete-three: has-dispersion-point = false
public theorem certc03e4f8e4a0d7e78 : ¬(TopologyByExample.HasDispersionPoint (WithTopology (Fin 3) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_three_not_dispersion
-- interlaced-intervals
noncomputable example : TopologicalSpace TopologyByExample.PolishInterlace.Space := inferInstance
-- interlaced-intervals: completely-metrizable = true
public theorem cert3d17551a433808b7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.completelyMetrizable
-- interlaced-intervals: embeddable-in-real-line = true
public theorem cert2a35998789d9d213 : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.embeddableInRealLine
-- interlaced-intervals: has-isolated-point = false
public theorem certd027b4359702a13f : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_hasIsolatedPoint
-- interlaced-intervals: nowhere-locally-compact = false
public theorem cert635cbd9718be939e : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
-- interlaced-intervals: sigma-compact = true
public theorem cert67cdab72d77f8262 : SigmaCompactSpace TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.sigmaCompact
-- interlaced-intervals: totally-disconnected = false
public theorem cert1317fd3d4df19648 : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_totallyDisconnected
-- interlaced-intervals: weakly-locally-compact = false
public theorem cert2dc49001f5b1343d : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_weaklyLocallyCompact
-- Condition nonempty of interlaced-intervals
public theorem certf65b3266a1202da6 : Nonempty TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.nonempty
-- irrational-slope
noncomputable example : TopologicalSpace TopologyByExample.IrrationalSlope := inferInstance
-- irrational-slope: biconnected = false
public theorem cert2dbe7b07a2c27b2d : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_biconnected
-- irrational-slope: connected = true
public theorem certc99d136442c16d5c : PreconnectedSpace TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: countable-endomorphisms = false
public theorem certfc6727d3d0f554d7 : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.many_endomorphisms
-- irrational-slope: countable = true
public theorem cert2c2d771f9439adb5 : Countable TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: first-countable = true
public theorem cert65b77fc3289e88df : FirstCountableTopology TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: has-cut-point = false
public theorem cert860554352574622e : ¬(TopologyByExample.HasCutPoint TopologyByExample.IrrationalSlope) :=
    TopologyByExample.CutMore.irrational
-- irrational-slope: has-isolated-point = false
public theorem certa17214a57dc4d53c : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_hasIsolatedPoint
-- irrational-slope: homeomorphism-fixed-point-property = false
public theorem cert86414167156f346e : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_homeomorphismFixedPointProperty
-- irrational-slope: homogeneous = true
public theorem certcf82efeb86ed10e7 : TopologyByExample.HomogeneousSpace TopologyByExample.IrrationalSlope :=
    TopologyByExample.IrrationalSlope.homogeneous
-- irrational-slope: locally-connected = false
public theorem certfa7d1615dfdbb27d : ¬(LocallyConnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_locallyConnectedSpace
-- irrational-slope: locally-metrizable = true
public theorem certd65e959540da7451 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrrationalSlope :=
    TopologyByExample.LocalMore.irrational
-- irrational-slope: semiregular = false
public theorem cert2b88efeb335581a8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_semiregularSpace
-- irrational-slope: t2 = true
public theorem cert04beebc05eb0078b : T2Space TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: urysohn = false
public theorem certf51631587152fa64 : ¬(T25Space TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_t25Space
-- Result irrational-slope/closure-of-neighbourhoods: The closure of a basic neighbourhood contains strips
noncomputable example := @TopologyByExample.IrrationalSlope.mem_closure_nhd
assert_standard_axioms TopologyByExample.IrrationalSlope.mem_closure_nhd
-- Result irrational-slope/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty
-- Result irrational-slope/projections-in-an-interval: Points with both projections in an open interval form a connected set
noncomputable example := @TopologyByExample.IrrationalSlope.isPreconnected_overInterval
assert_standard_axioms TopologyByExample.IrrationalSlope.isPreconnected_overInterval
-- Condition nonempty of irrational-slope
public theorem certe166ef985c74ba15 : Nonempty TopologyByExample.IrrationalSlope :=
    inferInstance
-- knaster-deleted-corkscrew-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterDeletedCorkscrewBouquet := inferInstance
-- knaster-deleted-corkscrew-bouquet: baire = true
public theorem cert306d90ca693e72d0 : BaireSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-deleted-corkscrew-bouquet: cardinality-c = true
public theorem cert4233232c2ab04f23 : Cardinal.mk TopologyByExample.KnasterDeletedCorkscrewBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.deleted_cork_card
-- knaster-deleted-corkscrew-bouquet: completely-regular = false
public theorem cert5bfb791f94d63f06 : ¬(CompletelyRegularSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.not_completelyRegularSpace
-- knaster-deleted-corkscrew-bouquet: countable-chain-condition = false
public theorem cert9f22dfb7a01d7558 : ¬(∀ S : Set (Set TopologyByExample.KnasterDeletedCorkscrewBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.deleted_cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-deleted-corkscrew-bouquet: countable-dimensional = true
public theorem cert32fda92f2d06e819 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.BouquetClassical.deleted_cork_bouquet_dim
-- knaster-deleted-corkscrew-bouquet: countable-extent = false
public theorem certcc1d50927a4e7d75 : ¬(∀ s : Set TopologyByExample.KnasterDeletedCorkscrewBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.deleted_cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-deleted-corkscrew-bouquet: countable-tightness = false
public theorem cert4ab53faff99e2f9a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.deleted_cork_not_tight
-- knaster-deleted-corkscrew-bouquet: countably-metacompact = true
public theorem cert27920cf7d0dafcb2 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.countablyMetacompactSpace
-- knaster-deleted-corkscrew-bouquet: countably-paracompact = false
public theorem cert624cc4bdacb54f84 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_countablyParacompactSpace
-- knaster-deleted-corkscrew-bouquet: functionally-hausdorff = true
public theorem certf92b1d969a638897 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.functionallyHausdorffSpace
-- knaster-deleted-corkscrew-bouquet: has-dispersion-point = true
public theorem cert8cfd424503890a6c : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.hasDispersionPoint
-- knaster-deleted-corkscrew-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert99d3ee12fc61f40f : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-deleted-corkscrew-bouquet: metacompact = false
public theorem cert5a8c281c53221d49 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_metacompactSpace
-- knaster-deleted-corkscrew-bouquet: pseudocompact = false
public theorem cert5088af9d85d7176d : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_pseudocompactSpace
-- knaster-deleted-corkscrew-bouquet: radial = false
public theorem cert6c07a9a47628e5cc : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.deleted_cork_not_radial
-- knaster-deleted-corkscrew-bouquet: regular = true
public theorem certdbf31729e976bc31 : RegularSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.regularSpace
-- knaster-deleted-corkscrew-bouquet: second-category = true
public theorem cert0f3975bc5d726a49 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.secondCategory
-- knaster-deleted-corkscrew-bouquet: sequentially-discrete = false
public theorem cert8925604e90b704a9 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_sequentiallyDiscreteSpace
-- Condition nonempty of knaster-deleted-corkscrew-bouquet
public theorem cert360475fe47e415bf : Nonempty TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    inferInstance
-- Condition nontrivial of knaster-deleted-corkscrew-bouquet
public theorem cert7a08ebc383f1e00a : Nontrivial TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    inferInstance
-- knaster-rudin-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterRudinBouquet := inferInstance
-- knaster-rudin-bouquet: baire = true
public theorem cert551a46beb65ed25f : BaireSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- Case 1 of knaster-rudin-bouquet/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert7e42fcd3b9b1a843 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ 2 ^ Cardinal.continuum) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of knaster-rudin-bouquet/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem cert7d3e039af896b319 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ 2 ^ Cardinal.continuum)) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of knaster-rudin-bouquet/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert193ca6d39f3ee838 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le
-- Case 2 of knaster-rudin-bouquet/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert6ac733b42161ef9a : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum)) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le
-- knaster-rudin-bouquet: closed-discrete-continuum = true
public theorem cert3ebfd6dc0953eee2 : ∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.RudinDowker.continuum_le_cardinal
-- knaster-rudin-bouquet: completely-normal = false
public theorem cert3399d9e0b5c7142c : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
-- knaster-rudin-bouquet: countable-chain-condition = false
public theorem cert2a3a8aa10146c79f : ¬(∀ S : Set (Set TopologyByExample.KnasterRudinBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.rudin_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-rudin-bouquet: countable-dimensional = true
public theorem cert745b27724ccef0cc : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-rudin-bouquet: countable-tightness = false
public theorem certc674bd3602cc99e4 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.BouquetClassical.rudin_not_tight
-- knaster-rudin-bouquet: countably-metacompact = false
public theorem cert8058361d69dfb395 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
-- knaster-rudin-bouquet: has-dispersion-point = true
public theorem cert2ad070dd5b1a499b : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
-- knaster-rudin-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert711bec2dd7268cf5 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-rudin-bouquet: normal = true
public theorem certf685dcb086599304 : NormalSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.normalSpace
-- knaster-rudin-bouquet: radial = false
public theorem cert6d04fec15444bd2c : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.BouquetClassical.rudin_not_radial
-- knaster-rudin-bouquet: second-category = true
public theorem cert7e4442ec268e10b1 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.MediumCluster10.knasterRudinBouquet_not_isMeagre_univ
-- knaster-rudin-bouquet: sequentially-discrete = false
public theorem certe76e47a1dd9d7f3f : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.MediumCluster10.knasterRudinBouquet_not_sequentiallyDiscreteSpace
-- knaster-rudin-bouquet: t2 = true
public theorem certee5106de33550966 : T2Space TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.t2Space
-- Condition nonempty of knaster-rudin-bouquet
public theorem cert20b3e51dc4c8cee2 : Nonempty TopologyByExample.KnasterRudinBouquet :=
    inferInstance
-- Condition nontrivial of knaster-rudin-bouquet
public theorem certe656b6219002c0e9 : Nontrivial TopologyByExample.KnasterRudinBouquet :=
    inferInstance
-- kunen-ch-corson-compactum
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-compactum: cardinality-c = true
public theorem cert37df8e19b53e4189 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorson.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorson_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-compactum: compact = true
public theorem cert0b11365d9703fde8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.compactSpace
-- kunen-ch-corson-compactum: connected = false
public theorem cert9f47ffe184ace3b5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.KunenChCorson.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorson.not_preconnectedSpace
-- kunen-ch-corson-compactum: corson-compact = true
public theorem cert80ef79189757ed1d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.corsonCompactSpace
-- kunen-ch-corson-compactum: hereditarily-paracompact = true
public theorem cert6fa728677100428f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.hereditarilyParacompactSpace
-- kunen-ch-corson-compactum: perfectly-normal = true
public theorem certc4eca020a48f6e0f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.perfectlyNormalSpace
-- kunen-ch-corson-compactum: separable = false
public theorem cert1e117d26362fc1c4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorson.not_separableSpace
-- kunen-ch-corson-compactum: t2 = true
public theorem certe066983037d1a20a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.t2Space
-- kunen-ch-corson-compactum: zero-dimensional = true
public theorem cert2664cbd09e5a8992 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-compactum
public theorem cert56bb2ecd8934370d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.nonempty
-- Condition nontrivial of kunen-ch-corson-compactum
public theorem cert8bf27ce6c8c034a4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.nontrivial
-- left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LeftRay := inferInstance
-- left-ray-omega-one: arc-connected = false
public theorem certc76a9fab3897c186 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.1
-- left-ray-omega-one: artinian = true
public theorem cert7693cf2aaf8bee4e : TopologyByExample.ArtinianSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.artinian
-- left-ray-omega-one: cardinality-aleph-one = true
public theorem cert15a41cced42d87bb : Cardinal.mk TopologyByExample.LeftRay = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.leftRay
-- left-ray-omega-one: cardinality-at-most-2-to-c = true
public theorem cert0c3d1f3b12f848ee : Cardinal.mk TopologyByExample.LeftRay ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.leftRay
-- left-ray-omega-one: cardinality-at-most-c = true
public theorem cert5eac5b54c06ef885 : Cardinal.mk TopologyByExample.LeftRay ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.leftRay
-- Case 1 of left-ray-omega-one/cardinality-c: ch → cardinality-c = true
public theorem cert7b3d8dddadc0ed36 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 2 of left-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert01dc6ca413ddb0b0 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 1 of left-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert51cbee14c9d1eb49 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 2 of left-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert4a60696ca1777768 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay
-- left-ray-omega-one: coherent = true
public theorem certd5217879b8352133 : TopologyByExample.CoherentSpace TopologyByExample.LeftRay :=
    TopologyByExample.TailCleanupMainClosures.leftRay_coherentSpace
-- left-ray-omega-one: completely-normal = true
public theorem cert99210634540c7ce4 : CompletelyNormalSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instCompletelyNormalSpace
-- left-ray-omega-one: first-countable = true
public theorem cert88cb9e9b983a07a6 : FirstCountableTopology TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instFirstCountableTopology
-- left-ray-omega-one: has-countable-dispersion-set = false
public theorem certdded9f1c512610eb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LeftRay) :=
    TopologyByExample.leftRay_not_hasCountableDispersionSet
-- left-ray-omega-one: hyperconnected = true
public theorem cert5c97028d3c61b9c1 : PreirreducibleSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.preirreducibleSpace
-- left-ray-omega-one: lindelof = false
public theorem cert420ecdb7b050f03f : ¬(LindelofSpace TopologyByExample.LeftRay) :=
    TopologyByExample.LeftRay.not_lindelofSpace
-- left-ray-omega-one: locally-arc-connected = false
public theorem cert9d81c7e07ba4841f : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.2
-- left-ray-omega-one: locally-compact = true
public theorem certdc20a0a9b1560c23 : LocallyCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.TailCleanupMainClosures.leftRay_locallyCompactSpace
-- left-ray-omega-one: locally-countable = true
public theorem cert91946eca0a2324fc : TopologyByExample.LocallyCountableSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.locallyCountable
-- left-ray-omega-one: locally-path-connected = true
public theorem cert73f2cb0523eed492 : LocallyPathConnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instLocallyPathConnectedSpace
-- left-ray-omega-one: path-connected = true
public theorem cert4593b7d3f714d6ba : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instPathPreconnectedSpace
-- left-ray-omega-one: rigid = true
public theorem certc8000cedf7cb069c : TopologyByExample.RigidSpace TopologyByExample.LeftRay :=
    TopologyByExample.leftRayOmegaOne_rigidSpace
-- left-ray-omega-one: scattered = true
public theorem cert154dfae9530e7087 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.scatteredSpace
-- left-ray-omega-one: separable = true
public theorem cert3d0d6955605d408e : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instSeparableSpace
-- left-ray-omega-one: sequentially-compact = true
public theorem cert73e5fcf457c1d9ed : SeqCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instSeqCompactSpace
-- left-ray-omega-one: t0 = true
public theorem certfb89b6a56955c0b7 : T0Space TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instT0Space
-- left-ray-omega-one: t1 = false
public theorem certfd262d1b6191db23 : ¬(T1Space TopologyByExample.LeftRay) :=
    TopologyByExample.LeftRay.not_t1Space
-- left-ray-omega-one: toronto = true
public theorem certc3fd8d4b6d5f42b9 : TopologyByExample.TorontoSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.toronto
-- left-ray-omega-one: weakly-locally-compact = true
public theorem cert6fda096339796a39 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
-- Result left-ray-omega-one/open-sets: The open sets are the whole space and the rays $\{s : s < a\}$
noncomputable example := @TopologyByExample.LeftRay.isOpen_iff
assert_standard_axioms TopologyByExample.LeftRay.isOpen_iff
-- Result left-ray-omega-one/closure-of-point: The closure of a point is a final segment
noncomputable example := @TopologyByExample.LeftRay.closure_singleton
assert_standard_axioms TopologyByExample.LeftRay.closure_singleton
-- Result left-ray-omega-one/right-order-topology: The space is the right order topology on $\omega_1$ reversed
noncomputable example := @TopologyByExample.RightOrderTopologies.exists_leftRay_homeomorph
assert_standard_axioms TopologyByExample.RightOrderTopologies.exists_leftRay_homeomorph
-- Result left-ray-omega-one/open-sets-meet: Any two nonempty open sets meet
noncomputable example := @TopologyByExample.LeftRay.instIrreducibleSpace
assert_standard_axioms TopologyByExample.LeftRay.instIrreducibleSpace
-- Result left-ray-omega-one/convergence: Convergence
noncomputable example := @TopologyByExample.LeftRay.tendsto_nhds_iff
assert_standard_axioms TopologyByExample.LeftRay.tendsto_nhds_iff
-- Result left-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.leftRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.leftRay
-- Condition nonempty of left-ray-omega-one
public theorem certe402b5e257fe789f : Nonempty TopologyByExample.LeftRay :=
    ⟨(⊥ : TopologyByExample.LeftRay)⟩
-- lexicographic-cube-kappa
noncomputable example : TopologicalSpace TopologyByExample.LexicographicCubeKappa.Space := inferInstance
-- lexicographic-cube-kappa: cardinality-at-most-c = false
public theorem certf8586db31da76169 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) :=
    TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
-- lexicographic-cube-kappa: compact = true
public theorem cert3ceb00e9c73817b0 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.compactSpace
-- lexicographic-cube-kappa: connected = false
public theorem certd30df5c14e8d2af5 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) :=
    TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
-- lexicographic-cube-kappa: has-nontrivial-convergent-sequence = true
public theorem cert3d75aafde6201a66 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
-- lexicographic-cube-kappa: linearly-orderable = true
public theorem certef231244da0a1d6e : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder :=
    TopologyByExample.LexicographicCubeKappa.linearlyOrderable
-- lexicographic-cube-kappa: scattered = false
public theorem cert93fedaceaf2f307a : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) :=
    TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
-- lexicographic-cube-kappa: t2 = true
public theorem cert993def08325426ba : T2Space TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.t2Space
-- lexicographic-cube-kappa: weight-at-most-c = true
public theorem cert437cd0c925694035 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
-- lexicographic-cube-kappa: zero-dimensional = true
public theorem certf3729dfe6f9c14e7 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
-- Condition nonempty of lexicographic-cube-kappa
public theorem certf1f1dd90b454acf0 : Nonempty TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.nonempty
-- Condition nontrivial of lexicographic-cube-kappa
public theorem cert4242451126cb9db6 : Nontrivial TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.nontrivial
-- lexicographic-dowker-cone
noncomputable example : TopologicalSpace TopologyByExample.LexicographicDowkerCone := inferInstance
-- Case 1 of lexicographic-dowker-cone/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert0b82774574e6d80a : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.LexicographicDowkerCone.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of lexicographic-dowker-cone/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem cert3d05c052c2459f9d : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.LexicographicDowkerCone.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of lexicographic-dowker-cone/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem certc770fd2f3f0ec38e : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) :=
    TopologyByExample.LexicographicDowkerCone.cardinalityContinuum_of_alephOmega_le
-- Case 2 of lexicographic-dowker-cone/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert33c276b5e68ab69c : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum)) :=
    TopologyByExample.LexicographicDowkerCone.not_cardinalityContinuum_of_not_alephOmega_le
-- Result lexicographic-dowker-cone/cardinality: Same cardinality as Rudin’s space
noncomputable example := @TopologyByExample.LexicographicDowkerCone.cardinality
assert_standard_axioms TopologyByExample.LexicographicDowkerCone.cardinality
-- Condition nonempty of lexicographic-dowker-cone
public theorem cert334d174efb1d2bd5 : Nonempty TopologyByExample.LexicographicDowkerCone :=
    inferInstance
-- Condition nontrivial of lexicographic-dowker-cone
public theorem cert9a3e447ce6e82f1d : Nontrivial TopologyByExample.LexicographicDowkerCone :=
    inferInstance
-- lexicographic-hilbert-cube
noncomputable example : TopologicalSpace TopologyByExample.LexicographicHilbertCube := inferInstance
-- lexicographic-hilbert-cube: cardinality-c = true
public theorem cert17f7c31da7f474dd : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum :=
    TopologyByExample.LexicographicHilbertCube.cardinality_continuum
-- lexicographic-hilbert-cube: complete-linearly-orderable = true
public theorem cert0decf123f2351b29 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.completeLinearOrder
-- lexicographic-hilbert-cube: connected = true
public theorem cert7ead5c59538471de : PreconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
-- lexicographic-hilbert-cube: countable-chain-condition = false
public theorem certd16223c838fdc555 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
-- lexicographic-hilbert-cube: cozero-complemented = false
public theorem cert53ea5af4144c7383 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.CozeroMore.not_lex_cube
-- lexicographic-hilbert-cube: first-countable = true
public theorem cert920d932b31772779 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
-- lexicographic-hilbert-cube: has-countable-dispersion-set = false
public theorem certe28f611e84982cde : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicHilbertCube_not_hasCountableDispersionSet
-- lexicographic-hilbert-cube: locally-connected = true
public theorem cert7bbe77b2531f9032 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
-- lexicographic-hilbert-cube: proximal = false
public theorem cert4560773bb1ac3522 : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.ProximalSpace.not_lex_cube
-- lexicographic-hilbert-cube: totally-path-disconnected = true
public theorem cert3206513f8bce2b5b : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
-- Condition nonempty of lexicographic-hilbert-cube
public theorem cert6c092b479438674e : Nonempty TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- Condition nontrivial of lexicographic-hilbert-cube
public theorem cert3486e0f3760fede6 : Nontrivial TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- list-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.ListDispersion.Space := inferInstance
-- list-dispersion-space: countable = true
public theorem cert61edc3f69c520928 : Countable TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: countably-paracompact = false
public theorem cert1d6efd0e19a01d80 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_countablyParacompactSpace
-- list-dispersion-space: fixed-point-property = false
public theorem cert4eacc5f5b0a0fc14 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_fixedPointProperty
-- list-dispersion-space: has-dispersion-point = true
public theorem cert49345d9c51ebb108 : TopologyByExample.HasDispersionPoint TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: second-countable = true
public theorem certabc66e02eb4c8c6e : SecondCountableTopology TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: t1 = true
public theorem cert5f6471501bf9a1d7 : T1Space TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: t2 = false
public theorem certd8efed347a147cac : ¬(T2Space TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_t2Space
-- Condition nonempty of list-dispersion-space
public theorem cert3705e17196a3eee7 : Nonempty TopologyByExample.ListDispersion.Space :=
    inferInstance
-- Condition nontrivial of list-dispersion-space
public theorem cert8aa9a06fc71a2b4d : Nontrivial TopologyByExample.ListDispersion.Space :=
    inferInstance
-- mrowka-qset-compact
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- mrowka-qset-compact: cardinality-at-most-c = true
public theorem cert3e18c14f9b0873b3 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.MrowkaQSetCompact.cardinalityAtMostContinuum
-- mrowka-qset-compact: cardinality-less-than-c = true
public theorem cert7fa2f1ee81d29cd9 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.mrowkaQSetCompact_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
-- mrowka-qset-compact: compact = true
public theorem cert286a501fc4905e4f (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instCompactSpace
-- mrowka-qset-compact: completely-normal = true
public theorem cert764cad488e2b8ce6 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instCompletelyNormalSpace
-- mrowka-qset-compact: first-countable = false
public theorem cert3d615a8af90b01bc (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(FirstCountableTopology (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_firstCountableTopology
-- mrowka-qset-compact: frechet-urysohn = true
public theorem certdeae22a464400b80 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FrechetUrysohnSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instFrechetUrysohnSpace
-- mrowka-qset-compact: hereditarily-paracompact = false
public theorem cert5de3ada1045afb1c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_hereditarilyParacompactSpace
-- mrowka-qset-compact: hereditarily-separable = false
public theorem cert4452d3e776272f42 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_hereditarilySeparableSpace
-- mrowka-qset-compact: perfectly-normal = false
public theorem certe48b98bbd907696c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(PerfectlyNormalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_perfectlyNormalSpace
-- mrowka-qset-compact: scattered = true
public theorem cert1c208ef1e9b1a22c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.ScatteredSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instScatteredSpace
-- mrowka-qset-compact: separable = true
public theorem cert8bac6b864c20a358 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instSeparableSpace
-- mrowka-qset-compact: t2 = true
public theorem cert5e19234dc568565c (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instT2Space
-- mrowka-qset-compact: weight-at-most-c = true
public theorem cert8ba4bb33662546f3 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instWeightAtMostContinuum
-- mrowka-qset-compact: zero-dimensional = true
public theorem certf1d573aa18208a0f (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instZeroDimensionalSpace
-- Condition nonempty of mrowka-qset-compact
public theorem cert570c90d677ca38b5 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.nonempty
-- Condition nontrivial of mrowka-qset-compact
public theorem cert606319869c06db41 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.nontrivial
-- nat-upper-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) := inferInstance
-- nat-upper-closed-extension: scott = false
public theorem cert281ab34ab4bda96c : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) :=
    TopologyByExample.natUpperClosedExt_not_scottTopologySpace
-- non-coherent-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
-- non-coherent-alexandrov: alexandrov = true
public theorem cert6d6da08e07ab5f97 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: coherent = false
public theorem certf1e1ce5f371dc8a3 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
-- non-coherent-alexandrov: compact = true
public theorem certfa5c7b57d6de8999 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: countable = true
public theorem certc88fbe2d80dcad18 : Countable TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: d-space = true
public theorem cert63a84c8e4f0bb235 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: extremally-disconnected = false
public theorem certbd9b38981f6bfbe4 : ¬(ExtremallyDisconnected TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.nonCoherentAlexandrovSpace_not_extremallyDisconnected
-- non-coherent-alexandrov: finite = false
public theorem certa326c79ce12dc156 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_finite
-- non-coherent-alexandrov: has-isolated-point = true
public theorem cert1b3d440d959b5177 : TopologyByExample.HasIsolatedPoint TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.NonCoherentAlexandrovSpace.hasIsolatedPoint
-- non-coherent-alexandrov: hyperconnected = false
public theorem cert4e3a0055da56944a : ¬(PreirreducibleSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_preirreducibleSpace
-- non-coherent-alexandrov: normal = false
public theorem certcfc19852e47ced4b : ¬(NormalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_normalSpace
-- non-coherent-alexandrov: path-connected = true
public theorem cert439619737bbb2b18 : TopologyByExample.PathPreconnectedSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.NonCoherentAlexandrovSpace.pathPreconnectedSpace
-- non-coherent-alexandrov: scattered = true
public theorem certa1a394f0ad5873e2 : TopologyByExample.ScatteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.ScatteredGaps.alex
-- non-coherent-alexandrov: semiregular = false
public theorem cert33fc04df9025abeb : ¬(TopologyByExample.SemiregularSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.nonCoherentAlexandrovSpace_not_semiregularSpace
-- non-coherent-alexandrov: strongly-connected = true
public theorem cert5ab761881807aaec : TopologyByExample.StronglyConnectedSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.nonCoherentAlexandrovSpace_stronglyConnectedSpace
-- non-coherent-alexandrov: t0 = true
public theorem certab48014887622504 : T0Space TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: t1 = false
public theorem cert7770536f38df806d : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
-- Condition nonempty of non-coherent-alexandrov
public theorem cert23533a03c096757c : Nonempty TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- nonseparable-rigid-cw-complex-component
noncomputable example : TopologicalSpace TopologyByExample.NonseparableRigidCW.RootComponent := inferInstance
-- nonseparable-rigid-cw-complex-component: arc-connected = true
public theorem cert2e0bd7eba73ccf0e : TopologyByExample.ArcConnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_arcConnected TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: cardinality-at-most-2-to-c = false
public theorem certb12fdd82d27cf917 : ¬(Cardinal.mk TopologyByExample.NonseparableRigidCW.RootComponent ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NonseparableRigidCW.not_mk_rootComponent_le
-- nonseparable-rigid-cw-complex-component: countable-chain-condition = false
public theorem certb671f3fb14c853f9 : ¬(∀ S : Set (Set TopologyByExample.NonseparableRigidCW.RootComponent), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_ccc TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: cw-complex = true
public theorem cert26b5a502c95766fd : TopologyByExample.CWComplexSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_cw TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: first-countable = false
public theorem cert21e16ee4d0f9e4f3 : ¬(FirstCountableTopology TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_firstCountable TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: lindelof = false
public theorem certfad5da6c78fb4f4d : ¬(LindelofSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_lindelof TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: locally-arc-connected = true
public theorem cert8c6386d615f909db : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_locallyArcConnected TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: rigid = true
public theorem certc05d380a694d7ca4 : TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_rigid TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: separable = false
public theorem certe25d0b36e536be1d : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_separable TopologyByExample.NonseparableRigidCW.root
-- Condition nonempty of nonseparable-rigid-cw-complex-component
public theorem cert14cac6b4aab9420b : Nonempty TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root |>.to_nonempty
-- Condition nontrivial of nonseparable-rigid-cw-complex-component
public theorem cert51e0ca06bce55f96 : Nontrivial TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root
-- novak-space-square
noncomputable example : TopologicalSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) := inferInstance
-- novak-space-square: countably-compact = false
public theorem certef248a4b579777af : ¬(CountablyCompactSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.NovakSpace.not_countablyCompactSpace_square
-- novak-space-square: pseudocompact = false
public theorem certea2c166ad333fee8 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.NovakSpace.not_pseudocompactSpace_square
-- novak-space-square: countable-spread = false
public theorem certd28e0db5ea8077d5 : ¬(TopologyByExample.CountableSpread (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_spread))
-- novak-space-square: countable-tightness = false
public theorem certc0605395aedcf916 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_tightness))
-- novak-space-square: gdelta-points = false
public theorem cert92e02b4d9668f19f : ¬(∀ x : (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier), IsGδ ({x} : Set (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-space-square: lindelof = false
public theorem cert5c95ba39d0eb8223 : ¬(LindelofSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_lindelofDegree))
-- novak-space-square: countable-pi-character = true
public theorem certabc372d471046088 : TopologyByExample.CountablePiCharacter (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.novakSquare_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of novak-space-square
public theorem cert80a469e60964e2d8 : Nonempty (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
    inferInstance
-- omega-one-tail-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailCircle := inferInstance
-- omega-one-tail-circle: arc-connected = true
public theorem cert9037c7e2098bd5ae : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.arcConnectedSpace
-- omega-one-tail-circle: biconnected = false
public theorem certc94f0740cc188156 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.OmegaOneTailCircle.not_biconnectedSpace
-- omega-one-tail-circle: cardinality-c = true
public theorem cert6d960fac1d26d367 : Cardinal.mk TopologyByExample.OmegaOneTailCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.card_c
-- omega-one-tail-circle: coherent = true
public theorem cert22716199ded431f1 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.coherent
-- omega-one-tail-circle: compact = false
public theorem cert4fff62ec8e53c4b6 : ¬(CompactSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.OmegaOneTailCircle.not_compactSpace
-- omega-one-tail-circle: completely-normal = true
public theorem certc612cf111a5d04a1 : CompletelyNormalSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.completelyNormalSpace
-- omega-one-tail-circle: contractible = true
public theorem certe8c7c04b8b4dd27c : ContractibleSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-circle: countably-compact = true
public theorem cert66aefbb82b374408 : CountablyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.countablyCompactSpace
-- omega-one-tail-circle: extremally-disconnected = false
public theorem certe0071f38fbd83fe6 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.not_extremallyDisconnected
-- omega-one-tail-circle: finitely-many-orbits = false
public theorem certb967e04a90ea061b : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-circle: first-countable = true
public theorem certc8e06b6a7eeda9f4 : FirstCountableTopology TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.firstCountable
-- omega-one-tail-circle: h-space = true
public theorem cert6eb484c6a8ddc8ac : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-circle: has-countable-dispersion-set = false
public theorem certe3d2954e0a65ceb2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-circle: homeomorphism-fixed-point-property = true
public theorem certf5c3cf3811c99523 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-circle: locally-arc-connected = true
public theorem certfbccbce2342c7e27 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.locallyArcConnectedSpace
-- omega-one-tail-circle: locally-compact = true
public theorem cert4ac6b095d5316586 : LocallyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.locallyCompact
-- omega-one-tail-circle: locally-relatively-compact = false
public theorem cert89002d0d4b90eea8 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-circle: omega-bounded = false
public theorem cert388b9020ff781a05 : ¬(∀ s : Set TopologyByExample.OmegaOneTailCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-circle: second-category = true
public theorem cert848938eedd68f9d0 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.secondCategory
-- omega-one-tail-circle: semiregular = false
public theorem cert3e7fff7dc6e2bec8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-circle: separable = true
public theorem cert064e6d5919d88a09 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.separable
-- omega-one-tail-circle: sequentially-compact = true
public theorem certbb12204381da740a : SeqCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-circle: t0 = true
public theorem cert766e301759587d35 : T0Space TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.t0Space
-- omega-one-tail-circle: ultraconnected = true
public theorem cert999a6f4b19662e29 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.ultraconnectedSpace
-- omega-one-tail-circle: weakly-locally-compact = true
public theorem cert535e7316643dfc5b : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-circle: weight-at-most-c = true
public theorem cert2d0af7003abf9d3f : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-circle: hereditarily-separable = true
public theorem cert1f8feb9b26252896 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-circle
public theorem cert8e08a5f3a7e9f2cf : Nonempty TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.nonempty
-- Condition nontrivial of omega-one-tail-circle
public theorem cert04bc863865e3cb00 : Nontrivial TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.nontrivial
-- open-long-ray
noncomputable example : TopologicalSpace TopologyByExample.OpenLongRay := inferInstance
-- open-long-ray: bihomogeneous = false
public theorem certba33eaca3207af8b : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_not_bihomogeneous
-- open-long-ray: cardinality-c = true
public theorem certd6940d42610d2b5c : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.openLongRay
-- open-long-ray: contractible = false
public theorem certf400c120018bc288 : ¬(ContractibleSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.HomotopyMore.openRay
-- open-long-ray: countable-chain-condition = false
public theorem cert9b4bdc48071fbdcf : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenLongRay.not_countableChainCondition
-- open-long-ray: countable-extent = true
public theorem cert452c8e4e35daf0e8 : ∀ s : Set TopologyByExample.OpenLongRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.OpenLongRay.countableExtent
-- open-long-ray: countably-compact = false
public theorem certea0d876a2c4c6aee : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_countablyCompactSpace
-- open-long-ray: countably-paracompact = true
public theorem cert3360f123676146c3 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instCountablyParacompactSpace
-- open-long-ray: cozero-complemented = true
public theorem cert529ed43c75547ff9 : TopologyByExample.CozeroComplementedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.CozeroMore.openRay
-- open-long-ray: embeds-in-w-group = true
public theorem cert2467be3793d4b3ad : TopologyByExample.EmbedsInWGroup TopologyByExample.OpenLongRay :=
    TopologyByExample.PointGames.openLongRay.2
-- open-long-ray: first-countable = true
public theorem certc8bcad048d5f4448 : FirstCountableTopology TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instFirstCountableTopology
-- open-long-ray: fixed-point-property = false
public theorem cert87de308e442ffdea : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_fixedPointProperty
-- open-long-ray: fully-t4 = false
public theorem cert562f81a42b2bb7b5 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_fullyT4Space
-- open-long-ray: has-countable-dispersion-set = false
public theorem certdcfef02bb120a69b : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.openLongRay_not_hasCountableDispersionSet
-- open-long-ray: homeomorphism-fixed-point-property = true
public theorem certc560c237955c9c8e : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_hfpp
-- open-long-ray: homogeneous = true
public theorem cert7f2f10ed0385c223 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
-- open-long-ray: linearly-orderable = true
public theorem certcab82b09293b2409 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder :=
    TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
-- open-long-ray: locally-arc-connected = true
public theorem cert27e477a6b5f35ac4 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.locallyArcConnectedSpace
-- open-long-ray: locally-one-euclidean = true
public theorem cert09e9bac25a3fd1e5 : TopologyByExample.LocalModels.Charts TopologyByExample.OpenLongRay ℝ :=
    TopologyByExample.LocalModels.open_long_ray
-- open-long-ray: meta-lindelof = false
public theorem certf4018e63ac696668 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_meta
-- open-long-ray: metacompact = false
public theorem certcc082620677f6fc2 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_metacompactSpace
-- open-long-ray: paracompact = false
public theorem cert6226c369f6e7157b : ¬(ParacompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_paracompactSpace
-- open-long-ray: path-connected = true
public theorem cert11bc67bb3ec79eed : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instPathPreconnectedSpace
-- open-long-ray: perfectly-normal = false
public theorem certa85ab4d52f4e01d0 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
-- open-long-ray: proximal = true
public theorem cert33150b662bafd1a3 : TopologyByExample.ProximalSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.PointGames.openLongRay.1
-- open-long-ray: realcompact = false
public theorem cert08de867f6c03d13d : ¬(TopologyByExample.RealcompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.CoverMore.openRay
-- open-long-ray: simply-connected = true
public theorem cert56ac75af7feb099d : SimplyConnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.HomotopyMore.openRaySimple
-- open-long-ray: weakly-lindelof = false
public theorem cert0f0ac18da6384678 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OpenLongRay.bddAbove_of_countable
-- open-long-ray: weakly-locally-compact = true
public theorem cert8fd804280d4bde8b : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
-- open-long-ray: weight-at-most-c = true
public theorem cert898116b759cfb5b7 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenLongRay :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_openLongRay.trans Cardinal.aleph_one_le_continuum)
-- Result open-long-ray/countable-sets-bounded: Countable sets are bounded above
noncomputable example := @TopologyByExample.OpenLongRay.bddAbove_of_countable
assert_standard_axioms TopologyByExample.OpenLongRay.bddAbove_of_countable
-- Result open-long-ray/rays-countably-compact: Rays to the right are countably compact
noncomputable example := @TopologyByExample.OpenLongRay.isCountablyCompact_Ici
assert_standard_axioms TopologyByExample.OpenLongRay.isCountablyCompact_Ici
-- Result open-long-ray/no-sigma-locally-finite-base-on-tails: No closed tail has a σ-locally finite base
noncomputable example := @TopologyByExample.OpenLongRay.not_sigmaLocallyFiniteBase_Ici
assert_standard_axioms TopologyByExample.OpenLongRay.not_sigmaLocallyFiniteBase_Ici
-- Result open-long-ray/positive-ordinals-embed: The space contains a copy of the positive countable ordinals
noncomputable example := @TopologyByExample.OpenLongRay.isInducing_ofIoi
assert_standard_axioms TopologyByExample.OpenLongRay.isInducing_ofIoi
-- Condition nonempty of open-long-ray
public theorem cert7d3de3f3ad04e0f2 : Nonempty TopologyByExample.OpenLongRay :=
    inferInstance
-- Condition nontrivial of open-long-ray
public theorem cert044bc7413409dcc5 : Nontrivial TopologyByExample.OpenLongRay :=
    inferInstance
-- open-nat-cantor-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OpenNatCantorIndiscrete := inferInstance
-- open-nat-cantor-indiscrete: arc-connected = false
public theorem cert06991d42f3bcb153 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_arcConnectedSpace
-- open-nat-cantor-indiscrete: biconnected = false
public theorem cert2c35679b97597dbe : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_biconnectedSpace
-- open-nat-cantor-indiscrete: cardinality-c = true
public theorem certcd7dd7d5effe930c : Cardinal.mk TopologyByExample.OpenNatCantorIndiscrete = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.open_cantor
-- open-nat-cantor-indiscrete: coherent = true
public theorem cert9fc75403790611f9 : TopologyByExample.CoherentSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.coherentSpace
-- open-nat-cantor-indiscrete: completely-normal = true
public theorem certebb6aa42b57b73aa : CompletelyNormalSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.completelyNormalSpace
-- open-nat-cantor-indiscrete: contractible = true
public theorem cert57eacf6414289c3a : ContractibleSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-cantor-indiscrete: countably-metacompact = false
public theorem certb10ea7a9cfbf9de5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_countablyMetacompactSpace
-- open-nat-cantor-indiscrete: h-space = true
public theorem cert1f5f5e8539353174 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-cantor-indiscrete: has-countable-dispersion-set = false
public theorem cert47135bae0634d024 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_hasCountableDispersionSet
-- open-nat-cantor-indiscrete: locally-compact = true
public theorem certd3afe75eed865ce4 : LocallyCompactSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.locallyCompactSpace
-- open-nat-cantor-indiscrete: locally-connected = false
public theorem certd546dc6bfee8c964 : ¬(LocallyConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_locallyConnectedSpace
-- open-nat-cantor-indiscrete: locally-relatively-compact = false
public theorem cert8d67a7d1782287a9 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_locallyRelativelyCompactSpace
-- open-nat-cantor-indiscrete: second-category = true
public theorem cert300e9cb0a38a4f72 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.secondCategory
-- open-nat-cantor-indiscrete: second-countable = true
public theorem cert5e8bb196834f3b6e : SecondCountableTopology TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.secondCountableTopology
-- open-nat-cantor-indiscrete: semiregular = false
public theorem cert18ff06856d35ca7b : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_semiregularSpace
-- open-nat-cantor-indiscrete: t0 = false
public theorem cert34d51898cb05ad2c : ¬(T0Space TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_t0Space
-- open-nat-cantor-indiscrete: ultraconnected = true
public theorem cert5fbceee4dd2dba08 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.ultraconnectedSpace
-- open-nat-cantor-indiscrete: weakly-locally-compact = true
public theorem cert721006cecb175997 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-cantor-indiscrete
public theorem certfd36bbb217d23de9 : Nonempty TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.nonempty
-- Condition nontrivial of open-nat-cantor-indiscrete
public theorem cert86b5b2555626a712 : Nontrivial TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.nontrivial
-- open-nat-indiscrete-loop-circle
noncomputable example : TopologicalSpace TopologyByExample.OpenNatIndiscreteLoopCircle := inferInstance
-- open-nat-indiscrete-loop-circle: arc-connected = true
public theorem cert66f5107fae304315 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.arcConnectedSpace
-- open-nat-indiscrete-loop-circle: cardinality-c = true
public theorem cert8d18d2fc0a964aec : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCircle = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.mk_eq_continuum
-- open-nat-indiscrete-loop-circle: coherent = true
public theorem certae0fbc1c9bcce932 : TopologyByExample.CoherentSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.coherentSpace
-- open-nat-indiscrete-loop-circle: completely-normal = true
public theorem cert09bc4e279501fecc : CompletelyNormalSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.completelyNormalSpace
-- open-nat-indiscrete-loop-circle: contractible = true
public theorem certe441407da767c4bd : ContractibleSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-indiscrete-loop-circle: countably-metacompact = false
public theorem certb2337793a31c1080 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_countablyMetacompactSpace
-- open-nat-indiscrete-loop-circle: h-space = true
public theorem certaaa4e09c88fffdd1 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-indiscrete-loop-circle: has-countable-dispersion-set = true
public theorem cert99eea9cf7779a8e8 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.hasCountableDispersionSet
-- open-nat-indiscrete-loop-circle: hyperconnected = false
public theorem cert84a090ee90f50728 : ¬(PreirreducibleSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_preirreducibleSpace
-- open-nat-indiscrete-loop-circle: locally-arc-connected = false
public theorem certb4e49f29e7a979e0 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_locallyArcConnectedSpace
-- open-nat-indiscrete-loop-circle: locally-compact = true
public theorem cert5a06e8a2947619f6 : LocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.locallyCompactSpace
-- open-nat-indiscrete-loop-circle: locally-path-connected = true
public theorem cert253a9dee85012957 : LocallyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.locallyPathConnectedSpace
-- open-nat-indiscrete-loop-circle: locally-relatively-compact = false
public theorem certd9b0f4619e284d81 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_locallyRelativelyCompactSpace
-- open-nat-indiscrete-loop-circle: second-category = true
public theorem cert538543c6d27fe160 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_isMeagre_univ
-- open-nat-indiscrete-loop-circle: second-countable = true
public theorem certc27738457544bbbb : SecondCountableTopology TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.secondCountableTopology
-- open-nat-indiscrete-loop-circle: semiregular = false
public theorem cert39f2a52ea2dc4da0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_semiregularSpace
-- open-nat-indiscrete-loop-circle: t0 = false
public theorem certd97fbd50b064612b : ¬(T0Space TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_t0Space
-- open-nat-indiscrete-loop-circle: ultraconnected = true
public theorem certc7bc2f58cb15380c : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.ultraconnectedSpace
-- open-nat-indiscrete-loop-circle: weakly-locally-compact = true
public theorem cert9c88aba4f7b3f368 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-indiscrete-loop-circle
public theorem certd8bdd8178bf74399 : Nonempty TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.nonempty
-- Condition nontrivial of open-nat-indiscrete-loop-circle
public theorem certaad261819a2c7978 : Nontrivial TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.nontrivial
-- real-line-times-naturals
noncomputable example : TopologicalSpace (ℝ × ℕ) := inferInstance
-- real-line-times-naturals: admits-topological-group-structure = true
public theorem cert8a3d085634510370 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_admitsTopologicalGroupStructure
-- real-line-times-naturals: countable-dense-homogeneous = true
public theorem cert7f2647370e48120c : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_countableDenseHomogeneous
-- real-line-times-naturals: embeddable-in-real-line = true
public theorem cert16f6975ffda950c5 : TopologyByExample.EmbeddableInRealLine (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_embeddableInRealLine
-- real-line-times-naturals: linearly-orderable = true
public theorem cert80391b8bcaee5c11 : ∃ o : LinearOrder (ℝ × ℕ), @OrderTopology (ℝ × ℕ) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.realLineTimesNat_linearlyOrderable
-- Result real-line-times-naturals/complement-fourteen-set-closure: The complement of the fourteen-set closure is a countable sum of real lines
noncomputable example := @TopologyByExample.ComplementClosureIntervals.complementHomeomorph
assert_standard_axioms TopologyByExample.ComplementClosureIntervals.complementHomeomorph
-- refined-real-layers
noncomputable example : TopologicalSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := inferInstance
-- refined-real-layers: abelian-homeomorphism-group = true
public theorem cert0b968a954b1f149a : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
-- refined-real-layers: compact-open-homeo-group = false
public theorem certd0739f5a7013c397 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
-- refined-real-layers: hyperconnected = true
public theorem cert9926837ede526f65 : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
-- refined-real-layers: separable = true
public theorem cert616797388834679a : TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_separable
-- refined-real-layers: uniquely-homogeneous = true
public theorem cert7fe0bc7c1821ab7e : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_unique
-- Condition nonempty of refined-real-layers
public theorem cert23694bdd0e099f06 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    ⟨⟨⟨0, 0⟩⟩⟩
-- rigid-beta-nat
noncomputable example : TopologicalSpace TopologyByExample.RigidBetaNat := inferInstance
-- rigid-beta-nat: connected = false
public theorem cert4884d7ef07d68a90 : ¬(PreconnectedSpace TopologyByExample.RigidBetaNat) :=
    TopologyByExample.RigidBetaNat.not_preconnectedSpace
-- rigid-beta-nat: contains-beta-nat = true
public theorem cert9161c261452ac766 : TopologyByExample.ContainsBetaNat TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: rigid = true
public theorem certaad6871a3de619a7 : TopologyByExample.RigidSpace TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: t0 = true
public theorem cert4f23b198baddaf1c : T0Space TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: t1 = false
public theorem cert8dda6461f73ec061 : ¬(T1Space TopologyByExample.RigidBetaNat) :=
    TopologyByExample.RigidBetaNat.not_t1Space
-- Condition nonempty of rigid-beta-nat
public theorem cert434d8ba0f5e548a5 : Nonempty TopologyByExample.RigidBetaNat :=
    TopologyByExample.RigidBetaNat.instNonempty
-- Condition nontrivial of rigid-beta-nat
public theorem cert48e4adb324378d63 : Nontrivial TopologyByExample.RigidBetaNat :=
    TopologyByExample.RigidBetaNat.instNontrivial
-- rigid-tree-layer
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeLayer.X := inferInstance
-- rigid-tree-layer: anticompact = true
public theorem cert05bd84f001047dc2 : TopologyByExample.AnticompactSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.anticompact
-- rigid-tree-layer: countable = true
public theorem cert25bc67371685a9cd : Countable TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- rigid-tree-layer: discrete = false
public theorem cert5877963661bfe0e6 : ¬(DiscreteTopology TopologyByExample.RigidTreeLayer.X) :=
    TopologyByExample.RigidTreeLayer.not_discrete
-- rigid-tree-layer: extremally-disconnected = true
public theorem cert168d0bd68751361a : ExtremallyDisconnected TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.extremallyDisconnected
-- rigid-tree-layer: rigid = true
public theorem cert2d621bf968b34b65 : TopologyByExample.RigidSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.rigid
-- rigid-tree-layer: second-category = false
public theorem cert8d344c3e5256bcd6 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X)) :=
    fun h => h TopologyByExample.RigidTreeLayer.meagre
-- rigid-tree-layer: sequentially-discrete = true
public theorem cert01748e30060ff80a : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.sequentiallyDiscrete
-- rigid-tree-layer: totally-separated = true
public theorem cert45af01843cfd33d2 : TotallySeparatedSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.totallySeparated
-- rigid-tree-layer: zero-dimensional = true
public theorem certa528ecb9dfe20fcc : ZeroDimensionalSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.zeroDimensional
-- rigid-tree-layer: countable-pi-weight = false
public theorem certe2769976bb5c91f3 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeLayer.X) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_lower))
-- Condition nonempty of rigid-tree-layer
public theorem cert2561fbdbd7ca5c90 : Nonempty TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- Condition nontrivial of rigid-tree-layer
public theorem cert0d0dcd582030446f : Nontrivial TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- roy-lattice-subspace
noncomputable example : TopologicalSpace TopologyByExample.RoyLattice.Point := inferInstance
-- roy-lattice-subspace: countable = true
public theorem cert58e317a1af6f5df8 : Countable TopologyByExample.RoyLattice.Point :=
    inferInstance
-- roy-lattice-subspace: first-countable = true
public theorem certdccca37e0641d6d4 : FirstCountableTopology TopologyByExample.RoyLattice.Point :=
    inferInstance
-- roy-lattice-subspace: has-isolated-point = false
public theorem cert959d124aea29b80b : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_hasIsolatedPoint_point
-- roy-lattice-subspace: pseudocompact = false
public theorem cert97c4acabfae6d138 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_pseudocompactSpace_point
-- roy-lattice-subspace: semiregular = false
public theorem cert9c099cf23cfb3c84 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_semiregular_point
-- roy-lattice-subspace: submetrizable = true
public theorem certebe2f6fe6a8730fd : TopologyByExample.SubmetrizableSpace TopologyByExample.RoyLattice.Point :=
    TopologyByExample.RoyLattice.submetrizable_point
-- roy-lattice-subspace: totally-separated = true
public theorem certfd43677d06d385aa : TotallySeparatedSpace TopologyByExample.RoyLattice.Point :=
    inferInstance
-- Condition nonempty of roy-lattice-subspace
public theorem cert010c2db0899082e9 : Nonempty TopologyByExample.RoyLattice.Point :=
    inferInstance
-- Condition nontrivial of roy-lattice-subspace
public theorem cert212897bbb0dce557 : Nontrivial TopologyByExample.RoyLattice.Point :=
    inferInstance
-- rudin-realcompactification
noncomputable example : TopologicalSpace TopologyByExample.RudinRealcompactification.Space := inferInstance
-- rudin-realcompactification: below-measurable = true
public theorem cert818cdfd7748aabd7 : TopologyByExample.BelowMeasurable TopologyByExample.RudinRealcompactification.Space :=
    TopologyByExample.BelowMeasurable.rudin_real
-- rudin-realcompactification: cardinality-aleph-one = false
public theorem cert5c8bd4703e461e91 : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_sequences TopologyByExample.RudinRealcompactification.cardinality
-- Case 1 of rudin-realcompactification/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert6dff57ca188b1785 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-realcompactification/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem certf29916337b804444 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinRealcompactification.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-realcompactification/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert628279b98c02d195 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-realcompactification/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert72a92bd9ebb0a2ea : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum)) :=
    TopologyByExample.RudinRealcompactification.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-realcompactification: cardinality-less-than-c = false
public theorem certa8fd2f52851e021b : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space < Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.not_cardinality_less_than_continuum
-- rudin-realcompactification: compact-open-homeo-group = false
public theorem certe42da95fda5d5796 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_compactOpenHomeoGroup
-- rudin-realcompactification: completely-normal = false
public theorem certb545ac4dfc53f5ed : ¬(CompletelyNormalSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_completelyNormalSpace
-- rudin-realcompactification: countable-chain-condition = false
public theorem cert4315b0f3f45e6524 : ¬(∀ S : Set (Set TopologyByExample.RudinRealcompactification.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinRealcompactification.not_countableChainCondition
-- rudin-realcompactification: countable-tightness = false
public theorem cert73a2e8b87981131b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_countablyTightSpace
-- rudin-realcompactification: extremally-disconnected = false
public theorem certcf12bbf07bb06c40 : ¬(ExtremallyDisconnected TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_extremallyDisconnected
-- rudin-realcompactification: has-isolated-point = true
public theorem cert4eda4d487c06cfb8 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: lindelof = false
public theorem certe9ab510b559339e9 : ¬(LindelofSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_lindelofSpace
-- rudin-realcompactification: p-space = true
public theorem certb0d9959480e0f344 : TopologyByExample.PSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: paracompact = true
public theorem cert1cf132861889a10c : ParacompactSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: realcompact = true
public theorem cert23aa39ac1ab80ee5 : TopologyByExample.RealcompactSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: scattered = false
public theorem cert481a4be2c91b5c9b : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_scatteredSpace
-- rudin-realcompactification: t2 = true
public theorem certb4ccc91e66734377 : T2Space TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: ultraparacompact = true
public theorem certc3453f808e8e779f : TopologyByExample.UltraparacompactSpace TopologyByExample.RudinRealcompactification.Space :=
    TopologyByExample.RudinRealcompactification.ultraparacompact
-- Result rudin-realcompactification/cardinality: Cardinality $\aleph_\omega^{\aleph_0}$
noncomputable example := @TopologyByExample.RudinRealcompactification.cardinality
assert_standard_axioms TopologyByExample.RudinRealcompactification.cardinality
-- Result rudin-realcompactification/dense-inclusion: The original space embeds densely
noncomputable example := @TopologyByExample.RudinRealcompactification.isDenseEmbedding_inclusion
assert_standard_axioms TopologyByExample.RudinRealcompactification.isDenseEmbedding_inclusion
-- Result rudin-realcompactification/hewitt-identification: Identification with the Hewitt realcompactification
noncomputable example := @TopologyByExample.RudinRealcompactification.hewitt_identification
assert_standard_axioms TopologyByExample.RudinRealcompactification.hewitt_identification
-- Result rudin-realcompactification/open-partition-refinement: Open covers have disjoint open refinements
noncomputable example := @TopologyByExample.RudinRealcompactification.exists_open_partition_refinement
assert_standard_axioms TopologyByExample.RudinRealcompactification.exists_open_partition_refinement
-- Result rudin-realcompactification/proper-extension: The realcompactification is a proper extension
noncomputable example := @TopologyByExample.RudinRealcompactification.topPoint_not_mem_range
assert_standard_axioms TopologyByExample.RudinRealcompactification.topPoint_not_mem_range
-- Result rudin-realcompactification/real-functions-extend: Continuous real functions extend uniquely
noncomputable example := @TopologyByExample.RudinRealcompactification.exists_unique_real_extension
assert_standard_axioms TopologyByExample.RudinRealcompactification.exists_unique_real_extension
-- Result rudin-realcompactification/real-ultrafilters-converge: Real-convergent ultrafilters converge
noncomputable example := @TopologyByExample.RudinRealcompactification.le_nhds_ultrafilterLimit
assert_standard_axioms TopologyByExample.RudinRealcompactification.le_nhds_ultrafilterLimit
-- Condition nonempty of rudin-realcompactification
public theorem cert30b1997bda075f9c : Nonempty TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- Condition nontrivial of rudin-realcompactification
public theorem cert21ec71ef8ff76882 : Nontrivial TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereStick := inferInstance
-- sphere-stick: compact = true
public theorem cert398448bf00f9e9fc : CompactSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.compact
-- sphere-stick: connected = true
public theorem cert81ea4924e5ce9d76 : PreconnectedSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.connected
-- sphere-stick: cw-complex = true
public theorem cert55d035252123ffa7 : TopologyByExample.CWComplexSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.cw
-- sphere-stick: dim-at-most-one = false
public theorem cert16d57a80fce787e2 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.dimension
-- sphere-stick: euler-characteristic-zero = false
public theorem cert6342b98fffc12f52 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.euler
-- sphere-stick: finitely-many-orbits = true
public theorem cert6e54b487a74b02a6 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.finitelyManyOrbits
-- sphere-stick: fixed-point-property = false
public theorem certfd4010940d82b9be : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.noFpp
-- sphere-stick: h-space = false
public theorem cert7adcc10e4182a3a5 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.noHSpace
-- sphere-stick: homeomorphism-fixed-point-property = true
public theorem cert4e66c12e7a7c9b8c : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.hfpp
-- sphere-stick: homogeneous = false
public theorem cert3895595facc9f88a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.nonhomogeneous
-- sphere-stick: rationally-acyclic = false
public theorem certe18f026458a144a1 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.notRational
-- sphere-stick: simply-connected = true
public theorem cert71a35e194a7637f6 : SimplyConnectedSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.simply
-- sphere-stick: torsion-free-homology = true
public theorem certee30d306844b60a4 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.torsionFree
-- Condition nonempty of sphere-stick
public theorem cert1bc373dc7536c277 : Nonempty TopologyByExample.SphereStick :=
    inferInstance
-- telophase
noncomputable example : TopologicalSpace TopologyByExample.Telophase := inferInstance
-- telophase: arc-connected = false
public theorem cert409ef4295db6c353 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_arcConnectedSpace
-- telophase: baire = true
public theorem cert4518eebcd5c4ab9a : BaireSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.baireSpace
-- telophase: closed-retracts = false
public theorem certdb53a4d877f12ece : ¬(TopologyByExample.ClosedRetracts TopologyByExample.Telophase) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- telophase: coherent = false
public theorem cert341b0caa4e6971ae : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) :=
    TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
-- telophase: compact-open-basis = false
public theorem certc9994fff92c86704 : ¬(PrespectralSpace TopologyByExample.Telophase) :=
    TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
-- telophase: compact = true
public theorem cert084837fc9aff970f : CompactSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.compactSpace
-- telophase: contractible = true
public theorem cert4de5c9c4676a9483 : ContractibleSpace TopologyByExample.Telophase :=
    TopologyByExample.HomotopyMore.telophase
-- telophase: cozero-complemented = true
public theorem certa5938c8f27a813c9 : TopologyByExample.CozeroComplementedSpace TopologyByExample.Telophase :=
    TopologyByExample.CozeroMore.telo
-- telophase: developable = true
public theorem cert0132ffecb50806c8 : TopologyByExample.Develop.Developable TopologyByExample.Telophase :=
    TopologyByExample.Develop.telophase
-- telophase: fixed-point-property = false
public theorem cert4351c96d2fd02a09 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_fixedPointProperty
-- telophase: has-countable-dispersion-set = true
public theorem cert4e65d20e96d390b5 : TopologyByExample.HasCountableDispersionSet TopologyByExample.Telophase :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.telophase_hasCountableDispersionSet
-- telophase: has-cut-point = true
public theorem certda484831770f64ed : TopologyByExample.HasCutPoint TopologyByExample.Telophase :=
    TopologyByExample.CutMore.telophase
-- telophase: hereditarily-paracompact = true
public theorem cert44bf21627556afba : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Telophase :=
    TopologyByExample.telophase_hereditarilyParacompactSpace
-- telophase: locally-arc-connected = true
public theorem cert1a6eca0c29ba0fc4 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.locallyArcConnectedSpace
-- telophase: locally-compact = true
public theorem cert6c8b284936780ce9 : LocallyCompactSpace TopologyByExample.Telophase :=
    TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
-- telophase: locally-euclidean = false
public theorem cert9ddd8da469774ccb : ¬(TopologyByExample.LocalModels.Variable false TopologyByExample.Telophase) :=
    TopologyByExample.LocalMore.telophase
-- telophase: locally-half-line = true
public theorem certeff5e1d139a2fe32 : TopologyByExample.LocalModels.Charts TopologyByExample.Telophase (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.telophase
-- telophase: path-connected = true
public theorem cert6ed38396a7ceb1c3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.pathPreconnectedSpace
-- telophase: second-countable = true
public theorem certa699d960061c9de2 : SecondCountableTopology TopologyByExample.Telophase :=
    TopologyByExample.Telophase.secondCountableTopology
-- telophase: semi-hausdorff = false
public theorem cert7bbb992937208ed7 : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_semiHausdorff
-- telophase: semiregular = false
public theorem cert6ec618eca66a9813 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_semiregularSpace
-- telophase: sober = true
public theorem certc9719b254ff585de : TopologyByExample.SoberSpace TopologyByExample.Telophase :=
    TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
-- telophase: strongly-connected = false
public theorem certcb4ce1d800327b89 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_stronglyConnectedSpace
-- telophase: t1 = true
public theorem certece647441b1e5225 : T1Space TopologyByExample.Telophase :=
    TopologyByExample.Telophase.t1Space
-- Result telophase/removing-an-endpoint: Removing an endpoint leaves the unit interval
noncomputable example := @TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
assert_standard_axioms TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
-- Result telophase/compact-sets-noncompact-intersection: Two compact sets whose intersection is not compact
noncomputable example := @TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
assert_standard_axioms TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
-- Condition nonempty of telophase
public theorem cert5d87e8a130798a14 : Nonempty TopologyByExample.Telophase :=
    inferInstance
-- theta-cylinder-cross-rp2
noncomputable example : TopologicalSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane) := inferInstance
-- theta-cylinder-cross-rp2: euler-characteristic-zero = false
public theorem cert0a4210d41b36a0ab : ¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.euler
-- theta-cylinder-cross-rp2: homogeneous = false
public theorem certeee7477780fefc59 : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.nonhomogeneous
-- theta-cylinder-cross-rp2: torsion-free-homology = false
public theorem cert5d15b3004bc66069 : ¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.homology
-- theta-cylinder-cross-rp2: trivial-first-homology = false
public theorem certad8705aded746044 : ¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.firstHomology
-- thomas-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.ThomasCorkscrew.Space := inferInstance
-- thomas-corkscrew: cardinality-c = true
public theorem certb1a4ef18def8485e : Cardinal.mk TopologyByExample.ThomasCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.ThomasCorkscrew.cardinality
-- thomas-corkscrew: countable-chain-condition = false
public theorem certf4f323eb040fe3a7 : ¬(∀ S : Set (Set TopologyByExample.ThomasCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ThomasCorkscrew.not_countableChainCondition
-- thomas-corkscrew: countably-paracompact = false
public theorem cert4887a575d848062c : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_countablyParacompactSpace
-- thomas-corkscrew: first-countable = false
public theorem certce1d7482c8f902b6 : ¬(FirstCountableTopology TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_firstCountableTopology
-- thomas-corkscrew: frechet-urysohn = true
public theorem certc266926777bbc3f0 : FrechetUrysohnSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.TailCleanup2MainClosures.thomasCorkscrew_frechetUrysohnSpace
-- thomas-corkscrew: functionally-hausdorff = false
public theorem cert3bbe4a6bce101c2c : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_functionallyHausdorffSpace
-- thomas-corkscrew: metacompact = true
public theorem cert93f85eabbfd6a132 : TopologyByExample.MetacompactSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.ThomasCorkscrew.metacompactSpace
-- thomas-corkscrew: pseudocompact = false
public theorem cert32da88cbc52217bc : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_pseudocompactSpace
-- thomas-corkscrew: regular = true
public theorem certb0ecaa6c4b1bf5c8 : RegularSpace TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- thomas-corkscrew: scattered = true
public theorem cert16de0d2844856196 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.ThomasCorkscrew.scatteredSpace
-- thomas-corkscrew: sequentially-discrete = false
public theorem certe2c0d10a7b159c06 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.thomasCorkscrew_not_sequentiallyDiscreteSpace
-- Result thomas-corkscrew/closed-plank: The closed Thomas plank quadrants
noncomputable example := @TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
-- Result thomas-corkscrew/ideal-values: Continuous functions at the two ends
noncomputable example := @TopologyByExample.ThomasCorkscrew.ideal_values_eq
assert_standard_axioms TopologyByExample.ThomasCorkscrew.ideal_values_eq
-- Condition nonempty of thomas-corkscrew
public theorem cert58e13ffc4263643a : Nonempty TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of thomas-corkscrew
public theorem cert2fc8eec0a9f65281 : Nontrivial TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- todorcevic-corson-compact
noncomputable example : TopologicalSpace TopologyByExample.TodorcevicCorsonCompact.Space := inferInstance
-- todorcevic-corson-compact: cardinality-at-most-c = true
public theorem cert6269372907560069 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
-- todorcevic-corson-compact: cardinality-c = true
public theorem cert524c53eae1e4f512 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.todorcevicCorsonCompact_cardinalityContinuum
-- todorcevic-corson-compact: corson-compact = true
public theorem cert74d3edbe438414e0 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
-- todorcevic-corson-compact: countable-chain-condition = false
public theorem certb737a7656a7d8db2 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.TodorcevicCorsonCompact.not_ccc
-- todorcevic-corson-compact: eberlein-compact = false
public theorem certdddd31efa7ef0130 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
-- todorcevic-corson-compact: first-countable = false
public theorem cert67f82e16dbc915af : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
-- todorcevic-corson-compact: hereditarily-paracompact = true
public theorem cert246ab6deca361995 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
-- todorcevic-corson-compact: scattered = false
public theorem cert15cf12852fcdec86 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
-- todorcevic-corson-compact: zero-dimensional = true
public theorem cert53737759c414d895 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
-- Condition nonempty of todorcevic-corson-compact
public theorem cert852d6fd372ae7f47 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.nonempty
-- Condition nontrivial of todorcevic-corson-compact
public theorem certf548c1fb1914af0c : Nontrivial TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.nontrivial
-- tychonoff-corkscrew-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace := inferInstance
-- tychonoff-corkscrew-bernstein-space: cardinality-c = true
public theorem certd8449bd3d0c87277 : Cardinal.mk TopologyByExample.TychonoffCorkscrewBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.cardinal_eq_continuum
-- tychonoff-corkscrew-bernstein-space: connected = true
public theorem cert4e24dade07fef9aa : PreconnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-corkscrew-bernstein-space: countable-chain-condition = false
public theorem cert0795e11b50dbfd71 : ¬(∀ S : Set (Set TopologyByExample.TychonoffCorkscrewBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_ccc
-- tychonoff-corkscrew-bernstein-space: countable-tightness = false
public theorem certc89b60bd69eae74a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_countablyTightSpace
-- tychonoff-corkscrew-bernstein-space: countably-metacompact = true
public theorem certb0bd5ab36f9b42bf : TopologyByExample.CountablyMetacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.countablyMetacompactSpace
-- tychonoff-corkscrew-bernstein-space: countably-paracompact = false
public theorem certa736df2d6cbdd677 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_countablyParacompactSpace
-- tychonoff-corkscrew-bernstein-space: functionally-hausdorff = false
public theorem certa55e5a3c190b9fa7 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_functionallyHausdorffSpace
-- tychonoff-corkscrew-bernstein-space: has-countable-dispersion-set = false
public theorem cert88bfbd290b810c77 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_hasCountableDispersionSet
-- tychonoff-corkscrew-bernstein-space: locally-connected = true
public theorem cert832a68f7deeaafe9 : LocallyConnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-corkscrew-bernstein-space: metacompact = false
public theorem certc1c8f239da74be05 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_metacompactSpace
-- tychonoff-corkscrew-bernstein-space: pseudocompact = false
public theorem cert91f83ad8b184329a : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_pseudocompactSpace
-- tychonoff-corkscrew-bernstein-space: regular = true
public theorem cert0456c5d155adbdb0 : RegularSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.regularSpace
-- tychonoff-corkscrew-bernstein-space: second-category = false
public theorem cert5dd909cffeba636c : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.TychonoffCorkscrewBernsteinSpace)) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_secondCategory
-- tychonoff-corkscrew-bernstein-space: sequentially-discrete = false
public theorem cert00af31a7742b0be4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_sequentiallyDiscreteSpace
-- tychonoff-corkscrew-bernstein-space: strongly-connected = false
public theorem cert3f709265f89cb715 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_stronglyConnectedSpace
-- tychonoff-corkscrew-bernstein-space: t2 = true
public theorem certd2034de1fa269ab8 : T2Space TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.t2Space
-- tychonoff-corkscrew-bernstein-space: totally-path-disconnected = true
public theorem certf022968898f148e5 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of tychonoff-corkscrew-bernstein-space
public theorem certea2026c6777af0df : Nonempty TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- Condition nontrivial of tychonoff-corkscrew-bernstein-space
public theorem cert18742febbf684063 : Nontrivial TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-cube-omega-one
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCubeOmegaOne.Space := inferInstance
-- Case 1 of tychonoff-cube-omega-one/cardinality-at-most-c: continuum-power-aleph-one → cardinality-at-most-c = true
public theorem certf4f1743221fdbbb1 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) :=
    TopologyByExample.TychonoffCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of tychonoff-cube-omega-one/cardinality-at-most-c: ~continuum-power-aleph-one → cardinality-at-most-c = false
public theorem certc6ac8b06b7bf0119 : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
-- tychonoff-cube-omega-one: compact = true
public theorem certb1cfc740ce99c138 : CompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.compactSpace
-- tychonoff-cube-omega-one: connected = true
public theorem certa7df33882434da48 : PreconnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.preconnectedSpace
-- Case 1 of tychonoff-cube-omega-one/contains-beta-nat: ch → contains-beta-nat = true
public theorem certe818f3b17baf9765 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.containsBetaNat_of_ch
-- Case 2 of tychonoff-cube-omega-one/contains-beta-nat: ~ch → contains-beta-nat = false
public theorem cert91c133e90e327c31 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch
-- tychonoff-cube-omega-one: dyadic = true
public theorem cert567789a538f817fd : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.dyadicSpace
-- tychonoff-cube-omega-one: has-countable-dispersion-set = false
public theorem cert47a98da0ddbf8251 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.MediumCluster10.tychonoffCubeOmegaOne_not_hasCountableDispersionSet
-- tychonoff-cube-omega-one: has-nontrivial-convergent-sequence = true
public theorem cert2872370146dc5a80 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.hasNontrivialConvergentSequence
-- tychonoff-cube-omega-one: locally-path-connected = true
public theorem cert55db7aab65f8bf57 : LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.MediumCluster10.tychonoffCubeOmegaOne_locallyPathConnectedSpace
-- tychonoff-cube-omega-one: metrizable = false
public theorem cert7fad444154ea8584 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_metrizableSpace
-- tychonoff-cube-omega-one: separable = true
public theorem certa3d2c548d26f4abd : TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.separableSpace
-- Case 1 of tychonoff-cube-omega-one/sequentially-compact: ~splitting-number-aleph-one → sequentially-compact = true
public theorem certd12713a5d9955041 : (¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) → (SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
-- Case 2 of tychonoff-cube-omega-one/sequentially-compact: splitting-number-aleph-one → sequentially-compact = false
public theorem cert5bc5859b7a68bf0c : (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) → (¬(SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
-- tychonoff-cube-omega-one: t2 = true
public theorem cert021bad79572a1289 : T2Space TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.t2Space
-- tychonoff-cube-omega-one: weight-at-most-c = true
public theorem certdf3dd12012734859 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.weightAtMostContinuum
-- tychonoff-cube-omega-one: countable-pi-character = false
public theorem cert0ced42c0ce40a65f : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_piCharacter))
-- tychonoff-cube-omega-one: gdelta-points = false
public theorem cert24dae9bc2e02307a : ¬(∀ x : TopologyByExample.TychonoffCubeOmegaOne.Space, IsGδ ({x} : Set TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- tychonoff-cube-omega-one: countable-spread = false
public theorem certe97a47ef5b4d9630 : ¬(TopologyByExample.CountableSpread TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_spread))
-- tychonoff-cube-omega-one: countable-tightness = false
public theorem cert9a4bfe0138b7fb5c : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_tightness))
-- tychonoff-cube-omega-one: cardinality-aleph-one = false
public theorem certd1689572a963057f : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.aleph 1) :=
    ne_of_gt ((Cardinal.cantor _).trans_eq TopologyByExample.Cardinals.Standard.tychonoffCubeOne_size.symm)
-- Condition nonempty of tychonoff-cube-omega-one
public theorem cert67bbd53a58e7cb32 : Nonempty TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.nonempty
-- Condition nontrivial of tychonoff-cube-omega-one
public theorem cert378ff26ad267c933 : Nontrivial TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.nontrivial
-- ultrafilter-attachment-punctured-fan-point
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCap.fanPoint := inferInstance
-- ultrafilter-attachment-punctured-fan-point: biconnected = true
public theorem certbb185e3ed8e4449c : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-point: cardinality-c = true
public theorem certd3929c9bc432d5b2 : Cardinal.mk TopologyByExample.UltrafilterCap.fanPoint = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.cardinality_c
-- ultrafilter-attachment-punctured-fan-point: countable-tightness = true
public theorem cert2dbdf4fb7cd29844 : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.countablyTightSpace
-- ultrafilter-attachment-punctured-fan-point: countably-metacompact = true
public theorem cert5973cd7358b52920 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.UltrafilterCap.countablyMetacompact_fan
-- ultrafilter-attachment-punctured-fan-point: has-countable-dispersion-set = true
public theorem cert2c56924c904e1229 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.hasCountableDispersionSet
-- ultrafilter-attachment-punctured-fan-point: has-dispersion-point = false
public theorem cert6146e953f4bb320a : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_hasDispersionPoint
-- ultrafilter-attachment-punctured-fan-point: kc-square = true
public theorem certa5fbaaf37564ef04 : TopologyByExample.KCSquare TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.KCSquareAttachments.fan_point
-- ultrafilter-attachment-punctured-fan-point: lindelof = true
public theorem cert513210b6b96cbec2 : LindelofSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.lindelofSpace
-- ultrafilter-attachment-punctured-fan-point: paracompact = false
public theorem cert01f2e6b433c668c3 : ¬(ParacompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.CompactParacompactProfiles.ultrafilterAttachmentPuncturedFanPoint_not_paracompactSpace
-- ultrafilter-attachment-punctured-fan-point: pseudocompact = false
public theorem certd64ee900c0590c83 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_pseudocompactSpace
-- ultrafilter-attachment-punctured-fan-point: second-category = true
public theorem certeb8a78d276e4888e : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.secondCategory
-- ultrafilter-attachment-punctured-fan-point: semiregular = false
public theorem cert543ac72373309daa : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_semiregularSpace
-- ultrafilter-attachment-punctured-fan-point: separable = true
public theorem cert5fc7597ee555343c : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.separableSpace
-- ultrafilter-attachment-punctured-fan-point: sequential = false
public theorem cert788ede272ef01722 : ¬(SequentialSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sequentialSpace
-- ultrafilter-attachment-punctured-fan-point: sequentially-discrete = false
public theorem cert8c997a81ee5229e3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sequentiallyDiscreteSpace
-- ultrafilter-attachment-punctured-fan-point: sigma-compact = false
public theorem cert782fffda9f28f9c9 : ¬(SigmaCompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sigmaCompactSpace
-- ultrafilter-attachment-punctured-fan-point: strongly-connected = false
public theorem cert08a63dfe96c409a3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_stronglyConnected_fan
-- ultrafilter-attachment-punctured-fan-point: t1 = true
public theorem certe0316ac1400d93bd : T1Space TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-point: t2 = false
public theorem cert27c610cd9d907b18 : ¬(T2Space TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_t2
-- Condition nonempty of ultrafilter-attachment-punctured-fan-point
public theorem cert30e92c26410b0c8f : Nonempty TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- Condition nontrivial of ultrafilter-attachment-punctured-fan-point
public theorem cert62d747f51cce1d1c : Nontrivial TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-discrete-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterDiscreteExtension := inferInstance
-- ultrafilter-discrete-extension: biconnected = true
public theorem certf047ccb7f43592d5 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
-- ultrafilter-discrete-extension: countable-dense-homogeneous = true
public theorem cert0a5a331907b257cd : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
-- ultrafilter-discrete-extension: has-countable-dispersion-set = true
public theorem certdfb6a788295cd32a : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.hasCountableDispersionSet
-- ultrafilter-discrete-extension: has-dispersion-point = false
public theorem cert88484d8bc66f14eb : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_hasDispersionPoint
-- ultrafilter-discrete-extension: homogeneous = true
public theorem cert5083ffcf7e73bb4c : TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
-- ultrafilter-discrete-extension: lindelof = false
public theorem cert9634e5ef55510a2f : ¬(LindelofSpace TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
-- ultrafilter-discrete-extension: locally-connected = true
public theorem certb57d912af63325cf : LocallyConnectedSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
-- ultrafilter-discrete-extension: separable = true
public theorem cert9f0dd823580f2cdc : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace
-- ultrafilter-discrete-extension: t1 = true
public theorem cert2a2d23f2dc3f9463 : T1Space TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.t1Space
-- ultrafilter-discrete-extension: t2 = false
public theorem cert82fe37da6f49f154 : ¬(T2Space TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_t2Space
-- ultrafilter-discrete-extension: countable-extent = false
public theorem certb8080d21dd6275fd : ¬(∀ s : Set TopologyByExample.UltrafilterDiscreteExtension, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.ultraDiscrete_extent))
-- ultrafilter-discrete-extension: countable-pi-character = false
public theorem certa768e60645966dd0 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterDiscreteExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraDiscrete_piCharacter))
-- ultrafilter-discrete-extension: gdelta-points = true
public theorem cert329fec75a339d4e3 : ∀ x : TopologyByExample.UltrafilterDiscreteExtension, IsGδ ({x} : Set TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraDiscrete_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- ultrafilter-discrete-extension: cardinality-aleph-one = true
public theorem certdb6cad903a505a66 : Cardinal.mk TopologyByExample.UltrafilterDiscreteExtension = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.ultraDiscrete_size
-- ultrafilter-discrete-extension: countable-tightness = true
public theorem cert44dfdeac5941f76c : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraDiscrete_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- ultrafilter-discrete-extension: weight-at-most-c = true
public theorem cert79390805f0c1d860 : TopologyByExample.WeightAtMostContinuum TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.ultraDiscrete_weight)
-- Condition nonempty of ultrafilter-discrete-extension
public theorem cert62b5b377e63b924d : Nonempty TopologyByExample.UltrafilterDiscreteExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-discrete-extension
public theorem cert431768b3f1270eee : Nontrivial TopologyByExample.UltrafilterDiscreteExtension :=
    inferInstance
-- uniform-cone-cocountable-reals
noncomputable example : TopologicalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) := inferInstance
-- uniform-cone-cocountable-reals: kc-square = true
public theorem cert8e199c17574106ad : TopologyByExample.KCSquare (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.CocountableReal.cone_kcSquare
-- uniform-cone-cocountable-reals: semiregular = false
public theorem certde9affcbc926f706 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_semiregularSpace
-- uniform-cone-cocountable-reals: sober = false
public theorem certb3c003d29ec81359 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_soberSpace
-- uniform-cone-cocountable-reals: t2 = false
public theorem certaee6228153c89310 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_t2Space
-- Condition nonempty of uniform-cone-cocountable-reals
public theorem certa67ece2615bdcc6b : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    inferInstance
-- Condition nontrivial of uniform-cone-cocountable-reals
public theorem cert28d3d2e7721405f1 : Nontrivial (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.UniformCone.nontrivial
-- van-mill-pol-costationary-factor
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) := inferInstance
-- van-mill-pol-costationary-factor: baire = true
public theorem cert1a81c8ddaecfd959 : BaireSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.CoreProductTransfers.vanMillPolCostationaryFactor_baire
-- van-mill-pol-costationary-factor: cardinality-c = true
public theorem cert89b4eba2e0da0fa1 : Cardinal.mk (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_cardinality_c
-- van-mill-pol-costationary-factor: completely-metrizable = false
public theorem certc11943f065ed76ad : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ)) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_not_completelyMetrizable
-- van-mill-pol-costationary-factor: countable-chain-condition = false
public theorem cert3cadaf71b705d0b5 : ¬(∀ S : Set (Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_not_ccc
-- van-mill-pol-costationary-factor: metrizable = true
public theorem cert0fdbf35ad3d64218 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_metrizable
-- van-mill-pol-costationary-factor: zero-dimensional = true
public theorem certa0133ad1e2acd2af : ZeroDimensionalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_zeroDimensional
-- Condition nonempty of van-mill-pol-costationary-factor
public theorem cert74ba22182a9e9174 : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.CoreProductTransfers.vanMillPolCostationaryFactor_nonempty

end TopologyByExample.Generated.ContentCheck.Spaces03
