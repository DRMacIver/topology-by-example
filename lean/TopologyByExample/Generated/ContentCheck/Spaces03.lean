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
public import TopologyByExample.Cardinals.FiniteProfileSigns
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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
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
public import TopologyByExample.Spaces.CocountableBouquet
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
public import TopologyByExample.Spaces.CutChain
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
public import TopologyByExample.Spaces.FixedPointPseudocircle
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
public import TopologyByExample.Spaces.LayerPsi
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
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofinitePairs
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
public import TopologyByExample.Theorems.FiniteHomotopyExamples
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
public import TopologyByExample.Theorems.LocalHomotopy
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
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCountsPlus
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SignSphereHomotopy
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
example : ¬(ExtremallyDisconnected (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
    TopologyByExample.AlexandroffDuplicate.not_extremallyDisconnected_cofiniteNat
-- Condition nonempty of alexandroff-duplicate-cofinite-naturals
example : Nonempty (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-cofinite-naturals
example : Nontrivial (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- attached-compact-dispersion-cantor
noncomputable example : TopologicalSpace TopologyByExample.AttachedCompactDispersionCantor := inferInstance
-- attached-compact-dispersion-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.AttachedCompactDispersionCantor = Cardinal.continuum :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_cardinal_eq
-- attached-compact-dispersion-cantor: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_coherentSpace
-- attached-compact-dispersion-cantor: compact = true
example : CompactSpace TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.compactSpace
-- attached-compact-dispersion-cantor: first-countable = true
example : FirstCountableTopology TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_firstCountableTopology
-- attached-compact-dispersion-cantor: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
-- attached-compact-dispersion-cantor: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_locallyCompactSpace
-- attached-compact-dispersion-cantor: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_isMeagre_univ
-- attached-compact-dispersion-cantor: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_semiregularSpace
-- attached-compact-dispersion-cantor: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_separableSpace
-- attached-compact-dispersion-cantor: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.MainClosures.attachedCompactDispersionCantor_not_sigmaLocallyFiniteBase
-- attached-compact-dispersion-cantor: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.AttachedCompactDispersionCantor.not_stronglyConnectedSpace
-- attached-compact-dispersion-cantor: t0 = true
example : T0Space TopologyByExample.AttachedCompactDispersionCantor :=
    TopologyByExample.AttachedCompactDispersionCantor.t0Space
-- attached-compact-dispersion-cantor: t1 = false
example : ¬(T1Space TopologyByExample.AttachedCompactDispersionCantor) :=
    TopologyByExample.AttachedCompactDispersionCantor.not_t1Space
-- Condition nonempty of attached-compact-dispersion-cantor
example : Nonempty TopologyByExample.AttachedCompactDispersionCantor :=
    inferInstance
-- Condition nontrivial of attached-compact-dispersion-cantor
example : Nontrivial TopologyByExample.AttachedCompactDispersionCantor :=
    inferInstance
-- balogh-dowker
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Space := inferInstance
-- balogh-dowker: cardinality-c = true
example : Cardinal.mk TopologyByExample.Balogh.Space = Cardinal.continuum :=
    TopologyByExample.MainClosures.baloghDowker_cardinal_eq
-- balogh-dowker: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Balogh.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.baloghDowker_not_ccc
-- balogh-dowker: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) :=
    TopologyByExample.Balogh.not_countablyMetacompactSpace
-- balogh-dowker: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: t2 = true
example : T2Space TopologyByExample.Balogh.Space :=
    inferInstance
-- balogh-dowker: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Balogh.Space :=
    inferInstance
-- Condition nonempty of balogh-dowker
example : Nonempty TopologyByExample.Balogh.Space :=
    inferInstance
-- Condition nontrivial of balogh-dowker
example : Nontrivial TopologyByExample.Balogh.Space :=
    inferInstance
-- beta-nat-identified-pair
noncomputable example : TopologicalSpace TopologyByExample.BetaNatIdentifiedPair.Space := inferInstance
-- beta-nat-identified-pair: compact = true
example : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.compactSpace
-- beta-nat-identified-pair: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
-- beta-nat-identified-pair: f-space = false
example : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
    TopologyByExample.BetaNatIdentifiedPair.not_fSpace
-- beta-nat-identified-pair: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) :=
    TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
-- beta-nat-identified-pair: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.separableSpace
-- beta-nat-identified-pair: t2 = true
example : T2Space TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.t2Space
-- beta-nat-identified-pair: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
-- Condition nonempty of beta-nat-identified-pair
example : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.nonempty_space
-- Condition nontrivial of beta-nat-identified-pair
example : Nontrivial TopologyByExample.BetaNatIdentifiedPair.Space :=
    TopologyByExample.BetaNatIdentifiedPair.nontrivial
-- ch-sequential-scattered-s
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) := inferInstance
-- ch-sequential-scattered-s: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.ChSequentialScatteredS.cardinalityAtMostContinuum required_pos_ch
-- ch-sequential-scattered-s: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.chSequentialScatteredS_cardinalityContinuum required_pos_ch
-- ch-sequential-scattered-s: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.compactSpace required_pos_ch
-- ch-sequential-scattered-s: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_completelyNormalSpace required_pos_ch
-- ch-sequential-scattered-s: frechet-urysohn = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FrechetUrysohnSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_frechetUrysohnSpace required_pos_ch
-- ch-sequential-scattered-s: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.hereditarilySeparableSpace required_pos_ch
-- ch-sequential-scattered-s: radial = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch)) :=
    TopologyByExample.ChSequentialScatteredS.not_radialSpace required_pos_ch
-- ch-sequential-scattered-s: scattered = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.scatteredSpace required_pos_ch
-- ch-sequential-scattered-s: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.separableSpace required_pos_ch
-- ch-sequential-scattered-s: sequential = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.sequentialSpace required_pos_ch
-- ch-sequential-scattered-s: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.t2Space required_pos_ch
-- ch-sequential-scattered-s: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.weightAtMostContinuum required_pos_ch
-- ch-sequential-scattered-s: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.zeroDimensionalSpace required_pos_ch
-- Condition nonempty of ch-sequential-scattered-s
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.nonempty required_pos_ch
-- Condition nontrivial of ch-sequential-scattered-s
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.ChSequentialScatteredS.Space required_pos_ch) :=
    TopologyByExample.ChSequentialScatteredS.nontrivial required_pos_ch
-- circle-doubled-sequence
noncomputable example : TopologicalSpace TopologyByExample.CircleDoubledSequence := inferInstance
-- circle-doubled-sequence: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.injectivelyPathConnectedSpace
-- circle-doubled-sequence: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.not_coherentSpace
-- circle-doubled-sequence: compact = true
example : CompactSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.compactSpace
-- circle-doubled-sequence: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.hasCountableDispersionSet
-- circle-doubled-sequence: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.CircleDoubledSequence.not_locallyInjectivelyPathConnectedSpace
-- circle-doubled-sequence: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.locallyCompactSpace
-- circle-doubled-sequence: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
-- circle-doubled-sequence: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.secondCategory
-- circle-doubled-sequence: second-countable = true
example : SecondCountableTopology TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.secondCountableTopology
-- circle-doubled-sequence: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.DispersionFedorchukMainClosures.CircleDoubledSequenceClosures.not_semiregularSpace
-- circle-doubled-sequence: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.CircleDoubledSequence.not_stronglyConnectedSpace
-- circle-doubled-sequence: t1 = true
example : T1Space TopologyByExample.CircleDoubledSequence :=
    TopologyByExample.CircleDoubledSequence.t1Space
-- circle-doubled-sequence: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CircleDoubledSequence) :=
    TopologyByExample.EmbeddedDoubleLimits.circleBase
-- Condition nonempty of circle-doubled-sequence
example : Nonempty TopologyByExample.CircleDoubledSequence :=
    inferInstance
-- Condition nontrivial of circle-doubled-sequence
example : Nontrivial TopologyByExample.CircleDoubledSequence :=
    inferInstance
-- closed-infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.ClosedInfiniteBroom := inferInstance
-- closed-infinite-broom: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.injectivelyPathConnectedSpace
-- closed-infinite-broom: compact = true
example : CompactSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.instCompactSpace
-- closed-infinite-broom: contractible = true
example : ContractibleSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
-- closed-infinite-broom: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.EuclideanEmbeddable.planar
-- closed-infinite-broom: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_embeddableInRealLine
-- closed-infinite-broom: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
-- closed-infinite-broom: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
-- closed-infinite-broom: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_hasCountableDispersionSet
-- closed-infinite-broom: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.CutMore.closedBroom
-- closed-infinite-broom: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
-- closed-infinite-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
-- closed-infinite-broom: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.metrizableSpace
-- closed-infinite-broom: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
-- Result closed-infinite-broom/one-segment: A connected set off the vertical axis lies on one segment
noncomputable example := @TopologyByExample.Broom.slope_eq_of_isPreconnected
assert_standard_axioms TopologyByExample.Broom.slope_eq_of_isPreconnected
-- Condition nonempty of closed-infinite-broom
example : Nonempty TopologyByExample.ClosedInfiniteBroom :=
    inferInstance
-- closed-long-ray-c-plus
noncomputable example : TopologicalSpace TopologyByExample.ClosedLongRayCPlus.Space := inferInstance
-- closed-long-ray-c-plus: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_card_le
-- closed-long-ray-c-plus: compact = true
example : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.compactSpace
-- closed-long-ray-c-plus: connected = true
example : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
-- closed-long-ray-c-plus: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
-- closed-long-ray-c-plus: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
-- closed-long-ray-c-plus: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_hasCountableDispersionSet
-- closed-long-ray-c-plus: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
-- closed-long-ray-c-plus: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder :=
    TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
-- closed-long-ray-c-plus: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_pathPreconnectedSpace
-- closed-long-ray-c-plus: t2 = true
example : T2Space TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.t2Space
-- closed-long-ray-c-plus: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_totallyPathDisconnectedSpace
-- closed-long-ray-c-plus: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) :=
    TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
-- closed-long-ray-c-plus: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
    not_le_of_gt ((Order.lt_succ _).trans_le (TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus.trans (TopologyByExample.Cardinals.cellularity_le_density _)))
-- closed-long-ray-c-plus: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus))
-- closed-long-ray-c-plus: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ClosedLongRayCPlus.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.piCharacter_closedLongRayCPlus))
-- closed-long-ray-c-plus: gdelta-points = false
example : ¬(∀ x : TopologyByExample.ClosedLongRayCPlus.Space, IsGδ ({x} : Set TopologyByExample.ClosedLongRayCPlus.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)) TopologyByExample.Cardinals.Standard.pseudocharacter_closedLongRayCPlus)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of closed-long-ray-c-plus
example : Nonempty TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.nonempty
-- Condition nontrivial of closed-long-ray-c-plus
example : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space :=
    TopologyByExample.ClosedLongRayCPlus.nontrivial
-- cocountable-bouquet
noncomputable example : TopologicalSpace TopologyByExample.CocountableBouquet.Space := inferInstance
-- cocountable-bouquet: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.CocountableBouquet.Space) :=
    TopologyByExample.CocountableBouquet.not_fg
-- cocountable-bouquet: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CocountableBouquet.Space) :=
    TopologyByExample.CocountableBouquet.not_fgHomology
-- cocountable-bouquet: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CocountableBouquet.Space) :=
    TopologyByExample.CocountableBouquet.not_sequence
-- cocountable-bouquet: p-space = true
example : TopologyByExample.PSpace TopologyByExample.CocountableBouquet.Space :=
    TopologyByExample.CocountableBouquet.pSpace
-- cocountable-bouquet: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.CocountableBouquet.Space :=
    TopologyByExample.CocountableBouquet.pathConnected
-- cocountable-bouquet: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.CocountableBouquet.Space)) :=
    TopologyByExample.CocountableBouquet.not_semiSimple
-- cocountable-bouquet: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CocountableBouquet.Space) :=
    TopologyByExample.CocountableBouquet.not_trivialFirstHomology
-- Result cocountable-bouquet/characters: Infinitely many characters of the fundamental group
noncomputable example := @TopologyByExample.CocountableBouquet.infinite_characters
assert_standard_axioms TopologyByExample.CocountableBouquet.infinite_characters
-- Condition nonempty of cocountable-bouquet
example : Nonempty TopologyByExample.CocountableBouquet.Space :=
    inferInstance
-- Condition nontrivial of cocountable-bouquet
example : Nontrivial TopologyByExample.CocountableBouquet.Space :=
    inferInstance
-- cofinite-real-chain
noncomputable example : TopologicalSpace TopologyByExample.CofiniteRealChain := inferInstance
-- cofinite-real-chain: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.injectivelyPathConnectedSpace
-- cofinite-real-chain: cardinality-c = true
example : Cardinal.mk TopologyByExample.CofiniteRealChain = Cardinal.continuum :=
    TopologyByExample.MainClosures.cofiniteRealChain_cardinal_eq
-- cofinite-real-chain: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_coherentSpace
-- cofinite-real-chain: compact = false
example : ¬(CompactSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.CofiniteRealChain.not_compactSpace
-- cofinite-real-chain: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_firstCountableTopology
-- cofinite-real-chain: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_frechetUrysohnSpace
-- cofinite-real-chain: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_hasCountableDispersionSet
-- cofinite-real-chain: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.locallyInjectivelyPathConnectedSpace
-- cofinite-real-chain: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyCompactSpace
-- cofinite-real-chain: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
-- cofinite-real-chain: paracompact = true
example : ParacompactSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.paracompactSpace
-- cofinite-real-chain: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteRealChain_not_isMeagre_univ
-- cofinite-real-chain: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MainClosures.cofiniteChain_not_semiregularSpace
-- cofinite-real-chain: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.MainClosures.cofiniteChain_separableSpace
-- cofinite-real-chain: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
-- cofinite-real-chain: t1 = true
example : T1Space TopologyByExample.CofiniteRealChain :=
    TopologyByExample.CofiniteRealChain.t1Space
-- cofinite-real-chain: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteRealChain) :=
    TopologyByExample.MultipleLimits.chain ℝ
-- Condition nonempty of cofinite-real-chain
example : Nonempty TopologyByExample.CofiniteRealChain :=
    inferInstance
-- Condition nontrivial of cofinite-real-chain
example : Nontrivial TopologyByExample.CofiniteRealChain :=
    inferInstance
-- coherent-fan
noncomputable example : TopologicalSpace TopologyByExample.CoherentFan := inferInstance
-- coherent-fan: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.MediumCluster3MainClosures.coherentFan_not_biconnectedSpace
-- coherent-fan: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instCoherentSpace
-- coherent-fan: compact = true
example : CompactSpace TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instCompactSpace
-- coherent-fan: countable = true
example : Countable TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.countable
-- coherent-fan: first-countable = true
example : FirstCountableTopology TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instFirstCountableTopology
-- coherent-fan: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CoherentFan :=
    TopologyByExample.MediumCluster3MainClosures.coherentFan_preirreducibleSpace
-- coherent-fan: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.CoherentFan.not_locallyCompactSpace
-- coherent-fan: t1 = true
example : T1Space TopologyByExample.CoherentFan :=
    TopologyByExample.CoherentFan.instT1Space
-- coherent-fan: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) :=
    TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
-- Condition nonempty of coherent-fan
example : Nonempty TopologyByExample.CoherentFan :=
    ⟨TopologyByExample.CoherentFan.q⟩
-- complete-q-branching-tree
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree := inferInstance
-- complete-q-branching-tree: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    inferInstance
-- complete-q-branching-tree: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_fpp
-- complete-q-branching-tree: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemSpacesMainClosures.completeQBranchingTree_hasCountableDispersionSet
-- complete-q-branching-tree: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemSpacesMainClosures.completeQBranchingTree_locallyPathConnected
-- complete-q-branching-tree: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_nowhereLocallyCompact
-- complete-q-branching-tree: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    inferInstance
-- complete-q-branching-tree: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree) :=
    TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact
-- Condition nonempty of complete-q-branching-tree
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact)
-- cone-lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.ConeLexicographicSquare := inferInstance
-- cone-lexicographic-square: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.injectivelyPathConnectedSpace
-- cone-lexicographic-square: cardinality-c = true
example : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
-- cone-lexicographic-square: compact = true
example : CompactSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instCompactSpace
-- cone-lexicographic-square: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
-- cone-lexicographic-square: corson-compact = false
example : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
-- cone-lexicographic-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
-- cone-lexicographic-square: first-countable = true
example : FirstCountableTopology TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
-- cone-lexicographic-square: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.coneLexicographicSquare_not_hasCountableDispersionSet
-- cone-lexicographic-square: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
-- cone-lexicographic-square: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
-- cone-lexicographic-square: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_separableSpace
-- cone-lexicographic-square: t2 = true
example : T2Space TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instT2Space
-- Result cone-lexicographic-square/apex-path-connected-neighbourhoods: The apex has a neighbourhood base of path connected sets
noncomputable example := @TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
-- Result cone-lexicographic-square/paths-avoiding-apex: Paths avoiding the apex keep their first coordinate
noncomputable example := @TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
-- Condition nonempty of cone-lexicographic-square
example : Nonempty TopologyByExample.ConeLexicographicSquare :=
    inferInstance
-- converging-sequence-non-hausdorff
noncomputable example : TopologicalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
-- converging-sequence-non-hausdorff: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.Alpha.convergingSequence
-- converging-sequence-non-hausdorff: compact = true
example : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- converging-sequence-non-hausdorff: countable = true
example : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.countable
-- converging-sequence-non-hausdorff: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.HomeoGroups.sequence_finiteOrbits
-- converging-sequence-non-hausdorff: first-countable = false
example : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
-- converging-sequence-non-hausdorff: frechet-urysohn = true
example : FrechetUrysohnSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.TailCleanup2MainClosures.convergingSequenceNonHausdorff_frechetUrysohnSpace
-- converging-sequence-non-hausdorff: kc-space = true
example : TopologyByExample.KCSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.kc
-- converging-sequence-non-hausdorff: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.LocallyHausdorffSpace.sequence
-- converging-sequence-non-hausdorff: scattered = true
example : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
-- converging-sequence-non-hausdorff: semiregular = true
example : TopologyByExample.SemiregularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace
-- converging-sequence-non-hausdorff: t1 = true
example : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
-- Result converging-sequence-non-hausdorff/neighbourhoods-of-infinity: The copies of $Y$ converge to $\infty$
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
-- Result converging-sequence-non-hausdorff/not-homeomorphic-to-opc-sequential-fan: Not homeomorphic to the one-point compactification of the sequential fan
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
-- Condition nonempty of converging-sequence-non-hausdorff
example : Nonempty (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- corkscrew-dispersion-tree
noncomputable example : TopologicalSpace TopologyByExample.CorkscrewDispersionTreeUnit := inferInstance
-- corkscrew-dispersion-tree: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.cardinal_le_two_pow_continuum
-- Case 1 of corkscrew-dispersion-tree/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 2 of corkscrew-dispersion-tree/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 1 of corkscrew-dispersion-tree/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- Case 2 of corkscrew-dispersion-tree/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CorkscrewDispersionTreeUnit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality
-- corkscrew-dispersion-tree: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CorkscrewDispersionTreeUnit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_ccc
-- corkscrew-dispersion-tree: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_countablyTightSpace
-- corkscrew-dispersion-tree: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.countablyMetacompactSpace
-- corkscrew-dispersion-tree: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_countablyParacompactSpace
-- corkscrew-dispersion-tree: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.hasDispersionPoint
-- corkscrew-dispersion-tree: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_metacompactSpace
-- corkscrew-dispersion-tree: regular = true
example : RegularSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.regularSpace
-- corkscrew-dispersion-tree: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CorkscrewDispersionTreeUnit)) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_secondCategory
-- corkscrew-dispersion-tree: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.MediumCluster7MainClosures.CorkscrewDispersionTreeUnit.not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.stronglyConnectedSpace
-- corkscrew-dispersion-tree: subsingleton = false
example : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeUnit) :=
    TopologyByExample.CorkscrewDispersionTreeUnit.not_subsingleton
-- corkscrew-dispersion-tree: t1 = true
example : T1Space TopologyByExample.CorkscrewDispersionTreeUnit :=
    TopologyByExample.CorkscrewDispersionTreeUnit.t1Space
-- Condition nonempty of corkscrew-dispersion-tree
example : Nonempty TopologyByExample.CorkscrewDispersionTreeUnit :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree
example : Nontrivial TopologyByExample.CorkscrewDispersionTreeUnit :=
    inferInstance
-- countable-power-novak-cofinite-extension
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) := inferInstance
-- countable-power-novak-cofinite-extension: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    TopologyByExample.CorePowerTransfers.not_countablyMetacompactSpace_pi_nat_novakCofiniteExtension
-- countable-power-novak-cofinite-extension: cardinality-2-to-c = true
example : Cardinal.mk (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofinitePower_size
-- countable-power-novak-cofinite-extension: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofinitePower_weight)
-- countable-power-novak-cofinite-extension: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_spread))
-- countable-power-novak-cofinite-extension: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_tightness))
-- countable-power-novak-cofinite-extension: gdelta-points = false
example : ¬(∀ x : (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space), IsGδ ({x} : Set (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-novak-cofinite-extension: lindelof = false
example : ¬(LindelofSpace (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_lindelofDegree))
-- countable-power-novak-cofinite-extension: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinitePower_piCharacter))
-- Condition nonempty of countable-power-novak-cofinite-extension
example : Nonempty (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    inferInstance
-- countable-power-pseudo-arc
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
-- countable-power-pseudo-arc: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
-- Condition nonempty of countable-power-pseudo-arc
example : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
    inferInstance
-- double-pointed-reals
noncomputable example : TopologicalSpace (ℝ × WithTopology Bool ⊤) := inferInstance
-- double-pointed-reals: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.injectivelyPathConnectedSpace_real_prod_indiscrete
-- double-pointed-reals: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_real_prod_indiscrete
-- doubled-baire-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.DoubledBaireMillerSet := inferInstance
-- doubled-baire-miller-set: baire = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.baireSpace required_pos_ch
-- doubled-baire-miller-set: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.biconnectedSpace required_pos_ch
-- doubled-baire-miller-set: countable-dense-homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_countableDenseHomogeneousSpace required_pos_ch
-- doubled-baire-miller-set: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.hasCountableDispersionSet required_pos_ch
-- doubled-baire-miller-set: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_hasDispersionPoint required_pos_ch
-- doubled-baire-miller-set: homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_homogeneousSpace required_pos_ch
-- doubled-baire-miller-set: locally-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_locallyConnectedSpace required_pos_ch
-- doubled-baire-miller-set: paracompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.paracompactSpace required_pos_ch
-- doubled-baire-miller-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.secondCountableTopology required_pos_ch
-- doubled-baire-miller-set: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_sigmaCompactSpace required_pos_ch
-- doubled-baire-miller-set: t1 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T1Space TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.t1Space required_pos_ch
-- doubled-baire-miller-set: t2 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(T2Space TopologyByExample.DoubledBaireMillerSet) :=
    TopologyByExample.DoubledBaireMillerSet.not_t2Space required_pos_ch
-- Condition nonempty of doubled-baire-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.nonempty required_pos_ch
-- Condition nontrivial of doubled-baire-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.DoubledBaireMillerSet :=
    TopologyByExample.DoubledBaireMillerSet.nontrivial required_pos_ch
-- fedorchuk-parovicenko-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) := inferInstance
-- fedorchuk-parovicenko-zd: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukParovicenkoZd.not_cardinalityAtMostContinuum
-- fedorchuk-parovicenko-zd: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.compactSpace
-- fedorchuk-parovicenko-zd: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_completelyNormalSpace
-- fedorchuk-parovicenko-zd: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_containsBetaNat
-- fedorchuk-parovicenko-zd: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.countablyTightSpace
-- fedorchuk-parovicenko-zd: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_hasNontrivialConvergentSequence
-- fedorchuk-parovicenko-zd: hereditarily-separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoZd.not_hereditarilySeparableSpace
-- fedorchuk-parovicenko-zd: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.separableSpace
-- fedorchuk-parovicenko-zd: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.t2Space
-- fedorchuk-parovicenko-zd: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.weightAtMostContinuum
-- fedorchuk-parovicenko-zd: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-parovicenko-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.nonempty
-- Condition nontrivial of fedorchuk-parovicenko-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoZd.nontrivial
-- fence-fan
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FenceFan.Space := inferInstance
-- fence-fan: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_compactSpace
-- fence-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Spaces.FenceFan.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.FenceFan.not_countableChainCondition
-- fence-fan: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_countablyCompactSpace
-- fence-fan: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.Spaces.FenceFan.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Spaces.FenceFan.not_limitPointCompact
-- fence-fan: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_lindelofSpace
-- fence-fan: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_locallyRelativelyCompactSpace
-- fence-fan: paracompact = true
example : ParacompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    TopologyByExample.Spaces.FenceFan.paracompactSpace
-- fence-fan: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.FenceFan.Space :=
    TopologyByExample.Spaces.FenceFan.pseudocompactSpace
-- fence-fan: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_secondCountableTopology
-- fence-fan: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_seqCompactSpace
-- fence-fan: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_sigmaCompactSpace
-- fence-fan: sigma-locally-finite-base = true
example : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.FenceFan.Space :=
    inferInstance
-- fence-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_weaklyLocallyCompactSpace
-- fence-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.FenceFan.Space) :=
    TopologyByExample.Spaces.FenceFan.not_weightAtMostContinuum
-- filippov-disk
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.FilippovDisk required_pos_ch) := inferInstance
-- filippov-disk: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.compactSpace required_pos_ch
-- filippov-disk: connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.preconnectedSpace required_pos_ch
-- filippov-disk: has-countable-dispersion-set = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FilippovDisk required_pos_ch)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.filippovDisk_not_hasCountableDispersionSet required_pos_ch
-- filippov-disk: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.CompactHausdorff.filippovDisk_hereditarilySeparable required_pos_ch
-- filippov-disk: linearly-orderable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∃ o : LinearOrder (TopologyByExample.FilippovDisk required_pos_ch), @OrderTopology (TopologyByExample.FilippovDisk required_pos_ch) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.filippovDisk_not_linearlyOrderable required_pos_ch
-- filippov-disk: locally-path-connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : LocallyPathConnectedSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.locallyPathConnectedSpace required_pos_ch
-- filippov-disk: metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FilippovDisk required_pos_ch)) :=
    TopologyByExample.FilippovDisk.not_metrizableSpace required_pos_ch
-- filippov-disk: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.perfectlyNormalSpace required_pos_ch
-- filippov-disk: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.t2Space required_pos_ch
-- Condition nonempty of filippov-disk
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.nonempty required_pos_ch
-- Condition nontrivial of filippov-disk
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.FilippovDisk required_pos_ch) :=
    TopologyByExample.FilippovDisk.nontrivial required_pos_ch
-- finite-presentation-22851dff
noncomputable example : TopologicalSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space := inferInstance
-- finite-presentation-22851dff: acyclic = true
example : TopologyByExample.AcyclicSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_acyclic
-- finite-presentation-22851dff: finite = true
example : Finite TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    inferInstance
-- finite-presentation-22851dff: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_pathPreconnectedSpace
-- finite-presentation-22851dff: t0 = true
example : T0Space TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    inferInstance
-- finite-presentation-22851dff: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space :=
    by rw [TopologyByExample.Cardinals.Sizes.finitePresentation]; norm_num
-- finite-support-extension-single-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.SingleFilter := inferInstance
-- finite-support-extension-single-ultrafilter: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.anticompactSpace
-- finite-support-extension-single-ultrafilter: countable = true
example : Countable TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- finite-support-extension-single-ultrafilter: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportExtension.SingleFilter) :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.not_locallyConnectedSpace
-- finite-support-extension-single-ultrafilter: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    TopologyByExample.FiniteSupportExtension.SingleFilter.scatteredSpace
-- finite-support-extension-single-ultrafilter: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- Condition nonempty of finite-support-extension-single-ultrafilter
example : Nonempty TopologyByExample.FiniteSupportExtension.SingleFilter :=
    inferInstance
-- Condition nontrivial of finite-support-extension-single-ultrafilter
example : Nontrivial TopologyByExample.FiniteSupportExtension.SingleFilter :=
    ⟨⟨TopologyByExample.FiniteSupportExtension.vertex ∅, TopologyByExample.FiniteSupportExtension.vertex {TopologyByExample.SingleUltrafilter.point (Filter.hyperfilter ℕ)}, by simp⟩⟩
-- fraga-rodrigues-countably-compact-group
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup := inferInstance
-- fraga-rodrigues-countably-compact-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_admitsTopologicalGroupStructure
-- fraga-rodrigues-countably-compact-group: cardinality-c = true
example : Cardinal.mk TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup = Cardinal.continuum :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_card_eq_continuum
-- fraga-rodrigues-countably-compact-group: countably-compact = true
example : CountablyCompactSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_countablyCompactSpace
-- fraga-rodrigues-countably-compact-group: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_not_hasNontrivialConvergentSequence
-- fraga-rodrigues-countably-compact-group: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_not_omegaBounded
-- fraga-rodrigues-countably-compact-group: t2 = true
example : T2Space TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.group_t2Space
-- Condition nonempty of fraga-rodrigues-countably-compact-group
example : Nonempty TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    inferInstance
-- Condition nontrivial of fraga-rodrigues-countably-compact-group
example : Nontrivial TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup :=
    inferInstance
-- franklin-rajagopalan-plus-compactification
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- franklin-rajagopalan-plus-compactification: cardinality-c = true
example : Cardinal.mk (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) = Cardinal.continuum :=
    TopologyByExample.TowerCardinalityCases.plusCompactification
-- incidence-chain-without-ends
noncomputable example : TopologicalSpace TopologyByExample.CutChain.Core := inferInstance
-- incidence-chain-without-ends: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CutChain.Core) :=
    TopologyByExample.CutChain.not_finite_dimensional
-- incidence-chain-without-ends: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CutChain.Core :=
    TopologyByExample.CutChain.zero
-- Result incidence-chain-without-ends/forced-intersection: Finite covers with forced intersection
noncomputable example := @TopologyByExample.CutChain.forced
assert_standard_axioms TopologyByExample.CutChain.forced
-- Condition nonempty of incidence-chain-without-ends
example : Nonempty TopologyByExample.CutChain.Core :=
    inferInstance
-- Condition nontrivial of incidence-chain-without-ends
example : Nontrivial TopologyByExample.CutChain.Core :=
    inferInstance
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
example : ¬(TopologyByExample.BiconnectedSpace (WithTopology (ℕ) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_naturals_not_biconnected
-- indiscrete-naturals: countable = true
example : Countable (WithTopology (ℕ) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (ℕ)
-- indiscrete-naturals: finite = false
example : ¬(Finite (WithTopology (ℕ) ⊤)) :=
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
example : ¬(3 ≤ Cardinal.mk (WithTopology Bool ⊤)) :=
    TopologyByExample.SmallCardinalities.not_three TopologyByExample.SmallCardinalities.pair
-- indiscrete-pair: countable = true
example : Countable (WithTopology Bool ⊤) :=
    inferInstance
-- indiscrete-pair: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
-- indiscrete-pair: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace (WithTopology Bool ⊤) :=
    TopologyByExample.ForbiddenTriples.indiscrete_pair_uniquelyHomogeneous
-- indiscrete-power-set-reals
noncomputable example : TopologicalSpace (WithTopology (Set ℝ) ⊤) := inferInstance
-- member indiscrete-power-set-reals of indiscrete-spaces: hypothesis nontrivial; witness X := WithTopology (Set ℝ) ⊤
noncomputable example : TopologicalSpace (WithTopology (Set ℝ) ⊤) := inferInstance
noncomputable example : IndiscreteTopology (WithTopology (Set ℝ) ⊤) := inferInstance
example : Nontrivial (WithTopology (Set ℝ) ⊤) :=
    TopologyByExample.HasCofiniteTopology.indiscrete_nontrivial
-- indiscrete-power-set-reals: compact = true, from indiscrete-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    CompactSpace X := by
  exact inferInstance
-- indiscrete-power-set-reals: indiscrete = true, from indiscrete-spaces/indiscrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    IndiscreteTopology X := by
  exact inferInstance
-- indiscrete-power-set-reals: nonempty = true, from indiscrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- indiscrete-power-set-reals: subsingleton = false, from indiscrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- indiscrete-power-set-reals: second-countable = true, from indiscrete-spaces/second-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [h_nontrivial : Nontrivial X] :
    SecondCountableTopology X := by
  exact inferInstance
-- indiscrete-power-set-reals: cardinality-2-to-c = true
example : Cardinal.mk (WithTopology (Set ℝ) ⊤) = 2 ^ Cardinal.continuum :=
    TopologyByExample.HasCofiniteTopology.indiscrete_card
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
example : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_arc
-- indiscrete-reals: cardinality-c = true
example : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum :=
    TopologyByExample.IndiscreteCardinality.real_continuum
-- indiscrete-reals: countable = false
example : ¬(Countable (WithTopology (ℝ) ⊤)) :=
    TopologyByExample.IndiscreteCardinality.real_not_countable
-- indiscrete-reals: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)) :=
    TopologyByExample.FamilyMainClosures.indiscreteReals_not_hasCountableDispersionSet
-- indiscrete-reals: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local
-- indiscrete-reals: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.indiscreteReals_vectorTopology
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
example : ¬(Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) ≤ 2 ^ Cardinal.continuum) :=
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
example : ¬(4 ≤ Cardinal.mk (WithTopology (Fin 3) ⊤)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.triple)
-- indiscrete-three: at-least-three-points = true
example : 3 ≤ Cardinal.mk (WithTopology (Fin 3) ⊤) :=
    (TopologyByExample.SmallCardinalities.triple).ge
-- indiscrete-three: biconnected = true
example : TopologyByExample.BiconnectedSpace (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_three_biconnected
-- indiscrete-three: countable = true
example : Countable (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (Fin 3)
-- indiscrete-three: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint (WithTopology (Fin 3) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_three_not_dispersion
-- interlaced-intervals
noncomputable example : TopologicalSpace TopologyByExample.PolishInterlace.Space := inferInstance
-- interlaced-intervals: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.completelyMetrizable
-- interlaced-intervals: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.embeddableInRealLine
-- interlaced-intervals: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_hasIsolatedPoint
-- interlaced-intervals: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_nowhereLocallyCompact
-- interlaced-intervals: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.sigmaCompact
-- interlaced-intervals: totally-disconnected = false
example : ¬(TotallyDisconnectedSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_totallyDisconnected
-- interlaced-intervals: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.PolishInterlace.Space) :=
    TopologyByExample.PolishInterlace.not_weaklyLocallyCompact
-- Condition nonempty of interlaced-intervals
example : Nonempty TopologyByExample.PolishInterlace.Space :=
    TopologyByExample.PolishInterlace.nonempty
-- irrational-slope
noncomputable example : TopologicalSpace TopologyByExample.IrrationalSlope := inferInstance
-- irrational-slope: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_biconnected
-- irrational-slope: connected = true
example : PreconnectedSpace TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.many_endomorphisms
-- irrational-slope: countable = true
example : Countable TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: first-countable = true
example : FirstCountableTopology TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.IrrationalSlope) :=
    TopologyByExample.CutMore.irrational
-- irrational-slope: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_hasIsolatedPoint
-- irrational-slope: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_homeomorphismFixedPointProperty
-- irrational-slope: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.IrrationalSlope :=
    TopologyByExample.IrrationalSlope.homogeneous
-- irrational-slope: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_locallyConnectedSpace
-- irrational-slope: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrrationalSlope :=
    TopologyByExample.LocalMore.irrational
-- irrational-slope: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_semiregularSpace
-- irrational-slope: t2 = true
example : T2Space TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: urysohn = false
example : ¬(T25Space TopologyByExample.IrrationalSlope) :=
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
example : Nonempty TopologyByExample.IrrationalSlope :=
    inferInstance
-- knaster-deleted-corkscrew-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterDeletedCorkscrewBouquet := inferInstance
-- knaster-deleted-corkscrew-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-deleted-corkscrew-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterDeletedCorkscrewBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.deleted_cork_card
-- knaster-deleted-corkscrew-bouquet: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.not_completelyRegularSpace
-- knaster-deleted-corkscrew-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterDeletedCorkscrewBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.deleted_cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-deleted-corkscrew-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.BouquetClassical.deleted_cork_bouquet_dim
-- knaster-deleted-corkscrew-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterDeletedCorkscrewBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.deleted_cork_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-deleted-corkscrew-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.deleted_cork_not_tight
-- knaster-deleted-corkscrew-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.countablyMetacompactSpace
-- knaster-deleted-corkscrew-bouquet: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_countablyParacompactSpace
-- knaster-deleted-corkscrew-bouquet: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.functionallyHausdorffSpace
-- knaster-deleted-corkscrew-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.hasDispersionPoint
-- knaster-deleted-corkscrew-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-deleted-corkscrew-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_metacompactSpace
-- knaster-deleted-corkscrew-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_pseudocompactSpace
-- knaster-deleted-corkscrew-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.BouquetClassical.deleted_cork_not_radial
-- knaster-deleted-corkscrew-bouquet: regular = true
example : RegularSpace TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    TopologyByExample.KnasterDeletedCorkscrewBouquet.regularSpace
-- knaster-deleted-corkscrew-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.secondCategory
-- knaster-deleted-corkscrew-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedCorkscrewBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedCorkscrewBouquet.not_sequentiallyDiscreteSpace
-- Condition nonempty of knaster-deleted-corkscrew-bouquet
example : Nonempty TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    inferInstance
-- Condition nontrivial of knaster-deleted-corkscrew-bouquet
example : Nontrivial TopologyByExample.KnasterDeletedCorkscrewBouquet :=
    inferInstance
-- knaster-rudin-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterRudinBouquet := inferInstance
-- knaster-rudin-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- Case 1 of knaster-rudin-bouquet/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ 2 ^ Cardinal.continuum) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of knaster-rudin-bouquet/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ 2 ^ Cardinal.continuum)) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of knaster-rudin-bouquet/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le
-- Case 2 of knaster-rudin-bouquet/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum)) :=
    by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le
-- knaster-rudin-bouquet: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.RudinDowker.continuum_le_cardinal
-- knaster-rudin-bouquet: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
-- knaster-rudin-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterRudinBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.rudin_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-rudin-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-rudin-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.BouquetClassical.rudin_not_tight
-- knaster-rudin-bouquet: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
-- knaster-rudin-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
-- knaster-rudin-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-rudin-bouquet: normal = true
example : NormalSpace TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.normalSpace
-- knaster-rudin-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.BouquetClassical.rudin_not_radial
-- knaster-rudin-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.MediumCluster10.knasterRudinBouquet_not_isMeagre_univ
-- knaster-rudin-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterRudinBouquet) :=
    TopologyByExample.MediumCluster10.knasterRudinBouquet_not_sequentiallyDiscreteSpace
-- knaster-rudin-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterRudinBouquet :=
    TopologyByExample.KnasterRudinBouquet.t2Space
-- Condition nonempty of knaster-rudin-bouquet
example : Nonempty TopologyByExample.KnasterRudinBouquet :=
    inferInstance
-- Condition nontrivial of knaster-rudin-bouquet
example : Nontrivial TopologyByExample.KnasterRudinBouquet :=
    inferInstance
-- kunen-ch-corson-compactum
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-compactum: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorson.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorson_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-compactum: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.compactSpace
-- kunen-ch-corson-compactum: connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.KunenChCorson.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorson.not_preconnectedSpace
-- kunen-ch-corson-compactum: corson-compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.corsonCompactSpace
-- kunen-ch-corson-compactum: hereditarily-paracompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.hereditarilyParacompactSpace
-- kunen-ch-corson-compactum: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.perfectlyNormalSpace
-- kunen-ch-corson-compactum: separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorson.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorson.not_separableSpace
-- kunen-ch-corson-compactum: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.t2Space
-- kunen-ch-corson-compactum: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-compactum
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.nonempty
-- Condition nontrivial of kunen-ch-corson-compactum
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorson.Space required_pos_ch) :=
    TopologyByExample.KunenChCorson.nontrivial
-- layer-psi
noncomputable example : TopologicalSpace TopologyByExample.LayerPsi.Space := inferInstance
-- layer-psi: compact-open-basis = true
example : PrespectralSpace TopologyByExample.LayerPsi.Space :=
    inferInstance
-- layer-psi: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.LayerPsi.Space :=
    TopologyByExample.LayerPsi.finite_rank
-- layer-psi: first-countable = true
example : FirstCountableTopology TopologyByExample.LayerPsi.Space :=
    inferInstance
-- layer-psi: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.LayerPsi.Space :=
    inferInstance
-- layer-psi: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.LayerPsi.Space :=
    inferInstance
-- layer-psi: strongly-zero-dimensional = false
example : ¬(TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.LayerPsi.Space) :=
    TopologyByExample.LayerPsi.not_strong
-- layer-psi: t2 = true
example : T2Space TopologyByExample.LayerPsi.Space :=
    inferInstance
-- layer-psi: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.LayerPsi.Space :=
    inferInstance
-- Result layer-psi/adjacent-pairs: Oppositely coloured pairs with a common limiting height
noncomputable example := @TopologyByExample.LayerPsi.track_exists
assert_standard_axioms TopologyByExample.LayerPsi.track_exists
-- Result layer-psi/almost-disjoint: Almost disjointness of the chosen sets
noncomputable example := @TopologyByExample.LayerPsi.almost_disjoint
assert_standard_axioms TopologyByExample.LayerPsi.almost_disjoint
-- Result layer-psi/height: Continuous extension of height
noncomputable example := @TopologyByExample.LayerPsi.continuous_height
assert_standard_axioms TopologyByExample.LayerPsi.continuous_height
-- Condition nonempty of layer-psi
example : Nonempty TopologyByExample.LayerPsi.Space :=
    inferInstance
-- Condition nontrivial of layer-psi
example : Nontrivial TopologyByExample.LayerPsi.Space :=
    inferInstance
-- left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LeftRay := inferInstance
-- left-ray-omega-one: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.1
-- left-ray-omega-one: artinian = true
example : TopologyByExample.ArtinianSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.artinian
-- left-ray-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.LeftRay = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.leftRay
-- left-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.LeftRay ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.leftRay
-- left-ray-omega-one: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.LeftRay ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.leftRay
-- Case 1 of left-ray-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 2 of left-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 1 of left-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.leftRay
-- Case 2 of left-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay
-- left-ray-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.LeftRay :=
    TopologyByExample.TailCleanupMainClosures.leftRay_coherentSpace
-- left-ray-omega-one: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instCompletelyNormalSpace
-- left-ray-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instFirstCountableTopology
-- left-ray-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LeftRay) :=
    TopologyByExample.leftRay_not_hasCountableDispersionSet
-- left-ray-omega-one: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.preirreducibleSpace
-- left-ray-omega-one: lindelof = false
example : ¬(LindelofSpace TopologyByExample.LeftRay) :=
    TopologyByExample.LeftRay.not_lindelofSpace
-- left-ray-omega-one: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.2
-- left-ray-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.TailCleanupMainClosures.leftRay_locallyCompactSpace
-- left-ray-omega-one: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.locallyCountable
-- left-ray-omega-one: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instLocallyPathConnectedSpace
-- left-ray-omega-one: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instPathPreconnectedSpace
-- left-ray-omega-one: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.LeftRay :=
    TopologyByExample.leftRayOmegaOne_rigidSpace
-- left-ray-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.scatteredSpace
-- left-ray-omega-one: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instSeparableSpace
-- left-ray-omega-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instSeqCompactSpace
-- left-ray-omega-one: t0 = true
example : T0Space TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instT0Space
-- left-ray-omega-one: t1 = false
example : ¬(T1Space TopologyByExample.LeftRay) :=
    TopologyByExample.LeftRay.not_t1Space
-- left-ray-omega-one: toronto = true
example : TopologyByExample.TorontoSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.toronto
-- left-ray-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LeftRay :=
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
example : Nonempty TopologyByExample.LeftRay :=
    ⟨(⊥ : TopologyByExample.LeftRay)⟩
-- lexicographic-cube-kappa
noncomputable example : TopologicalSpace TopologyByExample.LexicographicCubeKappa.Space := inferInstance
-- lexicographic-cube-kappa: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) :=
    TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
-- lexicographic-cube-kappa: compact = true
example : CompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.compactSpace
-- lexicographic-cube-kappa: connected = false
example : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) :=
    TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
-- lexicographic-cube-kappa: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
-- lexicographic-cube-kappa: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder :=
    TopologyByExample.LexicographicCubeKappa.linearlyOrderable
-- lexicographic-cube-kappa: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) :=
    TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
-- lexicographic-cube-kappa: t2 = true
example : T2Space TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.t2Space
-- lexicographic-cube-kappa: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
-- lexicographic-cube-kappa: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
-- Condition nonempty of lexicographic-cube-kappa
example : Nonempty TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.nonempty
-- Condition nontrivial of lexicographic-cube-kappa
example : Nontrivial TopologyByExample.LexicographicCubeKappa.Space :=
    TopologyByExample.LexicographicCubeKappa.nontrivial
-- lexicographic-dowker-cone
noncomputable example : TopologicalSpace TopologyByExample.LexicographicDowkerCone := inferInstance
-- Case 1 of lexicographic-dowker-cone/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.LexicographicDowkerCone.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of lexicographic-dowker-cone/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.LexicographicDowkerCone.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of lexicographic-dowker-cone/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) :=
    TopologyByExample.LexicographicDowkerCone.cardinalityContinuum_of_alephOmega_le
-- Case 2 of lexicographic-dowker-cone/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum)) :=
    TopologyByExample.LexicographicDowkerCone.not_cardinalityContinuum_of_not_alephOmega_le
-- Result lexicographic-dowker-cone/cardinality: Same cardinality as Rudin’s space
noncomputable example := @TopologyByExample.LexicographicDowkerCone.cardinality
assert_standard_axioms TopologyByExample.LexicographicDowkerCone.cardinality
-- Condition nonempty of lexicographic-dowker-cone
example : Nonempty TopologyByExample.LexicographicDowkerCone :=
    inferInstance
-- Condition nontrivial of lexicographic-dowker-cone
example : Nontrivial TopologyByExample.LexicographicDowkerCone :=
    inferInstance
-- lexicographic-hilbert-cube
noncomputable example : TopologicalSpace TopologyByExample.LexicographicHilbertCube := inferInstance
-- lexicographic-hilbert-cube: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum :=
    TopologyByExample.LexicographicHilbertCube.cardinality_continuum
-- lexicographic-hilbert-cube: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.LexicographicHilbertCube.completeLinearOrder
-- lexicographic-hilbert-cube: connected = true
example : PreconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
-- lexicographic-hilbert-cube: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
-- lexicographic-hilbert-cube: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.CozeroMore.not_lex_cube
-- lexicographic-hilbert-cube: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
-- lexicographic-hilbert-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicHilbertCube_not_hasCountableDispersionSet
-- lexicographic-hilbert-cube: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
-- lexicographic-hilbert-cube: proximal = false
example : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicHilbertCube) :=
    TopologyByExample.ProximalSpace.not_lex_cube
-- lexicographic-hilbert-cube: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
-- Condition nonempty of lexicographic-hilbert-cube
example : Nonempty TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- Condition nontrivial of lexicographic-hilbert-cube
example : Nontrivial TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- list-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.ListDispersion.Space := inferInstance
-- list-dispersion-space: countable = true
example : Countable TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_countablyParacompactSpace
-- list-dispersion-space: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_fixedPointProperty
-- list-dispersion-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: second-countable = true
example : SecondCountableTopology TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: t1 = true
example : T1Space TopologyByExample.ListDispersion.Space :=
    inferInstance
-- list-dispersion-space: t2 = false
example : ¬(T2Space TopologyByExample.ListDispersion.Space) :=
    TopologyByExample.ListDispersion.not_t2Space
-- Condition nonempty of list-dispersion-space
example : Nonempty TopologyByExample.ListDispersion.Space :=
    inferInstance
-- Condition nontrivial of list-dispersion-space
example : Nontrivial TopologyByExample.ListDispersion.Space :=
    inferInstance
-- mrowka-qset-compact
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- mrowka-qset-compact: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.MrowkaQSetCompact.cardinalityAtMostContinuum
-- mrowka-qset-compact: cardinality-less-than-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.mrowkaQSetCompact_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
-- mrowka-qset-compact: compact = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instCompactSpace
-- mrowka-qset-compact: completely-normal = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instCompletelyNormalSpace
-- mrowka-qset-compact: first-countable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(FirstCountableTopology (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_firstCountableTopology
-- mrowka-qset-compact: frechet-urysohn = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FrechetUrysohnSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instFrechetUrysohnSpace
-- mrowka-qset-compact: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_hereditarilyParacompactSpace
-- mrowka-qset-compact: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_hereditarilySeparableSpace
-- mrowka-qset-compact: perfectly-normal = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(PerfectlyNormalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.MrowkaQSetCompact.not_perfectlyNormalSpace
-- mrowka-qset-compact: scattered = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.ScatteredSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instScatteredSpace
-- mrowka-qset-compact: separable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instSeparableSpace
-- mrowka-qset-compact: t2 = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instT2Space
-- mrowka-qset-compact: weight-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instWeightAtMostContinuum
-- mrowka-qset-compact: zero-dimensional = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.instZeroDimensionalSpace
-- Condition nonempty of mrowka-qset-compact
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.nonempty
-- Condition nontrivial of mrowka-qset-compact
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.MrowkaQSetCompact.nontrivial
-- nat-upper-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) := inferInstance
-- nat-upper-closed-extension: scott = false
example : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) :=
    TopologyByExample.natUpperClosedExt_not_scottTopologySpace
-- non-coherent-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
-- non-coherent-alexandrov: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
-- non-coherent-alexandrov: compact = true
example : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: countable = true
example : Countable TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: d-space = true
example : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.nonCoherentAlexandrovSpace_not_extremallyDisconnected
-- non-coherent-alexandrov: finite = false
example : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_finite
-- non-coherent-alexandrov: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.NonCoherentAlexandrovSpace.hasIsolatedPoint
-- non-coherent-alexandrov: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_preirreducibleSpace
-- non-coherent-alexandrov: normal = false
example : ¬(NormalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_normalSpace
-- non-coherent-alexandrov: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.NonCoherentAlexandrovSpace.pathPreconnectedSpace
-- non-coherent-alexandrov: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.ScatteredGaps.alex
-- non-coherent-alexandrov: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.nonCoherentAlexandrovSpace_not_semiregularSpace
-- non-coherent-alexandrov: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.NonCoherentAlexandrovSpace :=
    TopologyByExample.nonCoherentAlexandrovSpace_stronglyConnectedSpace
-- non-coherent-alexandrov: t0 = true
example : T0Space TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- non-coherent-alexandrov: t1 = false
example : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) :=
    TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
-- Condition nonempty of non-coherent-alexandrov
example : Nonempty TopologyByExample.NonCoherentAlexandrovSpace :=
    inferInstance
-- nonseparable-rigid-cw-complex-component
noncomputable example : TopologicalSpace TopologyByExample.NonseparableRigidCW.RootComponent := inferInstance
-- nonseparable-rigid-cw-complex-component: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_injectivelyPathConnected TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.NonseparableRigidCW.RootComponent ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NonseparableRigidCW.not_mk_rootComponent_le
-- nonseparable-rigid-cw-complex-component: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.NonseparableRigidCW.RootComponent), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_ccc TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_cw TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_firstCountable TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: lindelof = false
example : ¬(LindelofSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_lindelof TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_locallyInjectivelyPathConnected TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.NonseparableRigidCW.cellData.component_rigid TopologyByExample.NonseparableRigidCW.root
-- nonseparable-rigid-cw-complex-component: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
    TopologyByExample.NonseparableRigidCW.cellData.component_not_separable TopologyByExample.NonseparableRigidCW.root
-- Condition nonempty of nonseparable-rigid-cw-complex-component
example : Nonempty TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root |>.to_nonempty
-- Condition nontrivial of nonseparable-rigid-cw-complex-component
example : Nontrivial TopologyByExample.NonseparableRigidCW.RootComponent :=
    TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root
-- nonzero-sign-triples
noncomputable example : TopologicalSpace TopologyByExample.SignTriples.Sheet := inferInstance
-- nonzero-sign-triples: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SignTriples.Sheet) :=
    TopologyByExample.SignTriples.not_aspherical
-- nonzero-sign-triples: finite = true
example : Finite TopologyByExample.SignTriples.Sheet :=
    inferInstance
-- nonzero-sign-triples: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.SignTriples.Sheet :=
    TopologyByExample.SignTriples.simplyConnected
-- nonzero-sign-triples: t0 = true
example : T0Space TopologyByExample.SignTriples.Sheet :=
    inferInstance
-- nonzero-sign-triples: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.SignTriples.Sheet :=
    by rw [TopologyByExample.Cardinals.Unfloored.SignRanks.sheet_size]; norm_num
-- Result nonzero-sign-triples/lift: Lifting a continuous family of sign triples to the two-sphere
noncomputable example := @TopologyByExample.SignTriples.lift
assert_standard_axioms TopologyByExample.SignTriples.lift
-- Condition nonempty of nonzero-sign-triples
example : Nonempty TopologyByExample.SignTriples.Sheet :=
    TopologyByExample.SignTriples.sheet_nonempty
-- Condition nontrivial of nonzero-sign-triples
example : Nontrivial TopologyByExample.SignTriples.Sheet :=
    TopologyByExample.SignTriples.sheet_nontrivial
-- novak-space-square
noncomputable example : TopologicalSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) := inferInstance
-- novak-space-square: countably-compact = false
example : ¬(CountablyCompactSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.NovakSpace.not_countablyCompactSpace_square
-- novak-space-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.NovakSpace.not_pseudocompactSpace_square
-- novak-space-square: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_spread))
-- novak-space-square: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_tightness))
-- novak-space-square: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier), IsGδ ({x} : Set (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-space-square: lindelof = false
example : ¬(LindelofSpace (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakSquare_lindelofDegree))
-- novak-space-square: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.novakSquare_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of novak-space-square
example : Nonempty (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
    inferInstance
-- omega-one-tail-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailCircle := inferInstance
-- omega-one-tail-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.injectivelyPathConnectedSpace
-- omega-one-tail-circle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.OmegaOneTailCircle.not_biconnectedSpace
-- omega-one-tail-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.card_c
-- omega-one-tail-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.coherent
-- omega-one-tail-circle: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.OmegaOneTailCircle.not_compactSpace
-- omega-one-tail-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.completelyNormalSpace
-- omega-one-tail-circle: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-circle: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.countablyCompactSpace
-- omega-one-tail-circle: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.not_extremallyDisconnected
-- omega-one-tail-circle: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-circle: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.firstCountable
-- omega-one-tail-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-circle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-circle: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-circle: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.locallyInjectivelyPathConnectedSpace
-- omega-one-tail-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.locallyCompact
-- omega-one-tail-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-circle: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.secondCategory
-- omega-one-tail-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-circle: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.separable
-- omega-one-tail-circle: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-circle: t0 = true
example : T0Space TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.t0Space
-- omega-one-tail-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.ultraconnectedSpace
-- omega-one-tail-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-circle: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-circle: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-circle
example : Nonempty TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.nonempty
-- Condition nontrivial of omega-one-tail-circle
example : Nontrivial TopologyByExample.OmegaOneTailCircle :=
    TopologyByExample.OmegaOneTailCircle.nontrivial
-- open-long-ray
noncomputable example : TopologicalSpace TopologyByExample.OpenLongRay := inferInstance
-- open-long-ray: bihomogeneous = false
example : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_not_bihomogeneous
-- open-long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.openLongRay
-- open-long-ray: contractible = false
example : ¬(ContractibleSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.HomotopyMore.openRay
-- open-long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenLongRay.not_countableChainCondition
-- open-long-ray: countable-extent = true
example : ∀ s : Set TopologyByExample.OpenLongRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.OpenLongRay.countableExtent
-- open-long-ray: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_countablyCompactSpace
-- open-long-ray: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instCountablyParacompactSpace
-- open-long-ray: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.CozeroMore.openRay
-- open-long-ray: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.OpenLongRay :=
    TopologyByExample.PointGames.openLongRay.2
-- open-long-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instFirstCountableTopology
-- open-long-ray: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_fixedPointProperty
-- open-long-ray: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_fullyT4Space
-- open-long-ray: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.openLongRay_not_hasCountableDispersionSet
-- open-long-ray: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_hfpp
-- open-long-ray: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
-- open-long-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder :=
    TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
-- open-long-ray: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.locallyInjectivelyPathConnectedSpace
-- open-long-ray: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.OpenLongRay ℝ :=
    TopologyByExample.LocalModels.open_long_ray
-- open-long-ray: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_meta
-- open-long-ray: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_metacompactSpace
-- open-long-ray: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_paracompactSpace
-- open-long-ray: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instPathPreconnectedSpace
-- open-long-ray: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
-- open-long-ray: proximal = true
example : TopologyByExample.ProximalSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.PointGames.openLongRay.1
-- open-long-ray: realcompact = false
example : ¬(TopologyByExample.RealcompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.CoverMore.openRay
-- open-long-ray: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.HomotopyMore.openRaySimple
-- open-long-ray: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OpenLongRay.bddAbove_of_countable
-- open-long-ray: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
-- open-long-ray: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenLongRay :=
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
example : Nonempty TopologyByExample.OpenLongRay :=
    inferInstance
-- Condition nontrivial of open-long-ray
example : Nontrivial TopologyByExample.OpenLongRay :=
    inferInstance
-- open-nat-cantor-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OpenNatCantorIndiscrete := inferInstance
-- open-nat-cantor-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_injectivelyPathConnectedSpace
-- open-nat-cantor-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_biconnectedSpace
-- open-nat-cantor-indiscrete: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenNatCantorIndiscrete = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.open_cantor
-- open-nat-cantor-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.coherentSpace
-- open-nat-cantor-indiscrete: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.completelyNormalSpace
-- open-nat-cantor-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-cantor-indiscrete: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_countablyMetacompactSpace
-- open-nat-cantor-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-cantor-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_hasCountableDispersionSet
-- open-nat-cantor-indiscrete: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.locallyCompactSpace
-- open-nat-cantor-indiscrete: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_locallyConnectedSpace
-- open-nat-cantor-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_locallyRelativelyCompactSpace
-- open-nat-cantor-indiscrete: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.secondCategory
-- open-nat-cantor-indiscrete: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.secondCountableTopology
-- open-nat-cantor-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_semiregularSpace
-- open-nat-cantor-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OpenNatCantorIndiscrete) :=
    TopologyByExample.OpenNatCantorIndiscrete.not_t0Space
-- open-nat-cantor-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.ultraconnectedSpace
-- open-nat-cantor-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-cantor-indiscrete
example : Nonempty TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.nonempty
-- Condition nontrivial of open-nat-cantor-indiscrete
example : Nontrivial TopologyByExample.OpenNatCantorIndiscrete :=
    TopologyByExample.OpenNatCantorIndiscrete.nontrivial
-- open-nat-indiscrete-loop-circle
noncomputable example : TopologicalSpace TopologyByExample.OpenNatIndiscreteLoopCircle := inferInstance
-- open-nat-indiscrete-loop-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.injectivelyPathConnectedSpace
-- open-nat-indiscrete-loop-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCircle = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.mk_eq_continuum
-- open-nat-indiscrete-loop-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.coherentSpace
-- open-nat-indiscrete-loop-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.completelyNormalSpace
-- open-nat-indiscrete-loop-circle: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-indiscrete-loop-circle: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_countablyMetacompactSpace
-- open-nat-indiscrete-loop-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-indiscrete-loop-circle: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.hasCountableDispersionSet
-- open-nat-indiscrete-loop-circle: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_preirreducibleSpace
-- open-nat-indiscrete-loop-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_locallyInjectivelyPathConnectedSpace
-- open-nat-indiscrete-loop-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.locallyCompactSpace
-- open-nat-indiscrete-loop-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.locallyPathConnectedSpace
-- open-nat-indiscrete-loop-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_locallyRelativelyCompactSpace
-- open-nat-indiscrete-loop-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_isMeagre_univ
-- open-nat-indiscrete-loop-circle: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.secondCountableTopology
-- open-nat-indiscrete-loop-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.MediumCluster4MainClosures.OpenNatIndiscreteLoopCircleClosures.not_semiregularSpace
-- open-nat-indiscrete-loop-circle: t0 = false
example : ¬(T0Space TopologyByExample.OpenNatIndiscreteLoopCircle) :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.not_t0Space
-- open-nat-indiscrete-loop-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.ultraconnectedSpace
-- open-nat-indiscrete-loop-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-indiscrete-loop-circle
example : Nonempty TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.nonempty
-- Condition nontrivial of open-nat-indiscrete-loop-circle
example : Nontrivial TopologyByExample.OpenNatIndiscreteLoopCircle :=
    TopologyByExample.OpenNatIndiscreteLoopCircle.nontrivial
-- real-line-times-naturals
noncomputable example : TopologicalSpace (ℝ × ℕ) := inferInstance
-- real-line-times-naturals: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_admitsTopologicalGroupStructure
-- real-line-times-naturals: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_countableDenseHomogeneous
-- real-line-times-naturals: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine (ℝ × ℕ) :=
    TopologyByExample.PolishSpaces.realLineTimesNat_embeddableInRealLine
-- real-line-times-naturals: linearly-orderable = true
example : ∃ o : LinearOrder (ℝ × ℕ), @OrderTopology (ℝ × ℕ) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.realLineTimesNat_linearlyOrderable
-- Result real-line-times-naturals/complement-fourteen-set-closure: The complement of the fourteen-set closure is a countable sum of real lines
noncomputable example := @TopologyByExample.ComplementClosureIntervals.complementHomeomorph
assert_standard_axioms TopologyByExample.ComplementClosureIntervals.complementHomeomorph
-- refined-real-layers
noncomputable example : TopologicalSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) := inferInstance
-- refined-real-layers: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
-- refined-real-layers: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
-- refined-real-layers: hyperconnected = true
example : PreirreducibleSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
-- refined-real-layers: separable = true
example : TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_separable
-- refined-real-layers: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.refined_unique
-- Condition nonempty of refined-real-layers
example : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) :=
    ⟨⟨⟨0, 0⟩⟩⟩
-- rigid-beta-nat
noncomputable example : TopologicalSpace TopologyByExample.RigidBetaNat := inferInstance
-- rigid-beta-nat: connected = false
example : ¬(PreconnectedSpace TopologyByExample.RigidBetaNat) :=
    TopologyByExample.RigidBetaNat.not_preconnectedSpace
-- rigid-beta-nat: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: t0 = true
example : T0Space TopologyByExample.RigidBetaNat :=
    inferInstance
-- rigid-beta-nat: t1 = false
example : ¬(T1Space TopologyByExample.RigidBetaNat) :=
    TopologyByExample.RigidBetaNat.not_t1Space
-- Condition nonempty of rigid-beta-nat
example : Nonempty TopologyByExample.RigidBetaNat :=
    TopologyByExample.RigidBetaNat.instNonempty
-- Condition nontrivial of rigid-beta-nat
example : Nontrivial TopologyByExample.RigidBetaNat :=
    TopologyByExample.RigidBetaNat.instNontrivial
-- rigid-tree-layer
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeLayer.X := inferInstance
-- rigid-tree-layer: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.anticompact
-- rigid-tree-layer: countable = true
example : Countable TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- rigid-tree-layer: discrete = false
example : ¬(DiscreteTopology TopologyByExample.RigidTreeLayer.X) :=
    TopologyByExample.RigidTreeLayer.not_discrete
-- rigid-tree-layer: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.extremallyDisconnected
-- rigid-tree-layer: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.rigid
-- rigid-tree-layer: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RigidTreeLayer.X)) :=
    fun h => h TopologyByExample.RigidTreeLayer.meagre
-- rigid-tree-layer: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.sequentiallyDiscrete
-- rigid-tree-layer: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.totallySeparated
-- rigid-tree-layer: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.RigidTreeLayer.X :=
    TopologyByExample.RigidTreeLayer.zeroDimensional
-- rigid-tree-layer: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeLayer.X) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_lower))
-- Condition nonempty of rigid-tree-layer
example : Nonempty TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- Condition nontrivial of rigid-tree-layer
example : Nontrivial TopologyByExample.RigidTreeLayer.X :=
    inferInstance
-- roy-lattice-subspace
noncomputable example : TopologicalSpace TopologyByExample.RoyLattice.Point := inferInstance
-- roy-lattice-subspace: countable = true
example : Countable TopologyByExample.RoyLattice.Point :=
    inferInstance
-- roy-lattice-subspace: first-countable = true
example : FirstCountableTopology TopologyByExample.RoyLattice.Point :=
    inferInstance
-- roy-lattice-subspace: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_hasIsolatedPoint_point
-- roy-lattice-subspace: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_pseudocompactSpace_point
-- roy-lattice-subspace: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Point) :=
    TopologyByExample.RoyLattice.not_semiregular_point
-- roy-lattice-subspace: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.RoyLattice.Point :=
    TopologyByExample.RoyLattice.submetrizable_point
-- roy-lattice-subspace: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RoyLattice.Point :=
    inferInstance
-- Condition nonempty of roy-lattice-subspace
example : Nonempty TopologyByExample.RoyLattice.Point :=
    inferInstance
-- Condition nontrivial of roy-lattice-subspace
example : Nontrivial TopologyByExample.RoyLattice.Point :=
    inferInstance
-- rudin-realcompactification
noncomputable example : TopologicalSpace TopologyByExample.RudinRealcompactification.Space := inferInstance
-- rudin-realcompactification: below-measurable = true
example : TopologyByExample.BelowMeasurable TopologyByExample.RudinRealcompactification.Space :=
    TopologyByExample.BelowMeasurable.rudin_real
-- rudin-realcompactification: cardinality-aleph-one = false
example : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_sequences TopologyByExample.RudinRealcompactification.cardinality
-- Case 1 of rudin-realcompactification/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-realcompactification/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinRealcompactification.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-realcompactification/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-realcompactification/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum)) :=
    TopologyByExample.RudinRealcompactification.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-realcompactification: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space < Cardinal.continuum) :=
    TopologyByExample.RudinRealcompactification.not_cardinality_less_than_continuum
-- rudin-realcompactification: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_compactOpenHomeoGroup
-- rudin-realcompactification: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_completelyNormalSpace
-- rudin-realcompactification: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RudinRealcompactification.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinRealcompactification.not_countableChainCondition
-- rudin-realcompactification: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_countablyTightSpace
-- rudin-realcompactification: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_extremallyDisconnected
-- rudin-realcompactification: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: lindelof = false
example : ¬(LindelofSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_lindelofSpace
-- rudin-realcompactification: p-space = true
example : TopologyByExample.PSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: paracompact = true
example : ParacompactSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinRealcompactification.Space) :=
    TopologyByExample.RudinRealcompactification.not_scatteredSpace
-- rudin-realcompactification: t2 = true
example : T2Space TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- rudin-realcompactification: ultraparacompact = true
example : TopologyByExample.UltraparacompactSpace TopologyByExample.RudinRealcompactification.Space :=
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
example : Nonempty TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- Condition nontrivial of rudin-realcompactification
example : Nontrivial TopologyByExample.RudinRealcompactification.Space :=
    inferInstance
-- sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereStick := inferInstance
-- sphere-stick: compact = true
example : CompactSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.compact
-- sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.connected
-- sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.cw
-- sphere-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.dimension
-- sphere-stick: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.euler
-- sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.finitelyManyOrbits
-- sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.noFpp
-- sphere-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.noHSpace
-- sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.hfpp
-- sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.nonhomogeneous
-- sphere-stick: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick) :=
    TopologyByExample.SphereStick.notRational
-- sphere-stick: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.simply
-- sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick :=
    TopologyByExample.SphereStick.torsionFree
-- Condition nonempty of sphere-stick
example : Nonempty TopologyByExample.SphereStick :=
    inferInstance
-- telophase
noncomputable example : TopologicalSpace TopologyByExample.Telophase := inferInstance
-- telophase: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_injectivelyPathConnectedSpace
-- telophase: baire = true
example : BaireSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.baireSpace
-- telophase: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.Telophase) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- telophase: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) :=
    TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
-- telophase: compact-open-basis = false
example : ¬(PrespectralSpace TopologyByExample.Telophase) :=
    TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
-- telophase: compact = true
example : CompactSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.compactSpace
-- telophase: contractible = true
example : ContractibleSpace TopologyByExample.Telophase :=
    TopologyByExample.HomotopyMore.telophase
-- telophase: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.Telophase :=
    TopologyByExample.CozeroMore.telo
-- telophase: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.Telophase :=
    TopologyByExample.Develop.telophase
-- telophase: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_fixedPointProperty
-- telophase: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.Telophase :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.telophase_hasCountableDispersionSet
-- telophase: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.Telophase :=
    TopologyByExample.CutMore.telophase
-- telophase: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Telophase :=
    TopologyByExample.telophase_hereditarilyParacompactSpace
-- telophase: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.locallyInjectivelyPathConnectedSpace
-- telophase: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Telophase :=
    TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
-- telophase: locally-euclidean = false
example : ¬(TopologyByExample.LocalModels.Variable false TopologyByExample.Telophase) :=
    TopologyByExample.LocalMore.telophase
-- telophase: locally-half-line = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.Telophase (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.telophase
-- telophase: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.pathPreconnectedSpace
-- telophase: second-countable = true
example : SecondCountableTopology TopologyByExample.Telophase :=
    TopologyByExample.Telophase.secondCountableTopology
-- telophase: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_semiHausdorff
-- telophase: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_semiregularSpace
-- telophase: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.Telophase :=
    TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
-- telophase: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_stronglyConnectedSpace
-- telophase: t1 = true
example : T1Space TopologyByExample.Telophase :=
    TopologyByExample.Telophase.t1Space
-- Result telophase/removing-an-endpoint: Removing an endpoint leaves the unit interval
noncomputable example := @TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
assert_standard_axioms TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
-- Result telophase/compact-sets-noncompact-intersection: Two compact sets whose intersection is not compact
noncomputable example := @TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
assert_standard_axioms TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
-- Condition nonempty of telophase
example : Nonempty TopologyByExample.Telophase :=
    inferInstance
-- theta-cylinder-cross-rp2
noncomputable example : TopologicalSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane) := inferInstance
-- theta-cylinder-cross-rp2: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.euler
-- theta-cylinder-cross-rp2: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.nonhomogeneous
-- theta-cylinder-cross-rp2: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.homology
-- theta-cylinder-cross-rp2: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) :=
    TopologyByExample.GraphProducts.RealProjectivePlane.firstHomology
-- thomas-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.ThomasCorkscrew.Space := inferInstance
-- thomas-corkscrew: cardinality-c = true
example : Cardinal.mk TopologyByExample.ThomasCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.ThomasCorkscrew.cardinality
-- thomas-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ThomasCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ThomasCorkscrew.not_countableChainCondition
-- thomas-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_countablyParacompactSpace
-- thomas-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_firstCountableTopology
-- thomas-corkscrew: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.TailCleanup2MainClosures.thomasCorkscrew_frechetUrysohnSpace
-- thomas-corkscrew: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_functionallyHausdorffSpace
-- thomas-corkscrew: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.ThomasCorkscrew.metacompactSpace
-- thomas-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.ThomasCorkscrew.not_pseudocompactSpace
-- thomas-corkscrew: regular = true
example : RegularSpace TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- thomas-corkscrew: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ThomasCorkscrew.Space :=
    TopologyByExample.ThomasCorkscrew.scatteredSpace
-- thomas-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ThomasCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.thomasCorkscrew_not_sequentiallyDiscreteSpace
-- Result thomas-corkscrew/closed-plank: The closed Thomas plank quadrants
noncomputable example := @TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
-- Result thomas-corkscrew/ideal-values: Continuous functions at the two ends
noncomputable example := @TopologyByExample.ThomasCorkscrew.ideal_values_eq
assert_standard_axioms TopologyByExample.ThomasCorkscrew.ideal_values_eq
-- Condition nonempty of thomas-corkscrew
example : Nonempty TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of thomas-corkscrew
example : Nontrivial TopologyByExample.ThomasCorkscrew.Space :=
    inferInstance
-- todorcevic-corson-compact
noncomputable example : TopologicalSpace TopologyByExample.TodorcevicCorsonCompact.Space := inferInstance
-- todorcevic-corson-compact: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
-- todorcevic-corson-compact: cardinality-c = true
example : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.todorcevicCorsonCompact_cardinalityContinuum
-- todorcevic-corson-compact: corson-compact = true
example : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
-- todorcevic-corson-compact: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.TodorcevicCorsonCompact.not_ccc
-- todorcevic-corson-compact: eberlein-compact = false
example : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
-- todorcevic-corson-compact: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
-- todorcevic-corson-compact: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
-- todorcevic-corson-compact: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
    TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
-- todorcevic-corson-compact: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
-- Condition nonempty of todorcevic-corson-compact
example : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.nonempty
-- Condition nontrivial of todorcevic-corson-compact
example : Nontrivial TopologyByExample.TodorcevicCorsonCompact.Space :=
    TopologyByExample.TodorcevicCorsonCompact.nontrivial
-- tychonoff-corkscrew-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace := inferInstance
-- tychonoff-corkscrew-bernstein-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.TychonoffCorkscrewBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.cardinal_eq_continuum
-- tychonoff-corkscrew-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-corkscrew-bernstein-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.TychonoffCorkscrewBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_ccc
-- tychonoff-corkscrew-bernstein-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_countablyTightSpace
-- tychonoff-corkscrew-bernstein-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.countablyMetacompactSpace
-- tychonoff-corkscrew-bernstein-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_countablyParacompactSpace
-- tychonoff-corkscrew-bernstein-space: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_functionallyHausdorffSpace
-- tychonoff-corkscrew-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_hasCountableDispersionSet
-- tychonoff-corkscrew-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-corkscrew-bernstein-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_metacompactSpace
-- tychonoff-corkscrew-bernstein-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_pseudocompactSpace
-- tychonoff-corkscrew-bernstein-space: regular = true
example : RegularSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.regularSpace
-- tychonoff-corkscrew-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.TychonoffCorkscrewBernsteinSpace)) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_secondCategory
-- tychonoff-corkscrew-bernstein-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.TychonoffCorkscrewBernsteinSpace.not_sequentiallyDiscreteSpace
-- tychonoff-corkscrew-bernstein-space: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace) :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_stronglyConnectedSpace
-- tychonoff-corkscrew-bernstein-space: t2 = true
example : T2Space TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.t2Space
-- tychonoff-corkscrew-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    TopologyByExample.TychonoffCorkscrewBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of tychonoff-corkscrew-bernstein-space
example : Nonempty TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- Condition nontrivial of tychonoff-corkscrew-bernstein-space
example : Nontrivial TopologyByExample.TychonoffCorkscrewBernsteinSpace :=
    inferInstance
-- tychonoff-cube-omega-one
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCubeOmegaOne.Space := inferInstance
-- Case 1 of tychonoff-cube-omega-one/cardinality-at-most-c: continuum-power-aleph-one → cardinality-at-most-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) :=
    TopologyByExample.TychonoffCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of tychonoff-cube-omega-one/cardinality-at-most-c: ~continuum-power-aleph-one → cardinality-at-most-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
-- tychonoff-cube-omega-one: compact = true
example : CompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.compactSpace
-- tychonoff-cube-omega-one: connected = true
example : PreconnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.preconnectedSpace
-- Case 1 of tychonoff-cube-omega-one/contains-beta-nat: ch → contains-beta-nat = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.containsBetaNat_of_ch
-- Case 2 of tychonoff-cube-omega-one/contains-beta-nat: ~ch → contains-beta-nat = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch
-- tychonoff-cube-omega-one: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.dyadicSpace
-- tychonoff-cube-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.MediumCluster10.tychonoffCubeOmegaOne_not_hasCountableDispersionSet
-- tychonoff-cube-omega-one: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.hasNontrivialConvergentSequence
-- tychonoff-cube-omega-one: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.MediumCluster10.tychonoffCubeOmegaOne_locallyPathConnectedSpace
-- tychonoff-cube-omega-one: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_metrizableSpace
-- tychonoff-cube-omega-one: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.separableSpace
-- Case 1 of tychonoff-cube-omega-one/sequentially-compact: ~splitting-number-aleph-one → sequentially-compact = true
example : (¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) → (SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    TopologyByExample.TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
-- Case 2 of tychonoff-cube-omega-one/sequentially-compact: splitting-number-aleph-one → sequentially-compact = false
example : (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) → (¬(SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    TopologyByExample.TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
-- tychonoff-cube-omega-one: t2 = true
example : T2Space TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.t2Space
-- tychonoff-cube-omega-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.weightAtMostContinuum
-- tychonoff-cube-omega-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_piCharacter))
-- tychonoff-cube-omega-one: gdelta-points = false
example : ¬(∀ x : TopologyByExample.TychonoffCubeOmegaOne.Space, IsGδ ({x} : Set TopologyByExample.TychonoffCubeOmegaOne.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- tychonoff-cube-omega-one: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_spread))
-- tychonoff-cube-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.tychonoffCubeOne_tightness))
-- tychonoff-cube-omega-one: cardinality-aleph-one = false
example : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.aleph 1) :=
    ne_of_gt ((Cardinal.cantor _).trans_eq TopologyByExample.Cardinals.Standard.tychonoffCubeOne_size.symm)
-- Condition nonempty of tychonoff-cube-omega-one
example : Nonempty TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.nonempty
-- Condition nontrivial of tychonoff-cube-omega-one
example : Nontrivial TopologyByExample.TychonoffCubeOmegaOne.Space :=
    TopologyByExample.TychonoffCubeOmegaOne.nontrivial
-- ultrafilter-attachment-punctured-fan-point
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCap.fanPoint := inferInstance
-- ultrafilter-attachment-punctured-fan-point: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCap.fanPoint = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.cardinality_c
-- ultrafilter-attachment-punctured-fan-point: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.countablyTightSpace
-- ultrafilter-attachment-punctured-fan-point: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.UltrafilterCap.countablyMetacompact_fan
-- ultrafilter-attachment-punctured-fan-point: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.hasCountableDispersionSet
-- ultrafilter-attachment-punctured-fan-point: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_hasDispersionPoint
-- ultrafilter-attachment-punctured-fan-point: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.KCSquareAttachments.fan_point
-- ultrafilter-attachment-punctured-fan-point: lindelof = true
example : LindelofSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.lindelofSpace
-- ultrafilter-attachment-punctured-fan-point: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.CompactParacompactProfiles.ultrafilterAttachmentPuncturedFanPoint_not_paracompactSpace
-- ultrafilter-attachment-punctured-fan-point: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_pseudocompactSpace
-- ultrafilter-attachment-punctured-fan-point: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.secondCategory
-- ultrafilter-attachment-punctured-fan-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_semiregularSpace
-- ultrafilter-attachment-punctured-fan-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCap.fanPoint :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.separableSpace
-- ultrafilter-attachment-punctured-fan-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sequentialSpace
-- ultrafilter-attachment-punctured-fan-point: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sequentiallyDiscreteSpace
-- ultrafilter-attachment-punctured-fan-point: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sigmaCompactSpace
-- ultrafilter-attachment-punctured-fan-point: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_stronglyConnected_fan
-- ultrafilter-attachment-punctured-fan-point: t1 = true
example : T1Space TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-point: t2 = false
example : ¬(T2Space TopologyByExample.UltrafilterCap.fanPoint) :=
    TopologyByExample.UltrafilterCap.not_t2
-- Condition nonempty of ultrafilter-attachment-punctured-fan-point
example : Nonempty TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- Condition nontrivial of ultrafilter-attachment-punctured-fan-point
example : Nontrivial TopologyByExample.UltrafilterCap.fanPoint :=
    inferInstance
-- ultrafilter-discrete-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterDiscreteExtension := inferInstance
-- ultrafilter-discrete-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
-- ultrafilter-discrete-extension: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
-- ultrafilter-discrete-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.hasCountableDispersionSet
-- ultrafilter-discrete-extension: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_hasDispersionPoint
-- ultrafilter-discrete-extension: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
-- ultrafilter-discrete-extension: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
-- ultrafilter-discrete-extension: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
-- ultrafilter-discrete-extension: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace
-- ultrafilter-discrete-extension: t1 = true
example : T1Space TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.UltrafilterDiscreteExtension.t1Space
-- ultrafilter-discrete-extension: t2 = false
example : ¬(T2Space TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.UltrafilterDiscreteExtension.not_t2Space
-- ultrafilter-discrete-extension: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.UltrafilterDiscreteExtension, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.ultraDiscrete_extent))
-- ultrafilter-discrete-extension: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterDiscreteExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraDiscrete_piCharacter))
-- ultrafilter-discrete-extension: gdelta-points = true
example : ∀ x : TopologyByExample.UltrafilterDiscreteExtension, IsGδ ({x} : Set TopologyByExample.UltrafilterDiscreteExtension) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraDiscrete_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- ultrafilter-discrete-extension: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.UltrafilterDiscreteExtension = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.ultraDiscrete_size
-- ultrafilter-discrete-extension: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraDiscrete_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- ultrafilter-discrete-extension: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.ultraDiscrete_weight)
-- Condition nonempty of ultrafilter-discrete-extension
example : Nonempty TopologyByExample.UltrafilterDiscreteExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-discrete-extension
example : Nontrivial TopologyByExample.UltrafilterDiscreteExtension :=
    inferInstance
-- uniform-cone-cocountable-reals
noncomputable example : TopologicalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) := inferInstance
-- uniform-cone-cocountable-reals: kc-square = true
example : TopologyByExample.KCSquare (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.CocountableReal.cone_kcSquare
-- uniform-cone-cocountable-reals: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_semiregularSpace
-- uniform-cone-cocountable-reals: sober = false
example : ¬(TopologyByExample.SoberSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_soberSpace
-- uniform-cone-cocountable-reals: t2 = false
example : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
    TopologyByExample.CocountableReal.cone_not_t2Space
-- Condition nonempty of uniform-cone-cocountable-reals
example : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    inferInstance
-- Condition nontrivial of uniform-cone-cocountable-reals
example : Nontrivial (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.UniformCone.nontrivial
-- van-mill-pol-costationary-factor
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) := inferInstance
-- van-mill-pol-costationary-factor: baire = true
example : BaireSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.CoreProductTransfers.vanMillPolCostationaryFactor_baire
-- van-mill-pol-costationary-factor: cardinality-c = true
example : Cardinal.mk (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_cardinality_c
-- van-mill-pol-costationary-factor: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ)) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_not_completelyMetrizable
-- van-mill-pol-costationary-factor: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_not_ccc
-- van-mill-pol-costationary-factor: metrizable = true
example : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_metrizable
-- van-mill-pol-costationary-factor: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolCostationary_zeroDimensional
-- Condition nonempty of van-mill-pol-costationary-factor
example : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    TopologyByExample.CoreProductTransfers.vanMillPolCostationaryFactor_nonempty

end TopologyByExample.Generated.ContentCheck.Spaces03
