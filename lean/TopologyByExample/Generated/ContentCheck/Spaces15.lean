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
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardCountAppert
public import TopologyByExample.Cardinals.StandardCountDensityZero
public import TopologyByExample.Cardinals.StandardFortCube
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardRays
public import TopologyByExample.Cardinals.StandardStoneDoubleCompact
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardUpper
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CoreProductTransfers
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
public import TopologyByExample.Spaces.AlephWords
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CountableSubsetsOmegaOne
public import TopologyByExample.Spaces.CubeCovering
public import TopologyByExample.Spaces.CutChain
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.FanTree
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GenericLuzinSpace
public import TopologyByExample.Spaces.HomogeneousCellularity.CardinalInvariants
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.IncidenceChain
public import TopologyByExample.Spaces.JiaDcpo
public import TopologyByExample.Spaces.KhalimskyBaireTree
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHomogeneous
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LuzinDeletion
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenLongRayUpper
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RSWHomeoGroup
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionComb
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidCubeQuotient.Interval
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
public import TopologyByExample.Spaces.RudinManifold
public import TopologyByExample.Spaces.RudinManifoldTopology
public import TopologyByExample.Spaces.SpineOfTwoEndedQuadrants
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneanPairs
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRadial
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CantorDoubleLimits
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.CircleLocallyContractible
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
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
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedOrders
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareAttachments
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamCompactAndT2Harvest
public import TopologyByExample.Theorems.LiphamZfcHarvest
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMore
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkRadial
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.OmegaOneShrinking
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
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
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RadialTests
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SplittingNumber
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
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TriageBatch8Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterAttachmentTransfers
public import TopologyByExample.Theorems.UltranormalAndRealcompact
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
# Machine check of canonical spaces, families, and values (shard 15)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces15

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- closed-ray-topologies: Closed-ray topologies
noncomputable example (X : Type u) [LinearOrder X] : TopologicalSpace (Topology.WithUpperSet X) := inferInstance
-- Implication in closed-ray-topologies: has-bot implies nonempty
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) : Nonempty X :=
    ⟨h_has_bot.choose⟩
-- Implication in closed-ray-topologies: has-top implies nonempty
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : Nonempty X :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in closed-ray-topologies: has-top implies countable-bounded
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : ∀ s : Set X, s.Countable → BddAbove s :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in closed-ray-topologies: countable-bounded implies nonempty
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) : Nonempty X :=
    TopologyByExample.RightOrderTopologies.nonempty_of_countable_bddAbove h_countable_bounded
-- Family value closed-ray-topologies/alexandrov: alexandrov = true
example (X : Type u) [LinearOrder X] :
    AlexandrovDiscrete (Topology.WithUpperSet X) :=
    inferInstance
-- Family value closed-ray-topologies/baire: baire = true when countable-bounded
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    BaireSpace (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded
-- Family value closed-ray-topologies/compact: compact = true when has-bot
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) :
    CompactSpace (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot
-- Family value closed-ray-topologies/has-generic-point: has-generic-point = true when has-top
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) :
    TopologyByExample.HasGenericPoint (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.hasGenericPoint h_has_top
-- Family value closed-ray-topologies/hereditarily-connected: hereditarily-connected = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace
-- Family value closed-ray-topologies/nonempty: nonempty = true when nonempty
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] :
    Nonempty (Topology.WithUpperSet X) :=
    inferInstance
-- Family value closed-ray-topologies/not-has-countable-dispersion-set: has-countable-dispersion-set = false when no-top, countable-bounded
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpperSet X)) :=
    TopologyByExample.FamilyMainClosures.closedRay_not_hasCountableDispersionSet h_countable_bounded
-- Family value closed-ray-topologies/not-has-generic-point: has-generic-point = false when no-top
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpperSet X)) :=
    TopologyByExample.ClosedRayTopologies.not_hasGenericPoint
-- Family value closed-ray-topologies/not-scattered: scattered = false when not-reverse-well-ordered
example (X : Type u) [LinearOrder X] (h_not_reverse_well_ordered : ¬WellFoundedGT X) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet X)) :=
    TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- Family value closed-ray-topologies/not-separable: separable = false when no-top, countable-bounded
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet X)) :=
    TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded
-- Family value closed-ray-topologies/second-countable: second-countable = true when countable
example (X : Type u) [LinearOrder X] [h_countable : Countable X] :
    SecondCountableTopology (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.secondCountableTopology
-- Family value closed-ray-topologies/t0: t0 = true
example (X : Type u) [LinearOrder X] :
    T0Space (Topology.WithUpperSet X) :=
    inferInstance
-- Result closed-ray-topologies/finest: The finest topology in which the closure of each point is the ray below it
noncomputable example := @TopologyByExample.ClosedRayTopologies.isLeast_upperSet
assert_standard_axioms TopologyByExample.ClosedRayTopologies.isLeast_upperSet
-- Result closed-ray-topologies/open-sets-chain: The open sets form a chain
noncomputable example := @Topology.IsUpperSet.isChain_isOpen
assert_standard_axioms Topology.IsUpperSet.isChain_isOpen
-- Result closed-ray-topologies/compact-iff: Compact if and only if empty or with a least element
noncomputable example := @Topology.IsUpperSet.compactSpace_iff
assert_standard_axioms Topology.IsUpperSet.compactSpace_iff
-- Result closed-ray-topologies/dense-iff: A set is dense if and only if it is cofinal
noncomputable example := @Topology.IsUpperSet.dense_iff
assert_standard_axioms Topology.IsUpperSet.dense_iff
-- Result closed-ray-topologies/scattered-iff: Scattered if and only if conversely well-ordered
noncomputable example := @Topology.IsUpperSet.scatteredSpace_iff
assert_standard_axioms Topology.IsUpperSet.scatteredSpace_iff
-- appert-space
noncomputable example : TopologicalSpace TopologyByExample.Appert := inferInstance
-- appert-space: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.almostDiscreteSpace
-- appert-space: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.anticompactSpace
-- appert-space: countable = true
example : Countable TopologyByExample.Appert :=
    inferInstance
-- appert-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.Appert) :=
    TopologyByExample.Appert.not_extremallyDisconnected
-- appert-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.totallySeparatedSpace
-- appert-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Appert) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one (TopologyByExample.Cardinals.Standard.aleph_one_le_dominating.trans TopologyByExample.Cardinals.Standard.dominating_le_densityZeroCof)) TopologyByExample.Cardinals.Standard.appert_character.ge))
-- Condition nonempty of appert-space
example : Nonempty TopologyByExample.Appert :=
    by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
-- bing-example-h
noncomputable example : TopologicalSpace TopologyByExample.BingExampleH.Space := inferInstance
-- bing-example-h: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.BingExampleH.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BingExampleH.not_cardinality_atMost
-- bing-example-h: collectionwise-normal = false
example : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
-- bing-example-h: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BingExampleH.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleH.not_countableChainCondition
-- bing-example-h: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingSupport.h_not_tight
-- bing-example-h: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_extremallyDisconnected
-- bing-example-h: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_firstCountableTopology
-- bing-example-h: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_fullyT4Space
-- bing-example-h: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_metacompactSpace
-- bing-example-h: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bing-example-h: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingSupport.h_not_radial
-- bing-example-h: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bing-example-h: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.TailCleanup2MainClosures.bingExampleH_not_sequentiallyDiscreteSpace
-- bing-example-h: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.BingExampleH.Space :=
    inferInstance
-- Result bing-example-h/cardinality: Cardinality of Bing's Example H
noncomputable example := @TopologyByExample.BingExampleH.cardinality
assert_standard_axioms TopologyByExample.BingExampleH.cardinality
-- Result bing-example-h/closed-discrete-cover: A countable closed discrete cover
noncomputable example := @TopologyByExample.BingExampleH.closed_discrete_cover
assert_standard_axioms TopologyByExample.BingExampleH.closed_discrete_cover
-- Result bing-example-h/every-subset-gdelta: Every subset is a Gδ set
noncomputable example := @TopologyByExample.BingExampleH.isGδ_set
assert_standard_axioms TopologyByExample.BingExampleH.isGδ_set
-- Result bing-example-h/infinite-spikes: Infinitely many assigned spikes have a common point
noncomputable example := @TopologyByExample.BingExampleH.infinite_spikes
assert_standard_axioms TopologyByExample.BingExampleH.infinite_spikes
-- Result bing-example-h/not-collectionwise-normal: Failure of collectionwise normality
noncomputable example := @TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
assert_standard_axioms TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
-- Condition nonempty of bing-example-h
example : Nonempty TopologyByExample.BingExampleH.Space :=
    inferInstance
-- Condition nontrivial of bing-example-h
example : Nontrivial TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bridge-tree-deleted-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew := inferInstance
-- bridge-tree-deleted-corkscrew: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.biconnectedSpace
-- bridge-tree-deleted-corkscrew: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedCorkscrew = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.treeCard
-- bridge-tree-deleted-corkscrew: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedCorkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-corkscrew: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_completelyRegularSpace
-- bridge-tree-deleted-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedCorkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_tightness
-- bridge-tree-deleted-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.countablyMetacompactSpace
-- bridge-tree-deleted-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_countablyParacompactSpace
-- bridge-tree-deleted-corkscrew: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.functionallyHausdorffSpace
-- bridge-tree-deleted-corkscrew: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.dispersion
-- bridge-tree-deleted-corkscrew: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_hasDispersionPoint
-- bridge-tree-deleted-corkscrew: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-corkscrew: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.homeomorphismFixedPointProperty
-- bridge-tree-deleted-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_metacompactSpace
-- bridge-tree-deleted-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_pseudocompactSpace
-- bridge-tree-deleted-corkscrew: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-corkscrew: regular = true
example : RegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.regularSpace
-- bridge-tree-deleted-corkscrew: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedCorkscrew)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-corkscrew: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.t2Space
-- Condition nonempty of bridge-tree-deleted-corkscrew
example : Nonempty TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-corkscrew
example : Nontrivial TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    inferInstance
-- cantor-set
noncomputable example : TopologicalSpace (ℕ → Bool) := inferInstance
-- cantor-set: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) :=
    TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
-- cantor-set: cardinality-c = true
example : Cardinal.mk (ℕ → Bool) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.cantor
-- cantor-set: countable = false
example : ¬(Countable (ℕ → Bool)) :=
    TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
-- cantor-set: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) :=
    TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
-- cantor-set: linearly-orderable = true
example : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
-- cantor-set: rothberger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (ℕ → Bool)) :=
    TopologyByExample.cantor_not_rothberger
-- cantor-set: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) :=
    TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
-- cantor-set: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) :=
    TopologyByExample.HomeoGroups.cantor_slh
-- cantor-set: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) :=
    TopologyByExample.HomeoGroups.cantor_not_torsion
-- Result cantor-set/middle-thirds: Homeomorphic to the middle-thirds set
noncomputable example := @TopologyByExample.CantorSet.nonempty_homeomorph_cantorSet
assert_standard_axioms TopologyByExample.CantorSet.nonempty_homeomorph_cantorSet
-- Result cantor-set/homeomorphic-to-countable-power: Homeomorphic to its own countable power
noncomputable example := @TopologyByExample.CantorSet.nonempty_homeomorph_pi
assert_standard_axioms TopologyByExample.CantorSet.nonempty_homeomorph_pi
-- Result cantor-set/closed-subsets-are-retracts: Every nonempty closed subset is a retract
noncomputable example := @TopologyByExample.CantorSet.exists_retraction
assert_standard_axioms TopologyByExample.CantorSet.exists_retraction
-- Result cantor-set/hausdorff-alexandroff: Every compact metrizable space is a continuous image
noncomputable example := @TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace
assert_standard_axioms TopologyByExample.CantorSet.exists_continuous_surjective_of_compactSpace
-- Condition nonempty of cantor-set
example : Nonempty (ℕ → Bool) :=
    inferInstance
-- circle
noncomputable example : TopologicalSpace Circle := inferInstance
-- circle: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure Circle :=
    TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
-- circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace Circle :=
    TopologyByExample.injectivelyPathConnectedSpace_circle
-- circle: aspherical = true
example : TopologyByExample.AsphericalSpace Circle :=
    TopologyByExample.CWManifolds.circle_aspherical
-- circle: compact = true
example : CompactSpace Circle :=
    TopologyByExample.Circle.compactSpace
-- circle: contractible = false
example : ¬(ContractibleSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_contractible
-- circle: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace Circle :=
    TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
-- circle: cw-complex = true
example : TopologyByExample.CWComplexSpace Circle :=
    TopologyByExample.CWManifolds.circle_cwComplexSpace
-- circle: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace Circle :=
    TopologyByExample.CWManifolds.circle_dimAtMostOne
-- circle: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine Circle) :=
    TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
-- circle: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace Circle :=
    TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
-- circle: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) :=
    TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
-- circle: finite = false
example : ¬(Finite Circle) :=
    TopologyByExample.Circle.not_finite
-- circle: finitely-generated-fundamental-group = true
example : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Circle :=
    TopologyByExample.CWManifolds.circle_finitelyGeneratedFundamentalGroup
-- circle: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace Circle :=
    TopologyByExample.CWManifolds.circle_finitelyGeneratedHomology
-- circle: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet Circle :=
    TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
-- circle: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint Circle) :=
    TopologyByExample.CutMore.circle
-- circle: linearly-orderable = false
example : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
-- circle: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace Circle :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_circle
-- circle: locally-contractible = true
example : TopologyByExample.LocalHomotopy.LocalContractible (Circle) :=
    TopologyByExample.SatV3.circle_localContractible
-- circle: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts Circle ℝ :=
    TopologyByExample.LocalModels.circle
-- circle: metrizable = true
example : TopologicalSpace.MetrizableSpace Circle :=
    TopologyByExample.Circle.metrizableSpace
-- circle: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
-- circle: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_punctiform
-- circle: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace Circle :=
    TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
-- circle: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace Circle :=
    TopologyByExample.HomeoGroups.circle_slh
-- circle: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle :=
    TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
-- circle: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace Circle :=
    TopologyByExample.CWManifolds.circle_torsionFreeHomology
-- circle: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) :=
    TopologyByExample.HomeoGroups.circle_not_torsion
-- circle: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) :=
    TopologyByExample.CWManifolds.circle_not_trivialFirstHomology
-- Result circle/fundamental-group: The fundamental group is $\mathbb{Z}$
noncomputable example := @TopologyByExample.Circle.nonempty_fundamentalGroup_mulEquiv_int
assert_standard_axioms TopologyByExample.Circle.nonempty_fundamentalGroup_mulEquiv_int
-- Result circle/one-point-compactification: The one-point compactification of the line
noncomputable example := @TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
assert_standard_axioms TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
-- Result circle/antipodal-points: Every real function agrees at two antipodal points
noncomputable example := @TopologyByExample.Circle.exists_apply_neg_eq
assert_standard_axioms TopologyByExample.Circle.exists_apply_neg_eq
-- Result circle/no-injection-into-line: No continuous injection into the line
noncomputable example := @TopologyByExample.Circle.not_injective_of_continuous
assert_standard_axioms TopologyByExample.Circle.not_injective_of_continuous
-- Result circle/two-points-disconnect: Removing two points disconnects it
noncomputable example := @TopologyByExample.Circle.not_isPreconnected_compl_pair
assert_standard_axioms TopologyByExample.Circle.not_isPreconnected_compl_pair
-- Condition nonempty of circle
example : Nonempty Circle :=
    TopologyByExample.Circle.nonempty
-- Condition nontrivial of circle
example : Nontrivial Circle :=
    TopologyByExample.Circle.nontrivial
-- closed-ray-bounded-rationals
noncomputable example : TopologicalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := inferInstance
-- member closed-ray-bounded-rationals of closed-ray-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, countable; witness X := Set.Icc (0 : ℚ) 1
noncomputable example : LinearOrder (Set.Icc (0 : ℚ) 1) := inferInstance
example : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x :=
    TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
example : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x :=
    TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
example : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) :=
    TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
example : Countable (Set.Icc (0 : ℚ) 1) :=
    inferInstance
-- closed-ray-bounded-rationals: alexandrov = true, from closed-ray-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    AlexandrovDiscrete (Topology.WithUpperSet X) := by
  exact inferInstance
-- closed-ray-bounded-rationals: baire = true, from closed-ray-topologies/baire, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    BaireSpace (Topology.WithUpperSet X) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded
-- closed-ray-bounded-rationals: compact = true, from closed-ray-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    CompactSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot
-- closed-ray-bounded-rationals: has-generic-point = true, from closed-ray-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    TopologyByExample.HasGenericPoint (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.hasGenericPoint h_has_top
-- closed-ray-bounded-rationals: hereditarily-connected = true, from closed-ray-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace
-- closed-ray-bounded-rationals: nonempty = true, from closed-ray-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    Nonempty (Topology.WithUpperSet X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- closed-ray-bounded-rationals: scattered = false, from closed-ray-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- closed-ray-bounded-rationals: second-countable = true, from closed-ray-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    SecondCountableTopology (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.secondCountableTopology
-- closed-ray-bounded-rationals: t0 = true, from closed-ray-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) [h_countable : Countable X] :
    T0Space (Topology.WithUpperSet X) := by
  exact inferInstance
-- closed-ray-bounded-rationals: coherent = true
example : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
-- closed-ray-bounded-rationals: d-space = false
example : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
-- closed-ray-bounded-rationals: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.FixedOrders.closedRational
-- closed-ray-bounded-rationals: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
-- closed-ray-bounded-rationals: scott = false
example : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
-- closed-ray-omega-one
noncomputable example : TopologicalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := inferInstance
-- member closed-ray-omega-one of closed-ray-topologies: hypothesis has-bot, no-top, countable-bounded; witness X := TopologyByExample.OmegaOne
noncomputable example : LinearOrder TopologyByExample.OmegaOne := inferInstance
example : ∃ x : TopologyByExample.OmegaOne, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : NoMaxOrder TopologyByExample.OmegaOne :=
    inferInstance
example : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s :=
    fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
-- closed-ray-omega-one: alexandrov = true, from closed-ray-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    AlexandrovDiscrete (Topology.WithUpperSet X) := by
  exact inferInstance
-- closed-ray-omega-one: baire = true, from closed-ray-topologies/baire, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    BaireSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded
-- closed-ray-omega-one: compact = true, from closed-ray-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    CompactSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot
-- closed-ray-omega-one: hereditarily-connected = true, from closed-ray-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace
-- closed-ray-omega-one: nonempty = true, from closed-ray-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    Nonempty (Topology.WithUpperSet X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- closed-ray-omega-one: has-countable-dispersion-set = false, from closed-ray-topologies/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpperSet X)) := by
  exact TopologyByExample.FamilyMainClosures.closedRay_not_hasCountableDispersionSet h_countable_bounded
-- closed-ray-omega-one: has-generic-point = false, from closed-ray-topologies/not-has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_hasGenericPoint
-- closed-ray-omega-one: separable = false, from closed-ray-topologies/not-separable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded
-- closed-ray-omega-one: t0 = true, from closed-ray-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    T0Space (Topology.WithUpperSet X) := by
  exact inferInstance
-- closed-ray-omega-one: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.1
-- closed-ray-omega-one: cardinality-aleph-one = true
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.closedRay
-- closed-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.closedRayOmegaOne
-- closed-ray-omega-one: cardinality-at-most-c = true
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.closedRay
-- Case 1 of closed-ray-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 2 of closed-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 1 of closed-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 2 of closed-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.closedRay
-- closed-ray-omega-one: d-space = false
example : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
-- closed-ray-omega-one: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.FixedOrders.ordinal_free
-- closed-ray-omega-one: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.2
-- closed-ray-omega-one: noetherian = true
example : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
-- closed-ray-omega-one: rigid = true
example : TopologyByExample.RigidSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.closedRayOmegaOne_rigidSpace
-- closed-ray-omega-one: scott = false
example : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
-- closed-ray-omega-one: toronto = true
example : TopologyByExample.TorontoSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.ClosedRayTopologies.omegaOne_toronto
-- Result closed-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.closedRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.closedRay
-- cofinite-right-ray-omega-one-plus-one
noncomputable example : TopologicalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
-- cofinite-right-ray-omega-one-plus-one: baire = true
example : BaireSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.baire
-- cofinite-right-ray-omega-one-plus-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
-- cofinite-right-ray-omega-one-plus-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.aleph 1 :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
-- cofinite-right-ray-omega-one-plus-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.atMost
-- cofinite-right-ray-omega-one-plus-one: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
-- Case 1 of cofinite-right-ray-omega-one-plus-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.continuum) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.continuum_of_ch
-- Case 2 of cofinite-right-ray-omega-one-plus-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.continuum)) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch
-- Case 1 of cofinite-right-ray-omega-one-plus-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne < Cardinal.continuum)) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_less_of_ch
-- Case 2 of cofinite-right-ray-omega-one-plus-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne < Cardinal.continuum) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.less_of_not_ch
-- cofinite-right-ray-omega-one-plus-one: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_closedRetracts
-- cofinite-right-ray-omega-one-plus-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_coherentSpace
-- cofinite-right-ray-omega-one-plus-one: compact = true
example : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
-- cofinite-right-ray-omega-one-plus-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_tight
-- cofinite-right-ray-omega-one-plus-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_not_hasCountableDispersionSet
-- cofinite-right-ray-omega-one-plus-one: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
-- cofinite-right-ray-omega-one-plus-one: k2-space = false
example : ¬(CompactlyGeneratedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_compactlyGenerated
-- cofinite-right-ray-omega-one-plus-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_locallyCompactSpace
-- cofinite-right-ray-omega-one-plus-one: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.NoetherianValues.cofiniteRightRay
-- cofinite-right-ray-omega-one-plus-one: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
-- cofinite-right-ray-omega-one-plus-one: sequential = false
example : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
-- cofinite-right-ray-omega-one-plus-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
-- cofinite-right-ray-omega-one-plus-one: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
-- cofinite-right-ray-omega-one-plus-one: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_unique
-- cofinite-right-ray-omega-one-plus-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.weightAtMostContinuum
-- cofinite-right-ray-omega-one-plus-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_cofiniteRight))
-- Result cofinite-right-ray-omega-one-plus-one/open-tails: Tails in open sets
noncomputable example := @TopologyByExample.CofiniteRightRayOmegaOnePlusOne.contains_tail
assert_standard_axioms TopologyByExample.CofiniteRightRayOmegaOnePlusOne.contains_tail
-- Result cofinite-right-ray-omega-one-plus-one/compact-subsets: Compactness of all subsets
noncomputable example := @TopologyByExample.CofiniteRightRayOmegaOnePlusOne.isCompact_any
assert_standard_axioms TopologyByExample.CofiniteRightRayOmegaOnePlusOne.isCompact_any
-- Result cofinite-right-ray-omega-one-plus-one/separable-images: Continuous images of separable spaces
noncomputable example := @TopologyByExample.CofiniteRightRayOmegaOnePlusOne.countable_range
assert_standard_axioms TopologyByExample.CofiniteRightRayOmegaOnePlusOne.countable_range
-- Result cofinite-right-ray-omega-one-plus-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
assert_standard_axioms TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
-- Condition nonempty of cofinite-right-ray-omega-one-plus-one
example : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    inferInstance
-- Condition nontrivial of cofinite-right-ray-omega-one-plus-one
example : Nontrivial TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    inferInstance
-- coherent-fan-times-opc-naturals
noncomputable example : TopologicalSpace (TopologyByExample.CoherentFan × OnePoint ℕ) := inferInstance
-- coherent-fan-times-opc-naturals: coherent = false
example : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CoherentFan × OnePoint ℕ)) :=
    TopologyByExample.CoreProductTransfers.coherentFanTimesOpcNaturals_not_coherentSpace
-- Condition nonempty of coherent-fan-times-opc-naturals
example : Nonempty (TopologyByExample.CoherentFan × OnePoint ℕ) :=
    ⟨(TopologyByExample.CoherentFan.q, OnePoint.infty)⟩
-- compact-franklin-rajagopalan
noncomputable example : TopologicalSpace TopologyByExample.CompactFranklinRajagopalan := inferInstance
-- compact-franklin-rajagopalan: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) :=
    TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
-- compact-franklin-rajagopalan: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) :=
    TopologyByExample.onePoint_franklinRajagopalan_not_radial
-- Condition nonempty of compact-franklin-rajagopalan
example : Nonempty TopologyByExample.CompactFranklinRajagopalan :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point := inferInstance
-- compact-t1-non-compact-open-homeo-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.inversion_fails
-- compact-t1-non-compact-open-homeo-space: compact = true
example : CompactSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space: countable = true
example : Countable TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.DispersionCardinality.compactT1_countable
-- compact-t1-non-compact-open-homeo-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_not_extremallyDisconnected
-- compact-t1-non-compact-open-homeo-space: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_locallyCompactSpace
-- compact-t1-non-compact-open-homeo-space: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.NoetherianValues.grid
-- compact-t1-non-compact-open-homeo-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.ScatteredGaps.grid
-- compact-t1-non-compact-open-homeo-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_not_semiregularSpace
-- compact-t1-non-compact-open-homeo-space: t1 = true
example : T1Space TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.CantorDoubleLimits.grid
-- Condition nonempty of compact-t1-non-compact-open-homeo-space
example : Nonempty TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    ⟨.apex⟩
-- compact-ultrafilter-doubled-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterDoubledCantor := inferInstance
-- compact-ultrafilter-doubled-cantor: baire = false
example : ¬(BaireSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_baireSpace
-- compact-ultrafilter-doubled-cantor: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.biconnectedSpace
-- compact-ultrafilter-doubled-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompactUltrafilterDoubledCantor = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.doubledCantor_card
-- compact-ultrafilter-doubled-cantor: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_coherentSpace
-- compact-ultrafilter-doubled-cantor: compact = true
example : CompactSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.compactSpace
-- compact-ultrafilter-doubled-cantor: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_countableDenseHomogeneousSpace
-- compact-ultrafilter-doubled-cantor: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.countablyTightSpace
-- compact-ultrafilter-doubled-cantor: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_firstCountableTopology
-- compact-ultrafilter-doubled-cantor: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.hasCountableDispersionSet
-- compact-ultrafilter-doubled-cantor: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_hasDispersionPoint
-- compact-ultrafilter-doubled-cantor: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_homogeneousSpace
-- compact-ultrafilter-doubled-cantor: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_locallyCompactSpace
-- compact-ultrafilter-doubled-cantor: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_locallyConnectedSpace
-- compact-ultrafilter-doubled-cantor: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.NoetherianValues.doubled
-- compact-ultrafilter-doubled-cantor: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_isMeagre_univ
-- compact-ultrafilter-doubled-cantor: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_semiregularSpace
-- compact-ultrafilter-doubled-cantor: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.separableSpace
-- compact-ultrafilter-doubled-cantor: sequential = false
example : ¬(SequentialSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_sequentialSpace
-- compact-ultrafilter-doubled-cantor: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.seqCompactSpace
-- compact-ultrafilter-doubled-cantor: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.stronglyConnectedSpace
-- compact-ultrafilter-doubled-cantor: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CantorDoubleLimits.doubled
-- compact-ultrafilter-doubled-cantor: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.compactDouble_piCharacter))
-- compact-ultrafilter-doubled-cantor: countable-network = true
example : TopologyByExample.CountableNetwork TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.compactDouble_networkWeight (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- compact-ultrafilter-doubled-cantor: gdelta-points = true
example : ∀ x : TopologyByExample.CompactUltrafilterDoubledCantor, IsGδ ({x} : Set TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.compactDouble_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- compact-ultrafilter-doubled-cantor: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.compactDouble_weight.le)
-- compact-ultrafilter-doubled-cantor: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.CompactUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.compactDouble_weight.ge))
-- Condition nonempty of compact-ultrafilter-doubled-cantor
example : Nonempty TopologyByExample.CompactUltrafilterDoubledCantor :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-doubled-cantor
example : Nontrivial TopologyByExample.CompactUltrafilterDoubledCantor :=
    inferInstance
-- connected-ostaszewski-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) := inferInstance
-- connected-ostaszewski-compactum: cardinality-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) ≤ Cardinal.continuum :=
    TopologyByExample.ConnectedOstaszewski.cardinalityAtMostContinuum
-- connected-ostaszewski-compactum: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.compactSpace
-- connected-ostaszewski-compactum: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.completelyNormalSpace
-- connected-ostaszewski-compactum: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.preconnectedSpace
-- connected-ostaszewski-compactum: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.countablyTightSpace
-- connected-ostaszewski-compactum: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_hasCountableDispersionSet required_pos_diamond
-- connected-ostaszewski-compactum: has-nontrivial-convergent-sequence = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.hasNontrivialConvergentSequence
-- connected-ostaszewski-compactum: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.hereditarilySeparableSpace
-- connected-ostaszewski-compactum: path-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_pathPreconnectedSpace required_pos_diamond
-- connected-ostaszewski-compactum: radial = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedOstaszewski.not_radialSpace
-- connected-ostaszewski-compactum: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.separableSpace
-- connected-ostaszewski-compactum: sequential = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedOstaszewski.not_sequentialSpace
-- connected-ostaszewski-compactum: sequentially-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.seqCompactSpace
-- connected-ostaszewski-compactum: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.t2Space
-- connected-ostaszewski-compactum: totally-path-disconnected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_totallyPathDisconnectedSpace required_pos_diamond
-- connected-ostaszewski-compactum: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.weightAtMostContinuum
-- Condition nonempty of connected-ostaszewski-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.instNonempty required_pos_diamond
-- Condition nontrivial of connected-ostaszewski-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.instNontrivial required_pos_diamond
-- countable-subsets-omega-one-times-omega-one
noncomputable example : TopologicalSpace (TopologyByExample.CountableSubsetsOmegaOne × TopologyByExample.OmegaOne) := inferInstance
-- countable-subsets-omega-one-times-omega-one: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CountableSubsetsOmegaOne × TopologyByExample.OmegaOne)) :=
    TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
-- deleted-fort-cube
noncomputable example : TopologicalSpace TopologyByExample.Spaces.DeletedFortCube.Space := inferInstance
-- deleted-fort-cube: cardinality-c = true
example : Cardinal.mk TopologyByExample.Spaces.DeletedFortCube.Space = Cardinal.continuum :=
    TopologyByExample.Spaces.DeletedFortCube.cardinality_continuum
-- deleted-fort-cube: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_countablyParacompactSpace
-- deleted-fort-cube: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_dimAtMostOneSpace
-- deleted-fort-cube: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.BasicSeparation.deletedFortCube_not_firstCountable
-- deleted-fort-cube: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.frechetUrysohnSpace
-- deleted-fort-cube: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.locallyCompactSpace
-- deleted-fort-cube: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.metacompactSpace
-- deleted-fort-cube: normal = false
example : ¬(NormalSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_normalSpace
-- deleted-fort-cube: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_pseudocompactSpace
-- deleted-fort-cube: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.ScatteredGaps.fort
-- deleted-fort-cube: t2 = true
example : T2Space TopologyByExample.Spaces.DeletedFortCube.Space :=
    inferInstance
-- deleted-fort-cube: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.zeroDimensionalSpace
-- deleted-fort-cube: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Spaces.DeletedFortCube.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_cellularity))
-- deleted-fort-cube: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.Spaces.DeletedFortCube.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_extent))
-- deleted-fort-cube: gdelta-points = false
example : ¬(∀ x : TopologyByExample.Spaces.DeletedFortCube.Space, IsGδ ({x} : Set TopologyByExample.Spaces.DeletedFortCube.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- deleted-fort-cube: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.deletedFort_piCharacter_le_aleph0 (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- fan-block-tree
noncomputable example : TopologicalSpace TopologyByExample.FanTree.Space := inferInstance
-- fan-block-tree: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.FanTree.Space) :=
    TopologyByExample.FanTree.not_four
-- fan-block-tree: countably-infinite = true
example : Cardinal.mk TopologyByExample.FanTree.Space = Cardinal.aleph0 :=
    TopologyByExample.FanTree.size
-- fan-block-tree: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.FanTree.Space) :=
    TopologyByExample.FanTree.not_locally_connected
-- fan-block-tree: t1 = true
example : T1Space TopologyByExample.FanTree.Space :=
    inferInstance
-- fan-block-tree: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FanTree.Space :=
    TopologyByExample.FanTree.unique
-- Result fan-block-tree/translations: Every homeomorphism is a left translation
noncomputable example := @TopologyByExample.FanTree.translations
assert_standard_axioms TopologyByExample.FanTree.translations
-- Result fan-block-tree/rows: Convergence along rows
noncomputable example := @TopologyByExample.FanTree.tends
assert_standard_axioms TopologyByExample.FanTree.tends
-- Result fan-block-tree/diagonal: Closed diagonals in the fan at the identity
noncomputable example := @TopologyByExample.FanTree.diagonal
assert_standard_axioms TopologyByExample.FanTree.diagonal
-- Condition nonempty of fan-block-tree
example : Nonempty TopologyByExample.FanTree.Space :=
    inferInstance
-- Condition nontrivial of fan-block-tree
example : Nontrivial TopologyByExample.FanTree.Space :=
    inferInstance
-- fedorchuk-77-conn
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-conn: cardinality-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77Conn.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: compact = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: connected = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.preconnectedSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: contains-beta-nat = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: countable-chain-condition = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Fedorchuk77Conn.not_ccc required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: countable-tightness = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: has-nontrivial-convergent-sequence = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: t2 = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: weight-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-conn
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-conn
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-cone-measure-algebra
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-measure-algebra: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.compactSpace
-- fedorchuk-cone-measure-algebra: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.preconnectedSpace
-- fedorchuk-cone-measure-algebra: contains-beta-nat = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.containsBetaNat
-- fedorchuk-cone-measure-algebra: countable-chain-condition = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeMeasureAlgebra.ccc
-- fedorchuk-cone-measure-algebra: f-space = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_fSpace
-- fedorchuk-cone-measure-algebra: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-measure-algebra: separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_separableSpace
-- fedorchuk-cone-measure-algebra: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.t2Space
-- fedorchuk-cone-measure-algebra: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-measure-algebra
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.nonempty
-- Condition nontrivial of fedorchuk-cone-measure-algebra
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.nontrivial
-- finite-support-extension-discrete-reals
noncomputable example : TopologicalSpace (TopologyByExample.FiniteSupportExtension (WithDiscreteTopology ℝ)) := inferInstance
-- Condition nonempty of finite-support-extension-discrete-reals
example : Nonempty (TopologyByExample.FiniteSupportExtension (WithDiscreteTopology ℝ)) :=
    inferInstance
-- franklin-rajagopalan-initial-plus-naturals
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) := inferInstance
-- homogeneous-cellularity-aleph-one
noncomputable example : TopologicalSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
-- homogeneous-cellularity-aleph-one: compact = true
example : CompactSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: connected = false
example : ¬(PreconnectedSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_preconnected
-- homogeneous-cellularity-aleph-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
-- homogeneous-cellularity-aleph-one: finite = false
example : ¬(Finite TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_finite
-- homogeneous-cellularity-aleph-one: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: t2 = true
example : T2Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_torsionHomeomorphismGroup
-- homogeneous-cellularity-aleph-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- Result homogeneous-cellularity-aleph-one/cellularity-and-weight: Cellularity $\aleph_1$ and weight $2^{\aleph_1}$
noncomputable example := @TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
assert_standard_axioms TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
-- Condition nonempty of homogeneous-cellularity-aleph-one
example : Nonempty TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- incidence-chain
noncomputable example : TopologicalSpace TopologyByExample.IncidenceChain.Space := inferInstance
-- incidence-chain: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.IncidenceChain.Space) :=
    TopologyByExample.IncidenceChain.not_countablyParacompact
-- incidence-chain: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IncidenceChain.Space) :=
    TopologyByExample.IncidenceChain.not_functionallyHausdorff
-- incidence-chain: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.IncidenceChain.Space) :=
    TopologyByExample.IncidenceChain.not_metaLindelof
-- incidence-chain: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.IncidenceChain.Space) :=
    TopologyByExample.IncidenceChain.not_pseudonormal
-- incidence-chain: regular = true
example : RegularSpace TopologyByExample.IncidenceChain.Space :=
    inferInstance
-- incidence-chain: sigma-locally-finite-k-network = true
example : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.IncidenceChain.Space :=
    inferInstance
-- incidence-chain: t1 = true
example : T1Space TopologyByExample.IncidenceChain.Space :=
    inferInstance
-- Result incidence-chain/meeting-neighbourhoods: Neighbourhoods of a sequence of vertices
noncomputable example := @TopologyByExample.IncidenceChain.intersects
assert_standard_axioms TopologyByExample.IncidenceChain.intersects
-- Result incidence-chain/common-end-values: Equal values at the ends
noncomputable example := @TopologyByExample.IncidenceChain.same_ends
assert_standard_axioms TopologyByExample.IncidenceChain.same_ends
-- Condition nonempty of incidence-chain
example : Nonempty TopologyByExample.IncidenceChain.Space :=
    inferInstance
-- Condition nontrivial of incidence-chain
example : Nontrivial TopologyByExample.IncidenceChain.Space :=
    inferInstance
-- jia-dcpo
noncomputable example : TopologicalSpace TopologyByExample.JiaDcpo := inferInstance
-- jia-dcpo: baire = false
example : ¬(BaireSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_baireSpace
-- jia-dcpo: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_biconnectedSpace
-- jia-dcpo: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_coherentSpace
-- jia-dcpo: compact = false
example : ¬(CompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_compactSpace
-- jia-dcpo: countable = true
example : Countable TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_countablyMetacompactSpace
-- jia-dcpo: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_frechetUrysohnSpace
-- jia-dcpo: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_limitPointCompact
-- jia-dcpo: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.JiaDcpo :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_locallyPathConnectedSpace
-- jia-dcpo: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_soberSpace
-- jia-dcpo: t0 = true
example : T0Space TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_weaklyLocallyCompactSpace
-- jia-dcpo: well-filtered = true
example : TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo :=
    TopologyByExample.JiaDcpo.wellFilteredSpace
-- Condition nonempty of jia-dcpo
example : Nonempty TopologyByExample.JiaDcpo :=
    inferInstance
-- Condition nontrivial of jia-dcpo
example : Nontrivial TopologyByExample.JiaDcpo :=
    inferInstance
-- khalimsky-baire-tree
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyBaireTree := inferInstance
-- khalimsky-baire-tree: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.KhalimskyBaireTree) :=
    TopologyByExample.KhalimskyBaireTree.not_menger
-- khalimsky-baire-tree: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyBaireTree :=
    TopologyByExample.KhalimskyBaireTree.instStronglyConnectedSpace
-- khalimsky-baire-tree: strongly-paracompact = true
example : TopologyByExample.StronglyParacompactSpace TopologyByExample.KhalimskyBaireTree :=
    TopologyByExample.KhalimskyBaireTree.instStronglyParacompactSpace
-- khalimsky-baire-tree: t0 = true
example : T0Space TopologyByExample.KhalimskyBaireTree :=
    TopologyByExample.KhalimskyBaireTree.instT0Space
-- khalimsky-baire-tree: t1 = false
example : ¬(T1Space TopologyByExample.KhalimskyBaireTree) :=
    TopologyByExample.KhalimskyBaireTree.not_t1Space
-- Condition nonempty of khalimsky-baire-tree
example : Nonempty TopologyByExample.KhalimskyBaireTree :=
    inferInstance
-- Condition nontrivial of khalimsky-baire-tree
example : Nontrivial TopologyByExample.KhalimskyBaireTree :=
    inferInstance
-- klein-bottle-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × unitInterval) := inferInstance
-- klein-bottle-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CWKleinBottle × unitInterval)) :=
    TopologyByExample.CWKleinBottle.cylinder_not_homogeneous
-- large-rigid-dyadic-continuum
noncomputable example : TopologicalSpace TopologyByExample.RigidCubeQuotient.Continuum := inferInstance
-- large-rigid-dyadic-continuum: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.injectivelyPathConnectedSpace
-- large-rigid-dyadic-continuum: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.RigidCubeQuotient.Continuum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_cardinalityAtMostTwoToContinuum
-- large-rigid-dyadic-continuum: compact = true
example : CompactSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    inferInstance
-- large-rigid-dyadic-continuum: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.containsBetaNat
-- large-rigid-dyadic-continuum: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.dyadic
-- large-rigid-dyadic-continuum: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.no_dispersion
-- large-rigid-dyadic-continuum: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.locallyInjectivelyPathConnectedSpace
-- large-rigid-dyadic-continuum: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.locallyPathConnected
-- large-rigid-dyadic-continuum: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.rigid
-- large-rigid-dyadic-continuum: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_secondCountableTopology
-- large-rigid-dyadic-continuum: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_separableSpace
-- large-rigid-dyadic-continuum: t2 = true
example : T2Space TopologyByExample.RigidCubeQuotient.Continuum :=
    inferInstance
-- lex-omega1-times-int-top
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop := inferInstance
-- lex-omega1-times-int-top: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.lexTop_almostDiscrete
-- lex-omega1-times-int-top: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_anticompact
-- lex-omega1-times-int-top: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_cardLeTwoPowC
-- Case 1 of lex-omega1-times-int-top/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 2 of lex-omega1-times-int-top/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 1 of lex-omega1-times-int-top/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 2 of lex-omega1-times-int-top/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- lex-omega1-times-int-top: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop) :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_not_extremallyDisconnected
-- lex-omega1-times-int-top: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop) :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_not_firstCountable
-- lex-omega1-times-int-top: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_hereditarilyParacompact
-- lex-omega1-times-int-top: lindelof = true
example : LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_lindelof
-- lex-omega1-times-int-top: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop, @OrderTopology TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop _ o.toPreorder :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_linearlyOrderable
-- Condition nonempty of lex-omega1-times-int-top
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    inferInstance
-- lexicographic-integer-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
-- lexicographic-integer-omega-one: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.admitsGroup
-- lexicographic-integer-omega-one: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
-- lexicographic-integer-omega-one: baire = true
example : BaireSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instBaireSpace
-- lexicographic-integer-omega-one: cardinality-aleph-one = false
example : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_power TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
-- lexicographic-integer-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_atMost
-- Case 1 of lexicographic-integer-omega-one/cardinality-c: continuum-power-aleph-one → cardinality-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_continuum
-- Case 2 of lexicographic-integer-omega-one/cardinality-c: ~continuum-power-aleph-one → cardinality-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_not_continuum
-- lexicographic-integer-omega-one: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
-- lexicographic-integer-omega-one: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
-- lexicographic-integer-omega-one: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_extremallyDisconnected
-- lexicographic-integer-omega-one: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.CoverMore.lex
-- lexicographic-integer-omega-one: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
-- lexicographic-integer-omega-one: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder :=
    TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
-- lexicographic-integer-omega-one: p-space = true
example : TopologyByExample.PSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.pSpace
-- lexicographic-integer-omega-one: paracompact = true
example : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
-- lexicographic-integer-omega-one: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
-- lexicographic-integer-omega-one: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_scattered
-- lexicographic-integer-omega-one: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.StronglyChoquetSpace.lex
-- lexicographic-integer-omega-one: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
-- lexicographic-integer-omega-one: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.RadialMore.lex
-- lexicographic-integer-omega-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
-- Result lexicographic-integer-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
-- Result lexicographic-integer-omega-one/continuum-cardinality: When the cardinality is continuum
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
-- Condition nonempty of lexicographic-integer-omega-one
example : Nonempty TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- Condition nontrivial of lexicographic-integer-omega-one
example : Nontrivial TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- lexicographic-plane
noncomputable example : TopologicalSpace TopologyByExample.LexicographicPlane.X := inferInstance
-- lexicographic-plane: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.LexicographicPlane.X :=
    TopologyByExample.LexicographicPlane.admitsTopologicalGroupStructure_X
-- lexicographic-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicPlane.X) :=
    TopologyByExample.LexicographicPlane.not_hasCountableDispersionSet_X
-- lexicographic-plane: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LexicographicPlane.X, @OrderTopology TopologyByExample.LexicographicPlane.X _ o.toPreorder :=
    TopologyByExample.LexicographicPlane.linearlyOrderable_X
-- lexicographic-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicPlane.X = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_lexPlane
-- lexicographic-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicPlane.X :=
    TopologyByExample.Cardinals.character_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.character_lexPlane)
-- lexicographic-plane: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicPlane.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_lexPlane))
-- lexicographic-plane: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.LexicographicPlane.X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.extent_lexPlane))
-- Condition nonempty of lexicographic-plane
example : Nonempty TopologyByExample.LexicographicPlane.X :=
    inferInstance
-- Condition nontrivial of lexicographic-plane
example : Nontrivial TopologyByExample.LexicographicPlane.X :=
    inferInstance
-- list-wedge-solomon-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Solomon := inferInstance
-- list-wedge-solomon-bouquet: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ListWedge.Solomon) :=
    TopologyByExample.ListWedge.Solomon.not_countablyMetacompactSpace
-- list-wedge-solomon-bouquet: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Solomon) :=
    TopologyByExample.ListWedge.Solomon.not_fixedPointProperty
-- list-wedge-solomon-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- list-wedge-solomon-bouquet: t1 = true
example : T1Space TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- Condition nonempty of list-wedge-solomon-bouquet
example : Nonempty TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- luzin-compact-s-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) := inferInstance
-- luzin-compact-s-space: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCompactS.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.LuzinCompactS.cardinalityAtMostContinuum
-- luzin-compact-s-space: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCompactS.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.luzinCompactS_cardinalityContinuum required_pos_ch
-- luzin-compact-s-space: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.compactSpace
-- luzin-compact-s-space: completely-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.completelyNormalSpace
-- luzin-compact-s-space: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.firstCountableTopology
-- luzin-compact-s-space: hereditarily-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_hereditarilyParacompactSpace
-- luzin-compact-s-space: hereditarily-separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.hereditarilySeparableSpace
-- luzin-compact-s-space: perfectly-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_perfectlyNormalSpace
-- luzin-compact-s-space: scattered = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_scatteredSpace
-- luzin-compact-s-space: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.separableSpace
-- luzin-compact-s-space: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.t2Space
-- luzin-compact-s-space: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.weightAtMostContinuum
-- luzin-compact-s-space: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.zeroDimensionalSpace
-- Condition nonempty of luzin-compact-s-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.nonempty
-- Condition nontrivial of luzin-compact-s-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.nontrivial
-- many-chains-top-scott
noncomputable example : TopologicalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := inferInstance
-- many-chains-top-scott: baire = true
example : BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.baire
-- many-chains-top-scott: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_biconnectedSpace
-- many-chains-top-scott: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.coherent
-- many-chains-top-scott: compact = false
example : ¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_compact
-- many-chains-top-scott: core-compact = false
example : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_coreCompactSpace
-- many-chains-top-scott: countable = true
example : Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- many-chains-top-scott: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.MediumCluster10.manyChainsTop_frechetUrysohnSpace
-- many-chains-top-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.hyperconnected
-- many-chains-top-scott: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_limitPointCompact
-- many-chains-top-scott: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.MediumCluster10.manyChainsTop_locallyPathConnectedSpace
-- many-chains-top-scott: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_scatteredSpace
-- many-chains-top-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.scottTopologySpace
-- many-chains-top-scott: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.sober
-- many-chains-top-scott: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_weaklyLocallyCompactSpace
-- Condition nonempty of many-chains-top-scott
example : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- Condition nontrivial of many-chains-top-scott
example : Nontrivial TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- metric-port-bouquet-balogh
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) := inferInstance
-- metric-port-bouquet-balogh: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.biconnectedSpace required_pos_ch
-- metric-port-bouquet-balogh: completely-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.completelyNormalSpace required_pos_ch
-- metric-port-bouquet-balogh: countable-chain-condition = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_ccc required_pos_ch
-- metric-port-bouquet-balogh: countably-metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghOnly.not_countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-balogh: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghOnly.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-balogh: second-category = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-balogh: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-balogh: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-balogh
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-balogh
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.nontrivial required_pos_ch
-- nat-two-tops-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NatTwoTopsAlexSpace := inferInstance
-- nat-two-tops-alexandrov: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
-- nat-two-tops-alexandrov: baire = true
example : BaireSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
-- nat-two-tops-alexandrov: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.natTwoTopsAlexSpace_completelyNormalSpace
-- nat-two-tops-alexandrov: countable = true
example : Countable TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instCountable
-- nat-two-tops-alexandrov: d-space = false
example : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
-- nat-two-tops-alexandrov: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.natTwoTopsAlexSpace_not_extremallyDisconnected
-- nat-two-tops-alexandrov: finite = false
example : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_finite
-- nat-two-tops-alexandrov: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.hasIsolatedPoint
-- nat-two-tops-alexandrov: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_preirreducibleSpace
-- nat-two-tops-alexandrov: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
-- nat-two-tops-alexandrov: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.natTwoTopsAlexSpace_pathPreconnectedSpace
-- nat-two-tops-alexandrov: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
-- nat-two-tops-alexandrov: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.natTwoTopsAlexSpace_not_semiregularSpace
-- nat-two-tops-alexandrov: t0 = true
example : T0Space TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instT0Space
-- nat-two-tops-alexandrov: t1 = false
example : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
-- nat-two-tops-alexandrov: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.ultraconnectedSpace
-- Condition nonempty of nat-two-tops-alexandrov
example : Nonempty TopologyByExample.NatTwoTopsAlexSpace :=
    inferInstance
-- omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOne := inferInstance
-- omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.omegaOne
-- omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOne_cardinalityAtMostTwoToContinuum
-- omega-one: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.OmegaOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 1 of omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 2 of omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 1 of omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 2 of omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- omega-one: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_compactSpace
-- omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOne.not_countableChainCondition
-- omega-one: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne :=
    TopologyByExample.PointGames.omegaOne.2
-- omega-one: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_finiteRank
-- omega-one: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.omegaOne_not_finitelyManyOrbits
-- omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.instFirstCountableTopology
-- omega-one: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder :=
    TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
-- omega-one: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.locallyCountable
-- omega-one: omega-bounded = true
example : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) :=
    TopologyByExample.OmegaOne.omegaBounded
-- omega-one: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.ordinalTopology
-- omega-one: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_perfectlyNormalSpace
-- omega-one: proximal = true
example : TopologyByExample.ProximalSpace TopologyByExample.OmegaOne :=
    TopologyByExample.PointGames.omegaOne.1
-- omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.scatteredSpace
-- omega-one: shrinking = true
example : TopologyByExample.ShrinkingSpace TopologyByExample.OmegaOne :=
    TopologyByExample.SatV2.shrinkingSpace_omegaOne
-- omega-one: ultranormal = true
example : TopologyByExample.UltranormalSpace TopologyByExample.OmegaOne :=
    TopologyByExample.SatV3.omegaOne_ultranormalSpace
-- omega-one: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
-- omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
-- Result omega-one/uncountable: The space is uncountable
noncomputable example := @TopologyByExample.OmegaOne.instUncountable
assert_standard_axioms TopologyByExample.OmegaOne.instUncountable
-- Result omega-one/initial-segments-countable: Initial segments are countable
noncomputable example := @TopologyByExample.OmegaOne.countable_Iio
assert_standard_axioms TopologyByExample.OmegaOne.countable_Iio
-- Result omega-one/countable-sets-bounded: Countable sets are bounded above
noncomputable example := @TopologyByExample.OmegaOne.bddAbove_of_countable
assert_standard_axioms TopologyByExample.OmegaOne.bddAbove_of_countable
-- Result omega-one/no-greatest-element: There is no greatest element
noncomputable example := @TopologyByExample.OmegaOne.instNoMaxOrder
assert_standard_axioms TopologyByExample.OmegaOne.instNoMaxOrder
-- Result omega-one/closed-initial-segments-compact: Closed initial segments are compact
noncomputable example := @TopologyByExample.OmegaOne.isCompact_Iic
assert_standard_axioms TopologyByExample.OmegaOne.isCompact_Iic
-- Result omega-one/closed-initial-segments-open: Closed initial segments are open
noncomputable example := @TopologyByExample.OmegaOne.isOpen_Iic
assert_standard_axioms TopologyByExample.OmegaOne.isOpen_Iic
-- Result omega-one/closed-sets-of-isolated-points-bounded: A closed set of isolated points is bounded
noncomputable example := @TopologyByExample.OmegaOne.bddAbove_of_isClosed
assert_standard_axioms TopologyByExample.OmegaOne.bddAbove_of_isClosed
-- Result omega-one/product-with-successor-not-normal: $\omega_1 \times (\omega_1 + 1)$ is not normal
noncomputable example := @TopologyByExample.OmegaOne.not_normalSpace_prod_withTop
assert_standard_axioms TopologyByExample.OmegaOne.not_normalSpace_prod_withTop
-- Result omega-one/interleaving-unbounded-sets: Two unbounded sets interleave below a limit
noncomputable example := @TopologyByExample.OmegaOne.exists_isSuccLimit_of_not_bddAbove
assert_standard_axioms TopologyByExample.OmegaOne.exists_isSuccLimit_of_not_bddAbove
-- Result omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.omegaOne
assert_standard_axioms TopologyByExample.OrdinalCardinalities.omegaOne
-- Result omega-one/coherent-sequence: A coherent sequence of finite-to-one functions
noncomputable example := @TopologyByExample.OmegaOne.coherentSeq_spec
assert_standard_axioms TopologyByExample.OmegaOne.coherentSeq_spec
-- Result omega-one/eventually-constant: Continuous functions on $\omega_1$ are eventually constant
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
-- Condition nonempty of omega-one
example : Nonempty TopologyByExample.OmegaOne :=
    inferInstance
-- Condition nontrivial of omega-one
example : Nontrivial TopologyByExample.OmegaOne :=
    inferInstance
-- omega-one-tail-poset-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailPosetIndiscrete := inferInstance
-- omega-one-tail-poset-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_injectivelyPathConnectedSpace
-- omega-one-tail-poset-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_biconnectedSpace
-- omega-one-tail-poset-indiscrete: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-poset-indiscrete/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-poset-indiscrete/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-poset-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-poset-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- omega-one-tail-poset-indiscrete: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.not_coherent
-- omega-one-tail-poset-indiscrete: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_compactSpace
-- omega-one-tail-poset-indiscrete: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_completelyNormalSpace
-- omega-one-tail-poset-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-poset-indiscrete: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.countablyCompactSpace
-- omega-one-tail-poset-indiscrete: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-poset-indiscrete: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.firstCountable
-- omega-one-tail-poset-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-poset-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-poset-indiscrete: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-poset-indiscrete: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.hyperconnected
-- omega-one-tail-poset-indiscrete: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.locallyCompact
-- omega-one-tail-poset-indiscrete: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.locallyPathConnectedSpace
-- omega-one-tail-poset-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-poset-indiscrete: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailPosetIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-poset-indiscrete: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_regularSpace
-- omega-one-tail-poset-indiscrete: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.secondCategory
-- omega-one-tail-poset-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-poset-indiscrete: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.separable
-- omega-one-tail-poset-indiscrete: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-poset-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_t0Space
-- omega-one-tail-poset-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.ultraconnectedSpace
-- omega-one-tail-poset-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-poset-indiscrete: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-poset-indiscrete: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-poset-indiscrete
example : Nonempty TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-poset-indiscrete
example : Nontrivial TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.nontrivial
-- open-long-ray-upper
noncomputable example : TopologicalSpace (Topology.WithUpperSet TopologyByExample.OpenLongRay) := inferInstance
-- member open-long-ray-upper of closed-ray-topologies: hypothesis no-top, countable-bounded; witness X := TopologyByExample.OpenLongRay
noncomputable example : LinearOrder TopologyByExample.OpenLongRay := inferInstance
example : NoMaxOrder TopologyByExample.OpenLongRay :=
    inferInstance
example : ∀ s : Set TopologyByExample.OpenLongRay, s.Countable → BddAbove s :=
    fun _ hs ↦ TopologyByExample.OpenLongRay.bddAbove_of_countable hs
-- open-long-ray-upper: alexandrov = true, from closed-ray-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    AlexandrovDiscrete (Topology.WithUpperSet X) := by
  exact inferInstance
-- open-long-ray-upper: baire = true, from closed-ray-topologies/baire, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    BaireSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded
-- open-long-ray-upper: hereditarily-connected = true, from closed-ray-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet X) := by
  exact TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace
-- open-long-ray-upper: nonempty = true, from closed-ray-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    Nonempty (Topology.WithUpperSet X) := by
  have h_nonempty : Nonempty X := TopologyByExample.RightOrderTopologies.nonempty_of_countable_bddAbove h_countable_bounded
  exact inferInstance
-- open-long-ray-upper: has-countable-dispersion-set = false, from closed-ray-topologies/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpperSet X)) := by
  exact TopologyByExample.FamilyMainClosures.closedRay_not_hasCountableDispersionSet h_countable_bounded
-- open-long-ray-upper: has-generic-point = false, from closed-ray-topologies/not-has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_hasGenericPoint
-- open-long-ray-upper: separable = false, from closed-ray-topologies/not-separable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded
-- open-long-ray-upper: t0 = true, from closed-ray-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    T0Space (Topology.WithUpperSet X) := by
  exact inferInstance
-- open-long-ray-upper: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.hfpp
-- open-long-ray-upper: homogeneous = true
example : TopologyByExample.HomogeneousSpace (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.homogeneous
-- open-long-ray-upper: t1 = false
example : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    TopologyByExample.OpenLongRayUpper.not_t1
-- open-long-ray-upper: cardinality-c = true
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OpenLongRay) = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_openLongRayUpper
-- open-long-ray-upper: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_openLongRayUpper.le)
-- open-long-ray-upper: second-countable = false
example : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.weight_openLongRayUpper.ge))
-- open-long-ray-upper: hereditarily-lindelof = true
example : HereditarilyLindelofSpace (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.hereditaryLindelof_countable_iff.mp (TopologyByExample.Cardinals.Standard.hereditaryLindelof_openLongRayUpper)
-- open-long-ray-upper: countable-network = false
example : ¬(TopologyByExample.CountableNetwork (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    mt TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.networkWeight_openLongRayUpper.ge))
-- Condition nontrivial of open-long-ray-upper
example : Nontrivial (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.nontrivial
-- plane
noncomputable example : TopologicalSpace (ℝ × ℝ) := inferInstance
-- plane: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
-- plane: contractible = true
example : ContractibleSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_contractible
-- plane: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
-- plane: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
-- plane: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
-- plane: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_finiteDimensional
-- plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
-- plane: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) :=
    TopologyByExample.LocalOrder.plane
-- plane: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × ℝ) :=
    TopologyByExample.HomeoGroups.plane_slh
-- Result plane/punctured-plane-path-connected: The plane minus a point is path connected
noncomputable example := @TopologyByExample.Plane.isPathConnected_compl_singleton
assert_standard_axioms TopologyByExample.Plane.isPathConnected_compl_singleton
-- Result plane/not-homeomorphic-to-line: Not homeomorphic to the real line
noncomputable example := @TopologyByExample.Plane.isEmpty_homeomorph_real
assert_standard_axioms TopologyByExample.Plane.isEmpty_homeomorph_real
-- Result plane/homeomorphic-to-complex-plane: Homeomorphic to the complex plane
noncomputable example := @TopologyByExample.Plane.nonempty_homeomorph_complex
assert_standard_axioms TopologyByExample.Plane.nonempty_homeomorph_complex
-- pointed-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.PointedRationalExtension := inferInstance
-- pointed-rational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedRationalExtension.denseTrace
-- pointed-rational-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.PointedRationalExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- pointed-rational-extension: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.PointedRationalExtension, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.PointedRationalExtension.exists_closed_discrete_continuum_le
-- pointed-rational-extension: connected = true
example : PreconnectedSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.preconnectedSpace
-- pointed-rational-extension: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.countablyMetacompactSpace
-- pointed-rational-extension: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.cutPointSpace
-- pointed-rational-extension: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.PointedRationalExtension :=
    TopologyByExample.Develop.pointed
-- pointed-rational-extension: first-countable = true
example : FirstCountableTopology TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.firstCountableTopology
-- pointed-rational-extension: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_fixedPointProperty
-- pointed-rational-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.PointedRationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.pointedRationalExtension_hasCountableDispersionSet
-- pointed-rational-extension: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.rational_homogeneous
-- pointed-rational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_locallyConnectedSpace
-- pointed-rational-extension: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.locallyCountable
-- pointed-rational-extension: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.LocalMore.pointed
-- pointed-rational-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_pseudocompactSpace
-- pointed-rational-extension: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.PointedRationalExtension)) :=
    TopologyByExample.PointedRationalExtension.not_not_isMeagre_univ
-- pointed-rational-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_semiregularSpace
-- pointed-rational-extension: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.separableSpace
-- pointed-rational-extension: sigma-connected = false
example : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.RadialMore.pointed
-- pointed-rational-extension: sigma-locally-finite-k-network = true
example : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.sigmaLocallyFiniteKNetwork
-- pointed-rational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.submetrizableSpace
-- pointed-rational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.totallyPathDisconnectedSpace
-- Result pointed-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedRationalExtension.closure_eq
-- Result pointed-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of pointed-rational-extension
example : Nonempty TopologyByExample.PointedRationalExtension :=
    inferInstance
-- radial-interval
noncomputable example : TopologicalSpace TopologyByExample.RadialInterval := inferInstance
-- radial-interval: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval) :=
    TopologyByExample.Alpha.radial
-- radial-interval: baire = true
example : BaireSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialInterval = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-interval: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
-- radial-interval: contractible = true
example : ContractibleSpace TopologyByExample.RadialInterval :=
    TopologyByExample.HomotopyMore.radialInterval
-- radial-interval: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.RadialInterval :=
    TopologyByExample.CutMore.interval
-- radial-interval: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RadialInterval :=
    TopologyByExample.CWComplexes.radialInterval_cw
-- radial-interval: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_firstCountableTopology
-- radial-interval: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_fixedPointProperty
-- radial-interval: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.frechet
-- radial-interval: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialInterval) :=
    TopologyByExample.TailCleanupMainClosures.radialInterval_not_hasCountableDispersionSet
-- radial-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_homogeneous
-- radial-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.locallyInjectivelyPathConnectedSpace
-- radial-interval: paracompact = true
example : ParacompactSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.RadialInterval :=
    TopologyByExample.SeparableCompression.interval
-- radial-interval: sigma-locally-finite-k-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_sigmaLocallyFiniteKNetwork
-- radial-interval: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.sigmaLocallyFiniteNetwork
-- radial-interval: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.RadialInterval :=
    TopologyByExample.StronglyChoquetSpace.radial
-- radial-interval: t1 = true
example : T1Space TopologyByExample.RadialInterval :=
    inferInstance
-- Result radial-interval/wedge: The radial interval topology is the wedge of the lines through the origin
noncomputable example := @TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
assert_standard_axioms TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
-- Condition nonempty of radial-interval
example : Nonempty TopologyByExample.RadialInterval :=
    inferInstance
-- ray-extension-comb
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionComb := inferInstance
-- ray-extension-comb: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.injectivelyPathConnectedSpace
-- ray-extension-comb: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_biconnectedSpace
-- ray-extension-comb: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.coherentSpace
-- ray-extension-comb: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.completelyNormalSpace
-- ray-extension-comb: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_countablyMetacompactSpace
-- ray-extension-comb: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_hasCountableDispersionSet
-- ray-extension-comb: locally-compact = true
example : LocallyCompactSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.locallyCompactSpace
-- ray-extension-comb: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_locallyConnectedSpace
-- ray-extension-comb: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_locallyRelativelyCompactSpace
-- ray-extension-comb: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_scatteredSpace
-- ray-extension-comb: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_isMeagre_univ
-- ray-extension-comb: second-countable = true
example : SecondCountableTopology TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.secondCountableTopology
-- ray-extension-comb: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_semiregularSpace
-- ray-extension-comb: t0 = true
example : T0Space TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.t0Space
-- ray-extension-comb: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.ultraconnectedSpace
-- Condition nonempty of ray-extension-comb
example : Nonempty TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.nonempty
-- Condition nontrivial of ray-extension-comb
example : Nontrivial TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.nontrivial
-- refined-generic-luzin
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.LuzinDeletion.Space := inferInstance
-- refined-generic-luzin: countable-sets-closed = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountableSetsClosed TopologyByExample.LuzinDeletion.Space :=
    TopologyByExample.LuzinDeletion.closed
-- refined-generic-luzin: omega-rothberger = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.LuzinDeletion.Space :=
    TopologyByExample.LuzinDeletion.omega required_pos_ch
-- refined-generic-luzin: strategically-menger = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LuzinDeletion.Space) :=
    TopologyByExample.LuzinDeletion.not_strategic required_pos_ch
-- Condition nonempty of refined-generic-luzin
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.LuzinDeletion.Space :=
    TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch
-- Condition nontrivial of refined-generic-luzin
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.LuzinDeletion.Space :=
    TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch
-- rsw-space
noncomputable example : TopologicalSpace TopologyByExample.RSWSpace := inferInstance
-- rsw-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_compactOpenHomeoGroup
-- rsw-space: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_completelyMetrizable
-- rsw-space: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_countableDenseHomogeneous
-- rsw-space: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_hasIsolatedPoint
-- rsw-space: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_rigid
-- rsw-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_separable
-- rsw-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_totallySeparated
-- rsw-space: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
-- Condition nonempty of rsw-space
example : Nonempty TopologyByExample.RSWSpace :=
    @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
-- Condition nontrivial of rsw-space
example : Nontrivial TopologyByExample.RSWSpace :=
    not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance
-- rudin-manifold
noncomputable example : TopologicalSpace TopologyByExample.RudinManifold.Space := inferInstance
-- rudin-manifold: locally-n-euclidean = true
example : TopologyByExample.LocalModels.Fixed false TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.locally_euclidean
-- rudin-manifold: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.RudinManifold.Space) :=
    TopologyByExample.RudinManifold.not_locally_orderable
-- rudin-manifold: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinManifold.Space) :=
    TopologyByExample.RudinManifold.not_metrizable
-- rudin-manifold: normal-hausdorff = true
example : NormalSpace TopologyByExample.RudinManifold.Space ∧ T2Space TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.normal_hausdorff
-- rudin-manifold: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.separable
-- Condition nonempty of rudin-manifold
example : Nonempty TopologyByExample.RudinManifold.Space :=
    inferInstance
-- Condition nontrivial of rudin-manifold
example : Nontrivial TopologyByExample.RudinManifold.Space :=
    inferInstance
-- spine-of-two-ended-quadrants
noncomputable example : TopologicalSpace TopologyByExample.SpineOfQuadrants := inferInstance
-- spine-of-two-ended-quadrants: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.SpineOfQuadrants :=
    TopologyByExample.SpineOfQuadrants.embeddedArcConnected
-- spine-of-two-ended-quadrants: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.SpineOfQuadrants) :=
    TopologyByExample.SpineOfQuadrants.not_locallyHausdorffSpace
-- spine-of-two-ended-quadrants: semi-hausdorff = true
example : TopologyByExample.SemiHausdorffSpace TopologyByExample.SpineOfQuadrants :=
    TopologyByExample.SpineOfQuadrants.semiHausdorffSpace
-- spine-of-two-ended-quadrants: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SpineOfQuadrants) :=
    TopologyByExample.SpineOfQuadrants.not_uniqueSequentialLimitsSpace
-- Condition nonempty of spine-of-two-ended-quadrants
example : Nonempty TopologyByExample.SpineOfQuadrants :=
    inferInstance
-- stone-cech-two-to-c
noncomputable example : TopologicalSpace (Ultrafilter (Set ℝ)) := inferInstance
-- stone-cech-two-to-c: compact = true
example : CompactSpace (Ultrafilter (Set ℝ)) :=
    inferInstance
-- stone-cech-two-to-c: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density (Ultrafilter (Set ℝ)) ≤ Cardinal.continuum) :=
    TopologyByExample.StoneCechNaturals.large_density
-- stone-cech-two-to-c: extremally-disconnected = true
example : ExtremallyDisconnected (Ultrafilter (Set ℝ)) :=
    TopologyByExample.extremallyDisconnected_ultrafilter (Set ℝ)
-- stone-cech-two-to-c: t2 = true
example : T2Space (Ultrafilter (Set ℝ)) :=
    inferInstance
-- Condition nonempty of stone-cech-two-to-c
example : Nonempty (Ultrafilter (Set ℝ)) :=
    inferInstance
-- Condition nontrivial of stone-cech-two-to-c
example : Nontrivial (Ultrafilter (Set ℝ)) :=
    TopologyByExample.StoneCechNaturals.large_nontrivial
-- three-real-lines
noncomputable example : TopologicalSpace ((ℝ ⊕ ℝ) ⊕ ℝ) := inferInstance
-- Result three-real-lines/complement-closed-interior: Complementing the closed interior also gives three real lines
noncomputable example := @TopologyByExample.RealRaySums.complementClosureInteriorHomeomorph
assert_standard_axioms TopologyByExample.RealRaySums.complementClosureInteriorHomeomorph
-- Result three-real-lines/interior: The corresponding closure–complement subset is a finite interval sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.interiorHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.interiorHomeomorph
-- Result three-real-lines/interior-closure: The interior of the closure gives the same three-real-line sum
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.interiorClosureHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.interiorClosureHomeomorph
-- todorcevic-strong-s-prod-seq
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TodorcevicStrongSProdSeq.Space := inferInstance
-- todorcevic-strong-s-prod-seq: cardinality-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicStrongSProdSeq.cardinalityAtMostContinuum
-- Case 1 of todorcevic-strong-s-prod-seq/cardinality-c: ch → cardinality-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 2 of todorcevic-strong-s-prod-seq/cardinality-c: ~ch → cardinality-c = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 1 of todorcevic-strong-s-prod-seq/cardinality-less-than-c: ch → cardinality-less-than-c = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 2 of todorcevic-strong-s-prod-seq/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- todorcevic-strong-s-prod-seq: compact = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.compactSpace
-- todorcevic-strong-s-prod-seq: completely-normal = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace TopologyByExample.TodorcevicStrongSProdSeq.Space) :=
    TopologyByExample.TodorcevicStrongSProdSeq.not_completelyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: first-countable = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.TodorcevicStrongSProdSeq.Space) :=
    TopologyByExample.TodorcevicStrongSProdSeq.not_firstCountableTopology required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: frechet-urysohn = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.frechetUrysohnSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: hereditarily-separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.hereditarilySeparableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: scattered = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.scatteredSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: t2 = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: weight-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: zero-dimensional = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.zeroDimensionalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of todorcevic-strong-s-prod-seq
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.nonempty
-- Condition nontrivial of todorcevic-strong-s-prod-seq
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.nontrivial
-- topologists-sine-curve-chain
noncomputable example : TopologicalSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space := inferInstance
-- topologists-sine-curve-chain: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact
-- topologists-sine-curve-chain: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    inferInstance
-- topologists-sine-curve-chain: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.fixedPoint
-- topologists-sine-curve-chain: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.hasCountableDispersionSet
-- topologists-sine-curve-chain: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    inferInstance
-- topologists-sine-curve-chain: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
-- topologists-sine-curve-chain: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.separableSpace
-- Condition nonempty of topologists-sine-curve-chain
example : Nonempty TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact)
-- two-cardinal-p-space
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneOmegaTwoPSpace := inferInstance
-- two-cardinal-p-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneOmegaTwoPSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OmegaOneOmegaTwoPSpace.card_le_two_pow_continuum
-- two-cardinal-p-space: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOneOmegaTwoPSpace :=
    TopologyByExample.OmegaOneOmegaTwoPSpace.hereditarilyParacompactSpace
-- two-cardinal-p-space: p-space = true
example : TopologyByExample.PSpace TopologyByExample.OmegaOneOmegaTwoPSpace :=
    TopologyByExample.OmegaOneOmegaTwoPSpace.pSpace
-- two-cardinal-p-space: pseudoradial = false
example : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.OmegaOneOmegaTwoPSpace) :=
    TopologyByExample.OmegaOneOmegaTwoPSpace.not_pseudo
-- two-cardinal-p-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneOmegaTwoPSpace :=
    TopologyByExample.OmegaOneOmegaTwoPSpace.scatteredSpace
-- two-cardinal-p-space: t2 = true
example : T2Space TopologyByExample.OmegaOneOmegaTwoPSpace :=
    inferInstance
-- Condition nonempty of two-cardinal-p-space
example : Nonempty TopologyByExample.OmegaOneOmegaTwoPSpace :=
    ⟨TopologyByExample.OmegaOneOmegaTwoPSpace.pt⟩
-- ultrafilter-attachment-punctured-fan-naturals-power
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCap.fanPower := inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCap.fanPower ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.cardinality_le_two_pow_c
-- ultrafilter-attachment-punctured-fan-naturals-power: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.UltrafilterCap.fanPower = Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_cardinality_c
-- ultrafilter-attachment-punctured-fan-naturals-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_countablyTightSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_countablyMetacompact_power_summand
-- ultrafilter-attachment-punctured-fan-naturals-power: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.hasCountableDispersionSet
-- ultrafilter-attachment-punctured-fan-naturals-power: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_hasDispersionPoint
-- ultrafilter-attachment-punctured-fan-naturals-power: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.KCSquareAttachments.fan_power
-- ultrafilter-attachment-punctured-fan-naturals-power: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_lindelofSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_pseudocompactSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.secondCategory
-- ultrafilter-attachment-punctured-fan-naturals-power: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_semiregularSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.separableSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_sequentiallyDiscreteSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_stronglyConnected_fan
-- ultrafilter-attachment-punctured-fan-naturals-power: t1 = true
example : T1Space TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: t2 = false
example : ¬(T2Space TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_t2
-- ultrafilter-attachment-punctured-fan-naturals-power: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of ultrafilter-attachment-punctured-fan-naturals-power
example : Nonempty TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- Condition nontrivial of ultrafilter-attachment-punctured-fan-naturals-power
example : Nontrivial TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-doubled-rudin-rationals
noncomputable example : TopologicalSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals := inferInstance
-- ultrafilter-doubled-rudin-rationals: baire = false
example : ¬(BaireSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_baireSpace
-- ultrafilter-doubled-rudin-rationals: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.biconnectedSpace
-- ultrafilter-doubled-rudin-rationals: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals < Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_cardinality_less
-- ultrafilter-doubled-rudin-rationals: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_coherentSpace
-- ultrafilter-doubled-rudin-rationals: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countableChainCondition
-- ultrafilter-doubled-rudin-rationals: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countablyTightSpace
-- ultrafilter-doubled-rudin-rationals: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_countablyMetacompactSpace
-- ultrafilter-doubled-rudin-rationals: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_firstCountableTopology
-- ultrafilter-doubled-rudin-rationals: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.hasCountableDispersionSet
-- ultrafilter-doubled-rudin-rationals: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_hasDispersionPoint
-- ultrafilter-doubled-rudin-rationals: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_homogeneousSpace
-- ultrafilter-doubled-rudin-rationals: lindelof = false
example : ¬(LindelofSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_lindelofSpace
-- ultrafilter-doubled-rudin-rationals: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_locallyConnectedSpace
-- ultrafilter-doubled-rudin-rationals: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_secondCategory
-- ultrafilter-doubled-rudin-rationals: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_semiregularSpace
-- ultrafilter-doubled-rudin-rationals: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_separableSpace
-- ultrafilter-doubled-rudin-rationals: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.stronglyConnectedSpace
-- ultrafilter-doubled-rudin-rationals: t1 = true
example : T1Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.t1Space
-- ultrafilter-doubled-rudin-rationals: t2 = false
example : ¬(T2Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_t2Space
-- ultrafilter-doubled-rudin-rationals: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.MultipleLimits.rudin
-- ultrafilter-doubled-rudin-rationals: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_weaklyLocallyCompactSpace
-- Condition nonempty of ultrafilter-doubled-rudin-rationals
example : Nonempty TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    inferInstance
-- Condition nontrivial of ultrafilter-doubled-rudin-rationals
example : Nontrivial TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    inferInstance
-- uncountable-star
noncomputable example : TopologicalSpace TopologyByExample.UncountableStar := inferInstance
-- uncountable-star: cardinality-c = true
example : Cardinal.mk TopologyByExample.UncountableStar = Cardinal.continuum :=
    TopologyByExample.TailCleanup2MainClosures.uncountableStar_cardinalityContinuum
-- uncountable-star: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.compactOpenHomeoGroup
-- uncountable-star: contractible = true
example : ContractibleSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.contractibleSpace
-- uncountable-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CWComplexes.uncountableStar_not_ccc
-- uncountable-star: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.cwComplexSpace
-- uncountable-star: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.dimAtMostOneSpace
-- uncountable-star: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.finitelyManyOrbitsSpace
-- uncountable-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.fixedPointProperty
-- uncountable-star: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWComplexes.star_frechet
-- uncountable-star: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.admitsHSpaceStructure
-- uncountable-star: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountableStar) :=
    TopologyByExample.TailCleanupMainClosures.uncountableStar_not_hasCountableDispersionSet
-- uncountable-star: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_locallyCompactSpace
-- uncountable-star: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_separableSpace_uncountableStar
-- uncountable-star: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_subsingleton
-- Condition nonempty of uncountable-star
example : Nonempty TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.nonempty

end TopologyByExample.Generated.ContentCheck.Spaces15
