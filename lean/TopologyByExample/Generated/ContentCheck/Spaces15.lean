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
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomogeneousCellularity.CardinalInvariants
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.JiaDcpo
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHomogeneous
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenLongRayUpper
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PowerCardinalities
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
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.TsabanDSpace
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
public theorem certb206c20bf79ca97b : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.almostDiscreteSpace
-- appert-space: anticompact = true
public theorem cert7b5376f90a29fcc5 : TopologyByExample.AnticompactSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.anticompactSpace
-- appert-space: countable = true
public theorem cert5a22461cdcdd734f : Countable TopologyByExample.Appert :=
    inferInstance
-- appert-space: extremally-disconnected = false
public theorem cert73e9531e0c018559 : ¬(ExtremallyDisconnected TopologyByExample.Appert) :=
    TopologyByExample.Appert.not_extremallyDisconnected
-- appert-space: totally-separated = true
public theorem cert9144253f4d3865cb : TotallySeparatedSpace TopologyByExample.Appert :=
    TopologyByExample.Appert.totallySeparatedSpace
-- appert-space: first-countable = false
public theorem certe74b7346dd773e83 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one (TopologyByExample.Cardinals.Standard.aleph_one_le_dominating.trans TopologyByExample.Cardinals.Standard.dominating_le_densityZeroCof)) TopologyByExample.Cardinals.Standard.appert_character.ge))
-- Condition nonempty of appert-space
public theorem cert950c9b0c3fe7b82f : Nonempty TopologyByExample.Appert :=
    by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
-- bing-example-h
noncomputable example : TopologicalSpace TopologyByExample.BingExampleH.Space := inferInstance
-- bing-example-h: cardinality-at-most-2-to-c = false
public theorem certa49cba845194e34c : ¬(Cardinal.mk TopologyByExample.BingExampleH.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BingExampleH.not_cardinality_atMost
-- bing-example-h: collectionwise-normal = false
public theorem cert086914178e71547f : ¬(TopologyByExample.CollectionwiseNormalSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_collectionwiseNormalSpace
-- bing-example-h: countable-chain-condition = false
public theorem cert6ee8e5509cf1c8c9 : ¬(∀ S : Set (Set TopologyByExample.BingExampleH.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleH.not_countableChainCondition
-- bing-example-h: countable-tightness = false
public theorem certbc0a9471b604483a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingSupport.h_not_tight
-- bing-example-h: extremally-disconnected = false
public theorem cert3e053bdc2686126c : ¬(ExtremallyDisconnected TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_extremallyDisconnected
-- bing-example-h: first-countable = false
public theorem cert9ae4c80a2cc7c699 : ¬(FirstCountableTopology TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_firstCountableTopology
-- bing-example-h: fully-t4 = false
public theorem cert939b75a932b64af8 : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_fullyT4Space
-- bing-example-h: metacompact = false
public theorem cert1d9e63b32d35e752 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingExampleH.not_metacompactSpace
-- bing-example-h: perfectly-normal = true
public theorem certa0661108759fdc45 : PerfectlyNormalSpace TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bing-example-h: radial = false
public theorem certc047edaa0cb1ea9a : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.BingSupport.h_not_radial
-- bing-example-h: scattered = true
public theorem cert223d41c2d0948b0d : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bing-example-h: sequentially-discrete = false
public theorem cert9d0ab8cd397eb2f8 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingExampleH.Space) :=
    TopologyByExample.TailCleanup2MainClosures.bingExampleH_not_sequentiallyDiscreteSpace
-- bing-example-h: zero-dimensional = true
public theorem cert4e913d605c304b28 : ZeroDimensionalSpace TopologyByExample.BingExampleH.Space :=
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
public theorem cert1a0248d93dda4b22 : Nonempty TopologyByExample.BingExampleH.Space :=
    inferInstance
-- Condition nontrivial of bing-example-h
public theorem certbc6fb237b83f3a3a : Nontrivial TopologyByExample.BingExampleH.Space :=
    inferInstance
-- bridge-tree-deleted-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew := inferInstance
-- bridge-tree-deleted-corkscrew: biconnected = true
public theorem cert9bd4b4a8c75a68e7 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.biconnectedSpace
-- bridge-tree-deleted-corkscrew: cardinality-c = true
public theorem cert6d4bd8a8134e52d8 : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedCorkscrew = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.treeCard
-- bridge-tree-deleted-corkscrew: closed-discrete-continuum = true
public theorem cert85ee0870b96e6f15 : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedCorkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-corkscrew: completely-regular = false
public theorem cert6432cd03f4a664fe : ¬(CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_completelyRegularSpace
-- bridge-tree-deleted-corkscrew: countable-chain-condition = false
public theorem cert9e1a06347d111a77 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedCorkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-corkscrew: countable-tightness = false
public theorem certb60faa375796a976 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_tightness
-- bridge-tree-deleted-corkscrew: countably-metacompact = true
public theorem cert09c266e3d8fff7cc : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.countablyMetacompactSpace
-- bridge-tree-deleted-corkscrew: countably-paracompact = false
public theorem certf70689da7a2656c6 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_countablyParacompactSpace
-- bridge-tree-deleted-corkscrew: functionally-hausdorff = true
public theorem cert787006c1c1f917be : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.functionallyHausdorffSpace
-- bridge-tree-deleted-corkscrew: has-countable-dispersion-set = true
public theorem cert33114858293bd55e : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.dispersion
-- bridge-tree-deleted-corkscrew: has-dispersion-point = false
public theorem cert2e6cefc32f017257 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_hasDispersionPoint
-- bridge-tree-deleted-corkscrew: has-nontrivial-convergent-sequence = true
public theorem cert41226fa732dc7c31 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-corkscrew: homeomorphism-fixed-point-property = true
public theorem cert5fa856e13c9f4fee : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.homeomorphismFixedPointProperty
-- bridge-tree-deleted-corkscrew: metacompact = false
public theorem cert398809e4b3dddcbe : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_metacompactSpace
-- bridge-tree-deleted-corkscrew: pseudocompact = false
public theorem cert55cdfb334cc8ae2b : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_pseudocompactSpace
-- bridge-tree-deleted-corkscrew: radial = false
public theorem cert64cad0df458ecdcc : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-corkscrew: regular = true
public theorem certdc7605a325d9f5b6 : RegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.regularSpace
-- bridge-tree-deleted-corkscrew: second-category = false
public theorem cert7e7b556460ea5c84 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedCorkscrew)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-corkscrew: sequentially-discrete = false
public theorem cert3891df88590bf42b : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedCorkscrew) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-corkscrew: t2 = true
public theorem certc84483d2e06600b7 : T2Space TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrew.t2Space
-- Condition nonempty of bridge-tree-deleted-corkscrew
public theorem certb1a1eebbfedfb259 : Nonempty TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-corkscrew
public theorem cert010f6a29327feb7a : Nontrivial TopologyByExample.BridgeProfiles.DeletedCorkscrew :=
    inferInstance
-- cantor-set
noncomputable example : TopologicalSpace (ℕ → Bool) := inferInstance
-- cantor-set: admits-topological-group-structure = true
public theorem cert50df1da283ee5e97 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) :=
    TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
-- cantor-set: cardinality-c = true
public theorem cert2ebce5ae27a49bc6 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.cantor
-- cantor-set: countable = false
public theorem cert977f5762ec942580 : ¬(Countable (ℕ → Bool)) :=
    TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
-- cantor-set: embeddable-in-real-line = true
public theorem certdf8b3d9e4efa1bce : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) :=
    TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
-- cantor-set: linearly-orderable = true
public theorem certc1a194ccdab55341 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
-- cantor-set: strongly-2-homogeneous = true
public theorem cert5194112607e10f0d : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) :=
    TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
-- cantor-set: strongly-locally-homogeneous = true
public theorem certfabc65047a06d0b5 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) :=
    TopologyByExample.HomeoGroups.cantor_slh
-- cantor-set: torsion-homeomorphism-group = false
public theorem cert6f0367cbaa6a35e0 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) :=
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
public theorem cert1b03973f11ca6841 : Nonempty (ℕ → Bool) :=
    inferInstance
-- circle
noncomputable example : TopologicalSpace Circle := inferInstance
-- circle: admits-topological-group-structure = true
public theorem certbd324c979b8a9dec : TopologyByExample.AdmitsTopologicalGroupStructure Circle :=
    TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
-- circle: arc-connected = true
public theorem cert1e146344e7494400 : TopologyByExample.ArcConnectedSpace Circle :=
    TopologyByExample.arcConnectedSpace_circle
-- circle: aspherical = true
public theorem cert7e8841bb185ac9c8 : TopologyByExample.AsphericalSpace Circle :=
    TopologyByExample.CWManifolds.circle_aspherical
-- circle: compact = true
public theorem cert6ca202be857d7f72 : CompactSpace Circle :=
    TopologyByExample.Circle.compactSpace
-- circle: contractible = false
public theorem cert895ea56341898bdf : ¬(ContractibleSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_contractible
-- circle: countable-dense-homogeneous = true
public theorem cert8ed75f7762860fb2 : TopologyByExample.CountableDenseHomogeneousSpace Circle :=
    TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
-- circle: cw-complex = true
public theorem certf334d17b0972c483 : TopologyByExample.CWComplexSpace Circle :=
    TopologyByExample.CWManifolds.circle_cwComplexSpace
-- circle: dim-at-most-one = true
public theorem certcb45d13c586b55b9 : TopologyByExample.DimAtMostOneSpace Circle :=
    TopologyByExample.CWManifolds.circle_dimAtMostOne
-- circle: embeddable-in-real-line = false
public theorem cert4ad8ca34c2785248 : ¬(TopologyByExample.EmbeddableInRealLine Circle) :=
    TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
-- circle: euler-characteristic-zero = true
public theorem certfb5ef091bc738ecd : TopologyByExample.EulerCharacteristicZeroSpace Circle :=
    TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
-- circle: finite-fundamental-group = false
public theorem certf86928a68536e0f2 : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) :=
    TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
-- circle: finite = false
public theorem cert35eed6989bdc74e3 : ¬(Finite Circle) :=
    TopologyByExample.Circle.not_finite
-- circle: finitely-generated-fundamental-group = true
public theorem certb936a4a88f56cb81 : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Circle :=
    TopologyByExample.CWManifolds.circle_finitelyGeneratedFundamentalGroup
-- circle: finitely-generated-homology = true
public theorem cert455f43f2147da526 : TopologyByExample.FinitelyGeneratedHomologySpace Circle :=
    TopologyByExample.CWManifolds.circle_finitelyGeneratedHomology
-- circle: has-countable-dispersion-set = true
public theorem certf1e8c9ee0ae2f71d : TopologyByExample.HasCountableDispersionSet Circle :=
    TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
-- circle: has-cut-point = false
public theorem certe7e6a27a9734e9f3 : ¬(TopologyByExample.HasCutPoint Circle) :=
    TopologyByExample.CutMore.circle
-- circle: linearly-orderable = false
public theorem cert2cab809d0a253444 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
-- circle: locally-arc-connected = true
public theorem cert1c158c34f7c82249 : TopologyByExample.LocallyArcConnectedSpace Circle :=
    TopologyByExample.locallyArcConnectedSpace_circle
-- circle: locally-contractible = true
public theorem cert7c02c6641e9ef57b : TopologyByExample.LocalHomotopy.LocalContractible (Circle) :=
    TopologyByExample.SatV3.circle_localContractible
-- circle: locally-one-euclidean = true
public theorem cert9f507cc423473386 : TopologyByExample.LocalModels.Charts Circle ℝ :=
    TopologyByExample.LocalModels.circle
-- circle: metrizable = true
public theorem cert26c1442877185cd4 : TopologicalSpace.MetrizableSpace Circle :=
    TopologyByExample.Circle.metrizableSpace
-- circle: nowhere-locally-compact = false
public theorem cert5a5c556a213521d6 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
-- circle: punctiform = false
public theorem cert49ac5fd4185f0ca6 : ¬(TopologyByExample.PunctiformSpace Circle) :=
    TopologyByExample.PolishSpaces.circle_not_punctiform
-- circle: strongly-2-homogeneous = true
public theorem certbb63e7812f76f656 : TopologyByExample.StronglyTwoHomogeneousSpace Circle :=
    TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
-- circle: strongly-locally-homogeneous = true
public theorem cert254968295a57dbdf : TopologyByExample.StronglyLocallyHomogeneousSpace Circle :=
    TopologyByExample.HomeoGroups.circle_slh
-- circle: torsion-free-fundamental-group = true
public theorem certd75ef9397e7c1d6f : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle :=
    TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
-- circle: torsion-free-homology = true
public theorem certeae01a9aa4969924 : TopologyByExample.TorsionFreeHomologySpace Circle :=
    TopologyByExample.CWManifolds.circle_torsionFreeHomology
-- circle: torsion-homeomorphism-group = false
public theorem cert3b6cb0742135bfe1 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) :=
    TopologyByExample.HomeoGroups.circle_not_torsion
-- circle: trivial-first-homology = false
public theorem certdfa7064336af31a1 : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) :=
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
public theorem cert5e89253a5f560dc2 : Nonempty Circle :=
    TopologyByExample.Circle.nonempty
-- Condition nontrivial of circle
public theorem cert825f75ed4b0db7e7 : Nontrivial Circle :=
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
public theorem cert4d5a2d532c3729ea : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
-- closed-ray-bounded-rationals: d-space = false
public theorem certe2580548ef1629f0 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
-- closed-ray-bounded-rationals: fixed-point-property = false
public theorem cert4018ebc8f75afae5 : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.FixedOrders.closedRational
-- closed-ray-bounded-rationals: noetherian = false
public theorem cert7da6dd1567167da4 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
    TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
-- closed-ray-bounded-rationals: scott = false
public theorem cert79de79b815f918df : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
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
public theorem cert83f0db765f19edfe : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.1
-- closed-ray-omega-one: cardinality-aleph-one = true
public theorem cert449e40863b4926e0 : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.closedRay
-- closed-ray-omega-one: cardinality-at-most-2-to-c = true
public theorem cert5172d620ca207f7c : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.closedRayOmegaOne
-- closed-ray-omega-one: cardinality-at-most-c = true
public theorem cert3532d461f7a53046 : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.closedRay
-- Case 1 of closed-ray-omega-one/cardinality-c: ch → cardinality-c = true
public theorem certfeab7dbb07735e19 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 2 of closed-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert26dd009a177aee32 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 1 of closed-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert4a045f7da7294ec3 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.closedRay
-- Case 2 of closed-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert3036cd6c756a574f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.closedRay
-- closed-ray-omega-one: d-space = false
public theorem cert8ab62e6622151bd0 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
-- closed-ray-omega-one: fixed-point-property = false
public theorem cert2b3573c0382b781a : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.FixedOrders.ordinal_free
-- closed-ray-omega-one: locally-arc-connected = false
public theorem certee0cf24b7ede756e : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.2
-- closed-ray-omega-one: noetherian = true
public theorem cert7d5b6d0b2dca23e4 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
-- closed-ray-omega-one: rigid = true
public theorem cert41b3c376b190b651 : TopologyByExample.RigidSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.closedRayOmegaOne_rigidSpace
-- closed-ray-omega-one: scott = false
public theorem certbac8b7744b6fdc43 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
-- closed-ray-omega-one: toronto = true
public theorem cert24ed95d131f32d6f : TopologyByExample.TorontoSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
    TopologyByExample.ClosedRayTopologies.omegaOne_toronto
-- Result closed-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.closedRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.closedRay
-- cofinite-right-ray-omega-one-plus-one
noncomputable example : TopologicalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
-- cofinite-right-ray-omega-one-plus-one: baire = true
public theorem cert5822901ae5135933 : BaireSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.baire
-- cofinite-right-ray-omega-one-plus-one: biconnected = false
public theorem certd3e330b906c05b45 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
-- cofinite-right-ray-omega-one-plus-one: cardinality-aleph-one = true
public theorem certfd74bbd2882940aa : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.aleph 1 :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
-- cofinite-right-ray-omega-one-plus-one: cardinality-at-most-2-to-c = true
public theorem certad4ddde74de1fd13 : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.atMost
-- cofinite-right-ray-omega-one-plus-one: cardinality-at-most-c = true
public theorem certdab28d01005b402d : Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.CofiniteRightRayOmegaOnePlusOne.cardinality
-- Case 1 of cofinite-right-ray-omega-one-plus-one/cardinality-c: ch → cardinality-c = true
public theorem cert1d237c08d61bba45 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.continuum) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.continuum_of_ch
-- Case 2 of cofinite-right-ray-omega-one-plus-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert5618b66ebe4d4e6f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne = Cardinal.continuum)) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch
-- Case 1 of cofinite-right-ray-omega-one-plus-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert2265095505d995e1 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne < Cardinal.continuum)) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_less_of_ch
-- Case 2 of cofinite-right-ray-omega-one-plus-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certcaf4f42ec361c494 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CofiniteRightRayOmegaOnePlusOne < Cardinal.continuum) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.less_of_not_ch
-- cofinite-right-ray-omega-one-plus-one: closed-retracts = false
public theorem certe8f771234a0bf6b0 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_closedRetracts
-- cofinite-right-ray-omega-one-plus-one: coherent = true
public theorem certf6db7f52bd03af60 : TopologyByExample.CoherentSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_coherentSpace
-- cofinite-right-ray-omega-one-plus-one: compact = true
public theorem cert6d0deea979a35eb5 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
-- cofinite-right-ray-omega-one-plus-one: countable-tightness = false
public theorem certef7a45a05e845638 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_tight
-- cofinite-right-ray-omega-one-plus-one: has-countable-dispersion-set = false
public theorem cert7175d60e074b769e : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_not_hasCountableDispersionSet
-- cofinite-right-ray-omega-one-plus-one: hyperconnected = true
public theorem cert9dfc49986775870d : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
-- cofinite-right-ray-omega-one-plus-one: k2-space = false
public theorem cert30e1c8281a8dec2d : ¬(CompactlyGeneratedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_compactlyGenerated
-- cofinite-right-ray-omega-one-plus-one: locally-compact = true
public theorem cert92e45d18152c6e50 : LocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_locallyCompactSpace
-- cofinite-right-ray-omega-one-plus-one: noetherian = true
public theorem certeb778531187ed2c7 : TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.NoetherianValues.cofiniteRightRay
-- cofinite-right-ray-omega-one-plus-one: separable = false
public theorem certa6a4f23d80645649 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
-- cofinite-right-ray-omega-one-plus-one: sequential = false
public theorem certaae6ba09181d1bb4 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
-- cofinite-right-ray-omega-one-plus-one: sequentially-compact = true
public theorem certe2ec4e921242266a : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
-- cofinite-right-ray-omega-one-plus-one: totally-path-disconnected = true
public theorem cert6f5106c432ed426d : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
-- cofinite-right-ray-omega-one-plus-one: unique-sequential-limits = false
public theorem cert4e4236c54fd5f411 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_unique
-- cofinite-right-ray-omega-one-plus-one: weight-at-most-c = true
public theorem certba64ad3df17ad310 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    TopologyByExample.CofiniteRightRayOmegaOnePlusOne.weightAtMostContinuum
-- cofinite-right-ray-omega-one-plus-one: countable-pi-character = false
public theorem cert4d32838609a25637 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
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
public theorem certa764f0fb68e0f928 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    inferInstance
-- Condition nontrivial of cofinite-right-ray-omega-one-plus-one
public theorem cert51739fa528298a4c : Nontrivial TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
    inferInstance
-- coherent-fan-times-opc-naturals
noncomputable example : TopologicalSpace (TopologyByExample.CoherentFan × OnePoint ℕ) := inferInstance
-- coherent-fan-times-opc-naturals: coherent = false
public theorem certb6de6a45e3514b87 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CoherentFan × OnePoint ℕ)) :=
    TopologyByExample.CoreProductTransfers.coherentFanTimesOpcNaturals_not_coherentSpace
-- Condition nonempty of coherent-fan-times-opc-naturals
public theorem cert9191231986bb9d18 : Nonempty (TopologyByExample.CoherentFan × OnePoint ℕ) :=
    ⟨(TopologyByExample.CoherentFan.q, OnePoint.infty)⟩
-- compact-franklin-rajagopalan
noncomputable example : TopologicalSpace TopologyByExample.CompactFranklinRajagopalan := inferInstance
-- compact-franklin-rajagopalan: countable-tightness = false
public theorem cert4ae7b8ebecc0d23a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) :=
    TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
-- compact-franklin-rajagopalan: radial = false
public theorem cert1b334d4f61d9e3d9 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) :=
    TopologyByExample.onePoint_franklinRajagopalan_not_radial
-- Condition nonempty of compact-franklin-rajagopalan
public theorem certc1516b789ee19b3e : Nonempty TopologyByExample.CompactFranklinRajagopalan :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point := inferInstance
-- compact-t1-non-compact-open-homeo-space: compact-open-homeo-group = false
public theorem cert9f8ac7be5d436b92 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.inversion_fails
-- compact-t1-non-compact-open-homeo-space: compact = true
public theorem certd9ca349b66748642 : CompactSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space: countable = true
public theorem certdb3ba4005f3088ac : Countable TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.DispersionCardinality.compactT1_countable
-- compact-t1-non-compact-open-homeo-space: extremally-disconnected = false
public theorem certd55f009788ecdc4d : ¬(ExtremallyDisconnected TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_not_extremallyDisconnected
-- compact-t1-non-compact-open-homeo-space: locally-compact = true
public theorem cert4a68df26d614a097 : LocallyCompactSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_locallyCompactSpace
-- compact-t1-non-compact-open-homeo-space: noetherian = false
public theorem cert7882c16d70de3d5f : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.NoetherianValues.grid
-- compact-t1-non-compact-open-homeo-space: scattered = true
public theorem cert5a1185f9b6a19bc8 : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    TopologyByExample.ScatteredGaps.grid
-- compact-t1-non-compact-open-homeo-space: semiregular = false
public theorem cert766f51c07f715e61 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.MediumCluster6MainClosures.compactT1_not_semiregularSpace
-- compact-t1-non-compact-open-homeo-space: t1 = true
public theorem cert63c053074a1a4a1f : T1Space TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    inferInstance
-- compact-t1-non-compact-open-homeo-space: unique-sequential-limits = false
public theorem certe209afc65f7df644 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point) :=
    TopologyByExample.CantorDoubleLimits.grid
-- Condition nonempty of compact-t1-non-compact-open-homeo-space
public theorem cert8f01fd6fbd28a4d7 : Nonempty TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point :=
    ⟨.apex⟩
-- compact-ultrafilter-doubled-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterDoubledCantor := inferInstance
-- compact-ultrafilter-doubled-cantor: baire = false
public theorem cert775c48335eba2288 : ¬(BaireSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_baireSpace
-- compact-ultrafilter-doubled-cantor: biconnected = true
public theorem certffb01666827a9805 : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.biconnectedSpace
-- compact-ultrafilter-doubled-cantor: cardinality-c = true
public theorem cert0445a3cea025217b : Cardinal.mk TopologyByExample.CompactUltrafilterDoubledCantor = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.doubledCantor_card
-- compact-ultrafilter-doubled-cantor: coherent = false
public theorem certa0c74cfd17b5e433 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_coherentSpace
-- compact-ultrafilter-doubled-cantor: compact = true
public theorem cert6440a2476d62bb55 : CompactSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.compactSpace
-- compact-ultrafilter-doubled-cantor: countable-dense-homogeneous = false
public theorem cert4edacd22920597f4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_countableDenseHomogeneousSpace
-- compact-ultrafilter-doubled-cantor: countable-tightness = true
public theorem cert7eb41f1c520dbfea : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.countablyTightSpace
-- compact-ultrafilter-doubled-cantor: first-countable = false
public theorem certf7bf5c063d742b9c : ¬(FirstCountableTopology TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_firstCountableTopology
-- compact-ultrafilter-doubled-cantor: has-countable-dispersion-set = true
public theorem cert8222b5571b51c6df : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.hasCountableDispersionSet
-- compact-ultrafilter-doubled-cantor: has-dispersion-point = false
public theorem certdba1a7599b9be726 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_hasDispersionPoint
-- compact-ultrafilter-doubled-cantor: homogeneous = false
public theorem cert534d0b0f0fd1d531 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_homogeneousSpace
-- compact-ultrafilter-doubled-cantor: locally-compact = false
public theorem cert10acefaff5ffb6a3 : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_locallyCompactSpace
-- compact-ultrafilter-doubled-cantor: locally-connected = false
public theorem certee8577f430a8a360 : ¬(LocallyConnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_locallyConnectedSpace
-- compact-ultrafilter-doubled-cantor: noetherian = false
public theorem certe5f2444d93ecf983 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.NoetherianValues.doubled
-- compact-ultrafilter-doubled-cantor: second-category = true
public theorem certed684c501ec41ed9 : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_isMeagre_univ
-- compact-ultrafilter-doubled-cantor: semiregular = false
public theorem certb576b759e9b3eb2b : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_semiregularSpace
-- compact-ultrafilter-doubled-cantor: separable = true
public theorem cert77529de91390384d : TopologicalSpace.SeparableSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.separableSpace
-- compact-ultrafilter-doubled-cantor: sequential = false
public theorem certeee16cf65bcc5eb8 : ¬(SequentialSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CompactUltrafilterDoubledCantor.not_sequentialSpace
-- compact-ultrafilter-doubled-cantor: sequentially-compact = true
public theorem certa175bb70209778c6 : SeqCompactSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.seqCompactSpace
-- compact-ultrafilter-doubled-cantor: strongly-connected = true
public theorem certc6274c86d6ce5bc9 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.CompactUltrafilterDoubledCantor.stronglyConnectedSpace
-- compact-ultrafilter-doubled-cantor: unique-sequential-limits = false
public theorem cert2a7692d0997a4c4e : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.CantorDoubleLimits.doubled
-- compact-ultrafilter-doubled-cantor: countable-pi-character = false
public theorem cert252a8784d86d91e3 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.compactDouble_piCharacter))
-- compact-ultrafilter-doubled-cantor: countable-network = true
public theorem cert81edb091c67f1d0a : TopologyByExample.CountableNetwork TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.compactDouble_networkWeight (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- compact-ultrafilter-doubled-cantor: gdelta-points = true
public theorem cert8d2c7045567c832c : ∀ x : TopologyByExample.CompactUltrafilterDoubledCantor, IsGδ ({x} : Set TopologyByExample.CompactUltrafilterDoubledCantor) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.compactDouble_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- compact-ultrafilter-doubled-cantor: weight-at-most-c = true
public theorem certda096e01af25a26c : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUltrafilterDoubledCantor :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.compactDouble_weight.le)
-- compact-ultrafilter-doubled-cantor: second-countable = false
public theorem certf70baf6badb1a337 : ¬(SecondCountableTopology TopologyByExample.CompactUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.compactDouble_weight.ge))
-- Condition nonempty of compact-ultrafilter-doubled-cantor
public theorem cert22fa5d07d885c77a : Nonempty TopologyByExample.CompactUltrafilterDoubledCantor :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-doubled-cantor
public theorem cert8b0bbbae54b95205 : Nontrivial TopologyByExample.CompactUltrafilterDoubledCantor :=
    inferInstance
-- connected-ostaszewski-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) := inferInstance
-- connected-ostaszewski-compactum: cardinality-at-most-c = true
public theorem cert30e66853c0e5887d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) ≤ Cardinal.continuum :=
    TopologyByExample.ConnectedOstaszewski.cardinalityAtMostContinuum
-- connected-ostaszewski-compactum: compact = true
public theorem certc45076497be4a501 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.compactSpace
-- connected-ostaszewski-compactum: completely-normal = true
public theorem cert5aa9c3f84abe4cc9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.completelyNormalSpace
-- connected-ostaszewski-compactum: connected = true
public theorem certc097fd58c52da317 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.preconnectedSpace
-- connected-ostaszewski-compactum: countable-tightness = true
public theorem certff400f37f50b2e1e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.countablyTightSpace
-- connected-ostaszewski-compactum: has-countable-dispersion-set = false
public theorem cert4e62c65be37e5c75 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_hasCountableDispersionSet required_pos_diamond
-- connected-ostaszewski-compactum: has-nontrivial-convergent-sequence = true
public theorem certdbb05a9eee52105d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.hasNontrivialConvergentSequence
-- connected-ostaszewski-compactum: hereditarily-separable = true
public theorem cert26daf781c6eb788b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.hereditarilySeparableSpace
-- connected-ostaszewski-compactum: path-connected = false
public theorem certe6506f53f7c627e0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_pathPreconnectedSpace required_pos_diamond
-- connected-ostaszewski-compactum: radial = false
public theorem cert87a14c57f2357f8d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.RadialSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedOstaszewski.not_radialSpace
-- connected-ostaszewski-compactum: separable = true
public theorem cert830b7400ff3ca389 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.separableSpace
-- connected-ostaszewski-compactum: sequential = false
public theorem certbc73f9f792c596e7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedOstaszewski.not_sequentialSpace
-- connected-ostaszewski-compactum: sequentially-compact = true
public theorem cert7b50a4c56fc37e5d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.seqCompactSpace
-- connected-ostaszewski-compactum: t2 = true
public theorem cert51493d6276249560 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.t2Space
-- connected-ostaszewski-compactum: totally-path-disconnected = false
public theorem cert4f62cecab69734cb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond)) :=
    by exact TopologyByExample.MediumCluster10.connectedOstaszewski_not_totallyPathDisconnectedSpace required_pos_diamond
-- connected-ostaszewski-compactum: weight-at-most-c = true
public theorem certf52ae4582f602777 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.weightAtMostContinuum
-- Condition nonempty of connected-ostaszewski-compactum
public theorem cert49923e69d8aba876 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.instNonempty required_pos_diamond
-- Condition nontrivial of connected-ostaszewski-compactum
public theorem cert9afdfa60dd764b61 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond) :=
    TopologyByExample.ConnectedOstaszewski.instNontrivial required_pos_diamond
-- countable-subsets-omega-one-times-omega-one
noncomputable example : TopologicalSpace (TopologyByExample.CountableSubsetsOmegaOne × TopologyByExample.OmegaOne) := inferInstance
-- countable-subsets-omega-one-times-omega-one: countably-metacompact = false
public theorem cert34b2a34f5cd26698 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CountableSubsetsOmegaOne × TopologyByExample.OmegaOne)) :=
    TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
-- deleted-fort-cube
noncomputable example : TopologicalSpace TopologyByExample.Spaces.DeletedFortCube.Space := inferInstance
-- deleted-fort-cube: cardinality-c = true
public theorem cert44fa50bdaf12e504 : Cardinal.mk TopologyByExample.Spaces.DeletedFortCube.Space = Cardinal.continuum :=
    TopologyByExample.Spaces.DeletedFortCube.cardinality_continuum
-- deleted-fort-cube: countably-paracompact = false
public theorem cert26067de889d25655 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_countablyParacompactSpace
-- deleted-fort-cube: dim-at-most-one = false
public theorem cert605f2e125c222fa1 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_dimAtMostOneSpace
-- deleted-fort-cube: first-countable = false
public theorem cert2c8e2455842d3178 : ¬(FirstCountableTopology TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.BasicSeparation.deletedFortCube_not_firstCountable
-- deleted-fort-cube: frechet-urysohn = true
public theorem certbfd36fab34b241ac : FrechetUrysohnSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.frechetUrysohnSpace
-- deleted-fort-cube: locally-compact = true
public theorem cert441c44d51fc9d262 : LocallyCompactSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.locallyCompactSpace
-- deleted-fort-cube: metacompact = true
public theorem cert7122cb5752993b18 : TopologyByExample.MetacompactSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.metacompactSpace
-- deleted-fort-cube: normal = false
public theorem certc904c9d4a15cd7ae : ¬(NormalSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_normalSpace
-- deleted-fort-cube: pseudocompact = false
public theorem certbf54c46df4774253 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.DeletedFortCube.Space) :=
    TopologyByExample.Spaces.DeletedFortCube.not_pseudocompactSpace
-- deleted-fort-cube: scattered = true
public theorem cert586c676411c519c1 : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.ScatteredGaps.fort
-- deleted-fort-cube: t2 = true
public theorem certc90c6b5ac6086063 : T2Space TopologyByExample.Spaces.DeletedFortCube.Space :=
    inferInstance
-- deleted-fort-cube: zero-dimensional = true
public theorem cert41ca60743028b9f6 : ZeroDimensionalSpace TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Spaces.DeletedFortCube.zeroDimensionalSpace
-- deleted-fort-cube: countable-chain-condition = false
public theorem cert110c7ebeac271a83 : ¬(∀ S : Set (Set TopologyByExample.Spaces.DeletedFortCube.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_cellularity))
-- deleted-fort-cube: countable-extent = false
public theorem cert8a0d6ac758c2e3b7 : ¬(∀ s : Set TopologyByExample.Spaces.DeletedFortCube.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_extent))
-- deleted-fort-cube: gdelta-points = false
public theorem cert40c2832d925d7cea : ¬(∀ x : TopologyByExample.Spaces.DeletedFortCube.Space, IsGδ ({x} : Set TopologyByExample.Spaces.DeletedFortCube.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.deletedFort_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- deleted-fort-cube: countable-pi-character = true
public theorem cert8e87285aa67c6f07 : TopologyByExample.CountablePiCharacter TopologyByExample.Spaces.DeletedFortCube.Space :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.deletedFort_piCharacter_le_aleph0 (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- fedorchuk-77-conn
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-conn: cardinality-at-most-c = true
public theorem certa1cb8198c4832574 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77Conn.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: compact = true
public theorem cert817334fd3e507eb9 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: connected = true
public theorem cert03cdae5661825628 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.preconnectedSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: contains-beta-nat = false
public theorem certa56422a863f8eaf2 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: countable-chain-condition = false
public theorem cert913e80329662b119 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Fedorchuk77Conn.not_ccc required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: countable-tightness = false
public theorem certb3fa3c97c6a1b6ca (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: has-nontrivial-convergent-sequence = false
public theorem certdff9022059f84cf8 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77Conn.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: t2 = true
public theorem cert1884d798c065ba51 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-conn: weight-at-most-c = true
public theorem cert520febf84ddb5b1e (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-conn
public theorem cert992ce0fa9af23fce (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-conn
public theorem certbf840de1de8d7e66 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77Conn.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77Conn.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-cone-measure-algebra
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-measure-algebra: compact = true
public theorem cert9f8c8331823c3360 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.compactSpace
-- fedorchuk-cone-measure-algebra: connected = true
public theorem cert5bffe8989a33c134 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.preconnectedSpace
-- fedorchuk-cone-measure-algebra: contains-beta-nat = true
public theorem cert3ed12f943cc4fb2c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.containsBetaNat
-- fedorchuk-cone-measure-algebra: countable-chain-condition = true
public theorem cert50326eb421f3f4d8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.FedorchukConeMeasureAlgebra.ccc
-- fedorchuk-cone-measure-algebra: f-space = false
public theorem cert2cf027cad5f3574a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_fSpace
-- fedorchuk-cone-measure-algebra: has-nontrivial-convergent-sequence = false
public theorem cert242515b7fea28939 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-measure-algebra: separable = false
public theorem cert220221ac47ebd47d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.not_separableSpace
-- fedorchuk-cone-measure-algebra: t2 = true
public theorem cert5e2841bce878bbb5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.t2Space
-- fedorchuk-cone-measure-algebra: weight-at-most-c = true
public theorem cert3f6dae92460ecbb7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-measure-algebra
public theorem certeb955353cd0f751e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.nonempty
-- Condition nontrivial of fedorchuk-cone-measure-algebra
public theorem certa360f72ccc84cb2c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConeMeasureAlgebra.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConeMeasureAlgebra.nontrivial
-- franklin-rajagopalan-initial-plus-naturals
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) := inferInstance
-- homogeneous-cellularity-aleph-one
noncomputable example : TopologicalSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
-- homogeneous-cellularity-aleph-one: compact = true
public theorem certec50301871639d0a : CompactSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: connected = false
public theorem cert9ef2a5e5e3f51329 : ¬(PreconnectedSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_preconnected
-- homogeneous-cellularity-aleph-one: countable-chain-condition = false
public theorem cert5716126acc63ab61 : ¬(∀ S : Set (Set TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
-- homogeneous-cellularity-aleph-one: finite = false
public theorem cert2fb9de4ee7c86d8f : ¬(Finite TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_finite
-- homogeneous-cellularity-aleph-one: homogeneous = true
public theorem cert54acaeb9a1b372ac : TopologyByExample.HomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: t2 = true
public theorem certfa0611825ca67073 : T2Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- homogeneous-cellularity-aleph-one: torsion-homeomorphism-group = false
public theorem cert60b853c3e76fa1d9 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
    TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_torsionHomeomorphismGroup
-- homogeneous-cellularity-aleph-one: zero-dimensional = true
public theorem cert8923d31db3aeec7e : ZeroDimensionalSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- Result homogeneous-cellularity-aleph-one/cellularity-and-weight: Cellularity $\aleph_1$ and weight $2^{\aleph_1}$
noncomputable example := @TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
assert_standard_axioms TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
-- Condition nonempty of homogeneous-cellularity-aleph-one
public theorem cert54fc82d40c1a3769 : Nonempty TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
    inferInstance
-- jia-dcpo
noncomputable example : TopologicalSpace TopologyByExample.JiaDcpo := inferInstance
-- jia-dcpo: baire = false
public theorem certeccf1e9b2df8317c : ¬(BaireSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_baireSpace
-- jia-dcpo: biconnected = false
public theorem certd12916955e7c5bae : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_biconnectedSpace
-- jia-dcpo: coherent = false
public theorem cert341a074ae9f72b7d : ¬(TopologyByExample.CoherentSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_coherentSpace
-- jia-dcpo: compact = false
public theorem certf0f793edb0a13ba1 : ¬(CompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_compactSpace
-- jia-dcpo: countable = true
public theorem certfb09b3002d6b7565 : Countable TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: countably-metacompact = false
public theorem certdfbe18d1be9f7688 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_countablyMetacompactSpace
-- jia-dcpo: frechet-urysohn = false
public theorem certfebb4986e30040d6 : ¬(FrechetUrysohnSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_frechetUrysohnSpace
-- jia-dcpo: hyperconnected = true
public theorem certe4f1eb3e6d9b9f92 : PreirreducibleSpace TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: limit-point-compact = false
public theorem certaec8f2492ffcc71d : ¬(∀ s : Set TopologyByExample.JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_limitPointCompact
-- jia-dcpo: locally-path-connected = true
public theorem cert21f0adfb96f2a1a2 : LocallyPathConnectedSpace TopologyByExample.JiaDcpo :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_locallyPathConnectedSpace
-- jia-dcpo: scott = true
public theorem cert6bbdc748e499c6da : TopologyByExample.ScottTopologySpace TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: sober = false
public theorem cert4ef46b58799c3aca : ¬(TopologyByExample.SoberSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.JiaDcpo.not_soberSpace
-- jia-dcpo: t0 = true
public theorem cert754c2a17dcfc8412 : T0Space TopologyByExample.JiaDcpo :=
    inferInstance
-- jia-dcpo: weakly-locally-compact = false
public theorem cert8ba0293f91b494f2 : ¬(WeaklyLocallyCompactSpace TopologyByExample.JiaDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.jiaDcpo_not_weaklyLocallyCompactSpace
-- jia-dcpo: well-filtered = true
public theorem cert1f2b85fe4a1ab72a : TopologyByExample.WellFilteredSpace TopologyByExample.JiaDcpo :=
    TopologyByExample.JiaDcpo.wellFilteredSpace
-- Condition nonempty of jia-dcpo
public theorem cert33c4efb30f721208 : Nonempty TopologyByExample.JiaDcpo :=
    inferInstance
-- Condition nontrivial of jia-dcpo
public theorem cert1b0b244438e7f7c7 : Nontrivial TopologyByExample.JiaDcpo :=
    inferInstance
-- klein-bottle-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × unitInterval) := inferInstance
-- klein-bottle-cylinder: homogeneous = false
public theorem certe8e7fa1ea97fed5d : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CWKleinBottle × unitInterval)) :=
    TopologyByExample.CWKleinBottle.cylinder_not_homogeneous
-- large-rigid-dyadic-continuum
noncomputable example : TopologicalSpace TopologyByExample.RigidCubeQuotient.Continuum := inferInstance
-- large-rigid-dyadic-continuum: arc-connected = true
public theorem cert2ae2e8c6cf099cec : TopologyByExample.ArcConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.arcConnectedSpace
-- large-rigid-dyadic-continuum: cardinality-at-most-2-to-c = false
public theorem certc9d2b5cba725c7c3 : ¬(Cardinal.mk TopologyByExample.RigidCubeQuotient.Continuum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_cardinalityAtMostTwoToContinuum
-- large-rigid-dyadic-continuum: compact = true
public theorem cert8e0e7b05b8cb72bf : CompactSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    inferInstance
-- large-rigid-dyadic-continuum: contains-beta-nat = true
public theorem certc9f599f7b0008f96 : TopologyByExample.ContainsBetaNat TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.containsBetaNat
-- large-rigid-dyadic-continuum: dyadic = true
public theorem certd658c5b2ca7c026d : TopologyByExample.DyadicSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.dyadic
-- large-rigid-dyadic-continuum: has-countable-dispersion-set = false
public theorem cert266c4bb7eedec939 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.no_dispersion
-- large-rigid-dyadic-continuum: locally-arc-connected = true
public theorem cert7c9b5c6cf247708b : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.locallyArcConnectedSpace
-- large-rigid-dyadic-continuum: locally-path-connected = true
public theorem cert0d1b611cec781641 : LocallyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.locallyPathConnected
-- large-rigid-dyadic-continuum: rigid = true
public theorem cert3bcd755c27253c65 : TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Continuum :=
    TopologyByExample.RigidCubeQuotient.Continuum.rigid
-- large-rigid-dyadic-continuum: second-countable = false
public theorem cert5a5cd5d89b9025c4 : ¬(SecondCountableTopology TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_secondCountableTopology
-- large-rigid-dyadic-continuum: separable = false
public theorem certdb859dd272f84f4f : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RigidCubeQuotient.Continuum) :=
    TopologyByExample.RigidCubeQuotient.Continuum.not_separableSpace
-- large-rigid-dyadic-continuum: t2 = true
public theorem certb3425ea062c564d1 : T2Space TopologyByExample.RigidCubeQuotient.Continuum :=
    inferInstance
-- lex-omega1-times-int-top
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop := inferInstance
-- lex-omega1-times-int-top: almost-discrete = true
public theorem certff8a266275490be1 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.lexTop_almostDiscrete
-- lex-omega1-times-int-top: anticompact = true
public theorem cert51d98f685170a2cc : TopologyByExample.AnticompactSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_anticompact
-- lex-omega1-times-int-top: cardinality-at-most-2-to-c = true
public theorem certcaf2fff069117ed3 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_cardLeTwoPowC
-- Case 1 of lex-omega1-times-int-top/cardinality-c: ch → cardinality-c = true
public theorem certa4f050d5b922e0be : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 2 of lex-omega1-times-int-top/cardinality-c: ~ch → cardinality-c = false
public theorem certf0b6dac70f98cb6d : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 1 of lex-omega1-times-int-top/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certca3e7cdff1b9f6f6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- Case 2 of lex-omega1-times-int-top/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert59e0b4a032b79fcd : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.lexOmegaOneIntTop_cardinality
-- lex-omega1-times-int-top: extremally-disconnected = false
public theorem cert3f65f393056345a4 : ¬(ExtremallyDisconnected TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop) :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_not_extremallyDisconnected
-- lex-omega1-times-int-top: first-countable = false
public theorem certeb8599f25ab836de : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop) :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_not_firstCountable
-- lex-omega1-times-int-top: hereditarily-paracompact = true
public theorem cert8ddaa38d49e0e7e2 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_hereditarilyParacompact
-- lex-omega1-times-int-top: lindelof = true
public theorem certe48ecac2f991e1f9 : LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_lindelof
-- lex-omega1-times-int-top: linearly-orderable = true
public theorem cert359d6328cd08ccec : ∃ o : LinearOrder TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop, @OrderTopology TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop _ o.toPreorder :=
    TopologyByExample.OpenProblemFrontierSpaces.lexOmegaOneIntTop_linearlyOrderable
-- Condition nonempty of lex-omega1-times-int-top
public theorem certa64302fe0d732f5e : Nonempty TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop :=
    inferInstance
-- lexicographic-integer-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
-- lexicographic-integer-omega-one: admits-topological-group-structure = true
public theorem certf5298ea8e24299ae : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.admitsGroup
-- lexicographic-integer-omega-one: anticompact = true
public theorem cert4be0fd26a4f65032 : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
-- lexicographic-integer-omega-one: baire = true
public theorem certbee720b5e34564f0 : BaireSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instBaireSpace
-- lexicographic-integer-omega-one: cardinality-aleph-one = false
public theorem cert1f8272f04eb616b0 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_power TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
-- lexicographic-integer-omega-one: cardinality-at-most-2-to-c = true
public theorem certe528c74aa453aaa1 : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_atMost
-- Case 1 of lexicographic-integer-omega-one/cardinality-c: continuum-power-aleph-one → cardinality-c = true
public theorem certbd1979ae5e0c44d8 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_continuum
-- Case 2 of lexicographic-integer-omega-one/cardinality-c: ~continuum-power-aleph-one → cardinality-c = false
public theorem certe9f1e544e2932453 : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_not_continuum
-- lexicographic-integer-omega-one: cardinality-less-than-c = false
public theorem cert6c7b5e7f9bdb8d42 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
-- lexicographic-integer-omega-one: closed-discrete-continuum = true
public theorem certd1853c5a75d97d2f : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
-- lexicographic-integer-omega-one: extremally-disconnected = false
public theorem cert419e61cef2d67ed9 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_extremallyDisconnected
-- lexicographic-integer-omega-one: hereditarily-paracompact = true
public theorem cert42fee56fcd3ec19d : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.CoverMore.lex
-- lexicographic-integer-omega-one: homogeneous = true
public theorem cert5560c1cec208f28b : TopologyByExample.HomogeneousSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.homogeneousSpace
-- lexicographic-integer-omega-one: linearly-orderable = true
public theorem cert884cbf480a9316d7 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder :=
    TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
-- lexicographic-integer-omega-one: p-space = true
public theorem certe8c0e9e3865a9ecd : TopologyByExample.PSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.pSpace
-- lexicographic-integer-omega-one: paracompact = true
public theorem certdbd3bf70d0c97ac1 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
-- lexicographic-integer-omega-one: perfectly-normal = false
public theorem cert823f34feeb0dabe8 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
-- lexicographic-integer-omega-one: scattered = false
public theorem cert4ef724b8785aec65 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_scattered
-- lexicographic-integer-omega-one: strongly-choquet = true
public theorem cert9cb2afdb379ecc97 : TopologyByExample.StronglyChoquetSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.StronglyChoquetSpace.lex
-- lexicographic-integer-omega-one: weakly-locally-compact = false
public theorem cert089fce444e3c3ad3 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
-- lexicographic-integer-omega-one: well-based = true
public theorem certa53125dc12946869 : TopologyByExample.RadialMore.WellBased TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.RadialMore.lex
-- lexicographic-integer-omega-one: zero-dimensional = true
public theorem certe1e1d3acc845e2e8 : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
-- Result lexicographic-integer-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
-- Result lexicographic-integer-omega-one/continuum-cardinality: When the cardinality is continuum
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
-- Condition nonempty of lexicographic-integer-omega-one
public theorem cert279b7ad179b23f92 : Nonempty TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- Condition nontrivial of lexicographic-integer-omega-one
public theorem cert1e7b44c798cb54ca : Nontrivial TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- lexicographic-plane
noncomputable example : TopologicalSpace TopologyByExample.LexicographicPlane.X := inferInstance
-- lexicographic-plane: admits-topological-group-structure = true
public theorem cert26e5229ff6a05c5e : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.LexicographicPlane.X :=
    TopologyByExample.LexicographicPlane.admitsTopologicalGroupStructure_X
-- lexicographic-plane: has-countable-dispersion-set = false
public theorem certd671b562a32dd8bb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicPlane.X) :=
    TopologyByExample.LexicographicPlane.not_hasCountableDispersionSet_X
-- lexicographic-plane: linearly-orderable = true
public theorem certc7288ba977af5c24 : ∃ o : LinearOrder TopologyByExample.LexicographicPlane.X, @OrderTopology TopologyByExample.LexicographicPlane.X _ o.toPreorder :=
    TopologyByExample.LexicographicPlane.linearlyOrderable_X
-- lexicographic-plane: cardinality-c = true
public theorem cert363e9743d407e779 : Cardinal.mk TopologyByExample.LexicographicPlane.X = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_lexPlane
-- lexicographic-plane: first-countable = true
public theorem certb62916c53fee9193 : FirstCountableTopology TopologyByExample.LexicographicPlane.X :=
    TopologyByExample.Cardinals.character_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.character_lexPlane)
-- lexicographic-plane: countable-chain-condition = false
public theorem certeddbbd6175246322 : ¬(∀ S : Set (Set TopologyByExample.LexicographicPlane.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_lexPlane))
-- lexicographic-plane: countable-extent = false
public theorem cert7717ae29ff52cd64 : ¬(∀ s : Set TopologyByExample.LexicographicPlane.X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.extent_lexPlane))
-- Condition nonempty of lexicographic-plane
public theorem certd3eaf1007a5d408d : Nonempty TopologyByExample.LexicographicPlane.X :=
    inferInstance
-- Condition nontrivial of lexicographic-plane
public theorem cert5af060ce419a872e : Nontrivial TopologyByExample.LexicographicPlane.X :=
    inferInstance
-- list-wedge-solomon-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Solomon := inferInstance
-- list-wedge-solomon-bouquet: countably-metacompact = false
public theorem cert959dc98f0538f082 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ListWedge.Solomon) :=
    TopologyByExample.ListWedge.Solomon.not_countablyMetacompactSpace
-- list-wedge-solomon-bouquet: fixed-point-property = false
public theorem cert97f532edd3fd9367 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Solomon) :=
    TopologyByExample.ListWedge.Solomon.not_fixedPointProperty
-- list-wedge-solomon-bouquet: has-dispersion-point = true
public theorem certe6dba5ec7397d789 : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- list-wedge-solomon-bouquet: t1 = true
public theorem certbb19c689ec9d82b9 : T1Space TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- Condition nonempty of list-wedge-solomon-bouquet
public theorem certf376d2f793329c13 : Nonempty TopologyByExample.ListWedge.Solomon :=
    inferInstance
-- luzin-compact-s-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) := inferInstance
-- luzin-compact-s-space: cardinality-at-most-c = true
public theorem cert7ecfcf95bfd97906 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCompactS.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.LuzinCompactS.cardinalityAtMostContinuum
-- luzin-compact-s-space: cardinality-c = true
public theorem cert9f0b172dddbad318 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LuzinCompactS.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.luzinCompactS_cardinalityContinuum required_pos_ch
-- luzin-compact-s-space: compact = true
public theorem certe5b9abcb58779e16 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.compactSpace
-- luzin-compact-s-space: completely-normal = true
public theorem certf58b48641653de9b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.completelyNormalSpace
-- luzin-compact-s-space: first-countable = true
public theorem cert488d68e6119b6730 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.firstCountableTopology
-- luzin-compact-s-space: hereditarily-paracompact = false
public theorem cert1f88f96f6c67a1dd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_hereditarilyParacompactSpace
-- luzin-compact-s-space: hereditarily-separable = true
public theorem cert4c5c120b3dabc457 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.hereditarilySeparableSpace
-- luzin-compact-s-space: perfectly-normal = false
public theorem certac6b46dc66591c1b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(PerfectlyNormalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_perfectlyNormalSpace
-- luzin-compact-s-space: scattered = false
public theorem cert63d0c0505fe180fe (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch)) :=
    TopologyByExample.LuzinCompactS.not_scatteredSpace
-- luzin-compact-s-space: separable = true
public theorem certbcf977f2e088ea55 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.separableSpace
-- luzin-compact-s-space: t2 = true
public theorem cert13d04bca67542d58 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.t2Space
-- luzin-compact-s-space: weight-at-most-c = true
public theorem cert1b2007cec975bd86 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.weightAtMostContinuum
-- luzin-compact-s-space: zero-dimensional = true
public theorem cert9fd34988f7347bd3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.zeroDimensionalSpace
-- Condition nonempty of luzin-compact-s-space
public theorem cert5fdfedfe5ced5a4b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.nonempty
-- Condition nontrivial of luzin-compact-s-space
public theorem certd2c1402b1f0b8653 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.LuzinCompactS.Space required_pos_ch) :=
    TopologyByExample.LuzinCompactS.nontrivial
-- many-chains-top-scott
noncomputable example : TopologicalSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := inferInstance
-- many-chains-top-scott: baire = true
public theorem certa0430c0bfcbd86a5 : BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.baire
-- many-chains-top-scott: biconnected = false
public theorem cert52bde7e0c4cc8d3c : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_biconnectedSpace
-- many-chains-top-scott: coherent = true
public theorem certcf6ac1a3bdefbdb1 : TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.coherent
-- many-chains-top-scott: compact = false
public theorem certac84f9d9da2872d5 : ¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_compact
-- many-chains-top-scott: core-compact = false
public theorem cert39587f2ca648b273 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_coreCompactSpace
-- many-chains-top-scott: countable = true
public theorem cert4c59e5505edcc3e7 : Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- many-chains-top-scott: frechet-urysohn = true
public theorem cert46072f509e62e85b : FrechetUrysohnSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.MediumCluster10.manyChainsTop_frechetUrysohnSpace
-- many-chains-top-scott: hyperconnected = true
public theorem cert9f3c702d258398e7 : PreirreducibleSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.hyperconnected
-- many-chains-top-scott: limit-point-compact = false
public theorem certa5e9699c2b6e5ed7 : ¬(∀ s : Set TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_limitPointCompact
-- many-chains-top-scott: locally-path-connected = true
public theorem cert343fcfe9f516bbf2 : LocallyPathConnectedSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.MediumCluster10.manyChainsTop_locallyPathConnectedSpace
-- many-chains-top-scott: scattered = false
public theorem cert9531211e0993e24d : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_scatteredSpace
-- many-chains-top-scott: scott = true
public theorem cert98302cf9a498b83e : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.scottTopologySpace
-- many-chains-top-scott: sober = true
public theorem cert7fce157e6ca1f76d : TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.sober
-- many-chains-top-scott: weakly-locally-compact = false
public theorem cert256009bdce9b8556 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    TopologyByExample.MediumCluster10.manyChainsTop_not_weaklyLocallyCompactSpace
-- Condition nonempty of many-chains-top-scott
public theorem certd3dffce376ee06f1 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- Condition nontrivial of many-chains-top-scott
public theorem cert8852439254e8bca2 : Nontrivial TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
    inferInstance
-- metric-port-bouquet-balogh
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) := inferInstance
-- metric-port-bouquet-balogh: biconnected = true
public theorem cert1d1223710f7df9c0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.biconnectedSpace required_pos_ch
-- metric-port-bouquet-balogh: completely-normal = true
public theorem cert1471b0f031c30d69 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.completelyNormalSpace required_pos_ch
-- metric-port-bouquet-balogh: countable-chain-condition = false
public theorem cert393ec15ffc288daf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ S : Set (Set (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_ccc required_pos_ch
-- metric-port-bouquet-balogh: countably-metacompact = false
public theorem cert7b49c11b2c6def31 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghOnly.not_countablyMetacompactSpace required_pos_ch
-- metric-port-bouquet-balogh: has-dispersion-point = false
public theorem cert344f56f065caa9de (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.CHBouquet.BaloghOnly.not_hasDispersionPoint required_pos_ch
-- metric-port-bouquet-balogh: second-category = true
public theorem certdecc29236c801b70 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_isMeagre_univ required_pos_ch
-- metric-port-bouquet-balogh: sequentially-discrete = false
public theorem cert4c2075835da1ec23 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch)) :=
    TopologyByExample.MainClosures.chBouquetBaloghOnly_not_sequentiallyDiscreteSpace required_pos_ch
-- metric-port-bouquet-balogh: t2 = true
public theorem cert6e3c2560a84dc26c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.t2Space required_pos_ch
-- Condition nonempty of metric-port-bouquet-balogh
public theorem certbd4afa0094218681 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.nonempty required_pos_ch
-- Condition nontrivial of metric-port-bouquet-balogh
public theorem cert41bb3b75562c5d8b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHBouquet.BaloghOnly required_pos_ch) :=
    TopologyByExample.CHBouquet.BaloghOnly.nontrivial required_pos_ch
-- nat-two-tops-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NatTwoTopsAlexSpace := inferInstance
-- nat-two-tops-alexandrov: alexandrov = true
public theorem certac593f1fd21617a4 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
-- nat-two-tops-alexandrov: baire = true
public theorem certae399e0a233421c3 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
-- nat-two-tops-alexandrov: completely-normal = true
public theorem certd81428071d57a639 : CompletelyNormalSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.natTwoTopsAlexSpace_completelyNormalSpace
-- nat-two-tops-alexandrov: countable = true
public theorem certbe143742cb8939d1 : Countable TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instCountable
-- nat-two-tops-alexandrov: d-space = false
public theorem certe06a28bc3ab02312 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
-- nat-two-tops-alexandrov: extremally-disconnected = false
public theorem certa595e9c490b48f56 : ¬(ExtremallyDisconnected TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.natTwoTopsAlexSpace_not_extremallyDisconnected
-- nat-two-tops-alexandrov: finite = false
public theorem certa8054dcb90b3a660 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_finite
-- nat-two-tops-alexandrov: has-isolated-point = true
public theorem certfcabb8b21d1a40de : TopologyByExample.HasIsolatedPoint TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.hasIsolatedPoint
-- nat-two-tops-alexandrov: hyperconnected = false
public theorem cert3dc6ee23f47e0d76 : ¬(PreirreducibleSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_preirreducibleSpace
-- nat-two-tops-alexandrov: noetherian = true
public theorem cert9e5cdab8887c6cf9 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
-- nat-two-tops-alexandrov: path-connected = true
public theorem cert7e0694176e894b04 : TopologyByExample.PathPreconnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.natTwoTopsAlexSpace_pathPreconnectedSpace
-- nat-two-tops-alexandrov: scott = true
public theorem cert94da1a23540e5892 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
-- nat-two-tops-alexandrov: semiregular = false
public theorem cert8d6ae322635174b4 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.natTwoTopsAlexSpace_not_semiregularSpace
-- nat-two-tops-alexandrov: t0 = true
public theorem cert1e480b63cccaf8a6 : T0Space TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.instT0Space
-- nat-two-tops-alexandrov: t1 = false
public theorem cert7652f288c0742e87 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) :=
    TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
-- nat-two-tops-alexandrov: ultraconnected = true
public theorem cert776d0b0996db3b56 : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
    TopologyByExample.NatTwoTopsAlexSpace.ultraconnectedSpace
-- Condition nonempty of nat-two-tops-alexandrov
public theorem cert33c8478ca7383c5b : Nonempty TopologyByExample.NatTwoTopsAlexSpace :=
    inferInstance
-- omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOne := inferInstance
-- omega-one: cardinality-aleph-one = true
public theorem cert3a748bcc6c3ed78d : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.omegaOne
-- omega-one: cardinality-at-most-2-to-c = true
public theorem cert11bf909a3602bee0 : Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOne_cardinalityAtMostTwoToContinuum
-- omega-one: cardinality-at-most-c = true
public theorem cert857098321d28549d : Cardinal.mk TopologyByExample.OmegaOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 1 of omega-one/cardinality-c: ch → cardinality-c = true
public theorem certd0721bb577f888ab : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 2 of omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem certd72e02c10c1e11e2 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 1 of omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certef8b7a552a7e0051 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- Case 2 of omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certae2bbf20b9b5319b : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne
-- omega-one: compact = false
public theorem certb7aa6e97861f2cac : ¬(CompactSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_compactSpace
-- omega-one: countable-chain-condition = false
public theorem cert2acdffdf73ef78be : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOne.not_countableChainCondition
-- omega-one: embeds-in-w-group = true
public theorem cert9ed8e0d570b04847 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne :=
    TopologyByExample.PointGames.omegaOne.2
-- omega-one: finite-cantor-bendixson-rank = false
public theorem cert8c465e0747b9821d : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_finiteRank
-- omega-one: finitely-many-orbits = false
public theorem certa2fd0d72cd8b1e8f : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.omegaOne_not_finitelyManyOrbits
-- omega-one: first-countable = true
public theorem certded3ee4cf1cb964f : FirstCountableTopology TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.instFirstCountableTopology
-- omega-one: linearly-orderable = true
public theorem certf9d27a8b5e38e5f9 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder :=
    TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
-- omega-one: locally-countable = true
public theorem cert090950b24d5aab70 : TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.locallyCountable
-- omega-one: omega-bounded = true
public theorem cert4319c8463ae8a211 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) :=
    TopologyByExample.OmegaOne.omegaBounded
-- omega-one: ordinal-space = true
public theorem cert7935ec09dc977727 : TopologyByExample.OrdinalTopologySpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.ordinalTopology
-- omega-one: perfectly-normal = false
public theorem cert6c969385b539a1ef : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_perfectlyNormalSpace
-- omega-one: proximal = true
public theorem certc7687264db6045a7 : TopologyByExample.ProximalSpace TopologyByExample.OmegaOne :=
    TopologyByExample.PointGames.omegaOne.1
-- omega-one: scattered = true
public theorem cert0b5ca474d7db200d : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.scatteredSpace
-- omega-one: shrinking = true
public theorem certdcc5d5cf95c07718 : TopologyByExample.ShrinkingSpace TopologyByExample.OmegaOne :=
    TopologyByExample.SatV2.shrinkingSpace_omegaOne
-- omega-one: ultranormal = true
public theorem cert27e821d151bd50c4 : TopologyByExample.UltranormalSpace TopologyByExample.OmegaOne :=
    TopologyByExample.SatV3.omegaOne_ultranormalSpace
-- omega-one: weakly-lindelof = false
public theorem cert0487268905ddfefa : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
-- omega-one: weakly-locally-compact = true
public theorem cert685c87b5423f7665 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne :=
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
public theorem cert80f96087ffb1aca6 : Nonempty TopologyByExample.OmegaOne :=
    inferInstance
-- Condition nontrivial of omega-one
public theorem cert169e238aa81c2a4e : Nontrivial TopologyByExample.OmegaOne :=
    inferInstance
-- omega-one-tail-poset-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailPosetIndiscrete := inferInstance
-- omega-one-tail-poset-indiscrete: arc-connected = false
public theorem cert42b9017fd92c0370 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_arcConnectedSpace
-- omega-one-tail-poset-indiscrete: biconnected = false
public theorem cert2aa86ac8a5a7fe03 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_biconnectedSpace
-- omega-one-tail-poset-indiscrete: cardinality-at-most-2-to-c = true
public theorem certca0dc35390fbebc7 : Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-poset-indiscrete/cardinality-c: ch → cardinality-c = true
public theorem cert32882498a86edc6a : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-poset-indiscrete/cardinality-c: ~ch → cardinality-c = false
public theorem cert017fcfcd036bd5ae : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-poset-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certd21c88e4000f6238 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-poset-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert00d12d97e99375c5 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.cardinal_aleph_one
-- omega-one-tail-poset-indiscrete: coherent = false
public theorem cert25c61eca19e059fe : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.not_coherent
-- omega-one-tail-poset-indiscrete: compact = false
public theorem cert58ce2bbf3d0080f7 : ¬(CompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_compactSpace
-- omega-one-tail-poset-indiscrete: completely-normal = false
public theorem certe7d308760b72b134 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_completelyNormalSpace
-- omega-one-tail-poset-indiscrete: contractible = true
public theorem certb9be206ea5f7e7b6 : ContractibleSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-poset-indiscrete: countably-compact = true
public theorem certd7df2889eddbb8f7 : CountablyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.countablyCompactSpace
-- omega-one-tail-poset-indiscrete: finitely-many-orbits = false
public theorem cert0e83cf084813395d : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-poset-indiscrete: first-countable = true
public theorem cert84cc25dbf6ffe36b : FirstCountableTopology TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.firstCountable
-- omega-one-tail-poset-indiscrete: h-space = true
public theorem cert0acc2754fbdfd7ce : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-poset-indiscrete: has-countable-dispersion-set = false
public theorem cert21135ca6a262c5b5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-poset-indiscrete: homeomorphism-fixed-point-property = true
public theorem certe43dbe05f76afc32 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-poset-indiscrete: hyperconnected = true
public theorem cert1bfdf845ce43ac74 : PreirreducibleSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.hyperconnected
-- omega-one-tail-poset-indiscrete: locally-compact = true
public theorem certb8f36d3f5a1bca0d : LocallyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.locallyCompact
-- omega-one-tail-poset-indiscrete: locally-path-connected = true
public theorem cert21c479e26699ca94 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.locallyPathConnectedSpace
-- omega-one-tail-poset-indiscrete: locally-relatively-compact = false
public theorem cert2eeaca1c45e53eb7 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-poset-indiscrete: omega-bounded = false
public theorem cert144c6c50f46cfc74 : ¬(∀ s : Set TopologyByExample.OmegaOneTailPosetIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-poset-indiscrete: regular = false
public theorem certf6436302709d2692 : ¬(RegularSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_regularSpace
-- omega-one-tail-poset-indiscrete: second-category = true
public theorem cert446bff529c021825 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.secondCategory
-- omega-one-tail-poset-indiscrete: semiregular = false
public theorem cert43e64e28d5859230 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-poset-indiscrete: separable = true
public theorem certed1b2311b9386c61 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.PosetIndiscrete.separable
-- omega-one-tail-poset-indiscrete: sequentially-compact = true
public theorem cert578be000ad583975 : SeqCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-poset-indiscrete: t0 = false
public theorem certcd315031fa7fc37e : ¬(T0Space TopologyByExample.OmegaOneTailPosetIndiscrete) :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.not_t0Space
-- omega-one-tail-poset-indiscrete: ultraconnected = true
public theorem cert7677e051e6908ab8 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.ultraconnectedSpace
-- omega-one-tail-poset-indiscrete: weakly-locally-compact = true
public theorem certca10ba6686e78a36 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-poset-indiscrete: cardinality-aleph-one = true
public theorem cert3cd90c4660bfbd12 : Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-poset-indiscrete: hereditarily-separable = true
public theorem certf8a878e52efd7f36 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-poset-indiscrete
public theorem cert476c65d34a99ab40 : Nonempty TopologyByExample.OmegaOneTailPosetIndiscrete :=
    TopologyByExample.OmegaOneTailPosetIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-poset-indiscrete
public theorem cert7645f7961699d887 : Nontrivial TopologyByExample.OmegaOneTailPosetIndiscrete :=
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
public theorem cert2e64d5a9f65cbc3e : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.hfpp
-- open-long-ray-upper: homogeneous = true
public theorem certf30f9537501a7666 : TopologyByExample.HomogeneousSpace (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.homogeneous
-- open-long-ray-upper: t1 = false
public theorem cert882408874f6dfc19 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    TopologyByExample.OpenLongRayUpper.not_t1
-- open-long-ray-upper: cardinality-c = true
public theorem certc2965f98f5611157 : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OpenLongRay) = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_openLongRayUpper
-- open-long-ray-upper: weight-at-most-c = true
public theorem cert6a9c882f582de568 : TopologyByExample.WeightAtMostContinuum (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_openLongRayUpper.le)
-- open-long-ray-upper: second-countable = false
public theorem cert12b2f65ac3524163 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.weight_openLongRayUpper.ge))
-- open-long-ray-upper: hereditarily-lindelof = true
public theorem certd33202cd172636d6 : HereditarilyLindelofSpace (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.hereditaryLindelof_countable_iff.mp (TopologyByExample.Cardinals.Standard.hereditaryLindelof_openLongRayUpper)
-- open-long-ray-upper: countable-network = false
public theorem cert488069af11750b50 : ¬(TopologyByExample.CountableNetwork (Topology.WithUpperSet TopologyByExample.OpenLongRay)) :=
    mt TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.networkWeight_openLongRayUpper.ge))
-- Condition nontrivial of open-long-ray-upper
public theorem certedf6096a2f5fe2de : Nontrivial (Topology.WithUpperSet TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRayUpper.nontrivial
-- plane
noncomputable example : TopologicalSpace (ℝ × ℝ) := inferInstance
-- plane: admits-topological-group-structure = true
public theorem cert938013c724ac79da : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
-- plane: contractible = true
public theorem certcf58ea7e10c0a720 : ContractibleSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_contractible
-- plane: countable-dense-homogeneous = true
public theorem certa893da2bb32a8203 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
-- plane: dim-at-most-one = false
public theorem certdb6753fc61823000 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
-- plane: embeddable-in-real-line = false
public theorem cert0f6daae729bd8377 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
-- plane: finite-dimensional = true
public theorem cert0aad863c8d36bafd : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) :=
    TopologyByExample.PolishSpaces.plane_finiteDimensional
-- plane: has-countable-dispersion-set = false
public theorem certd06d8aeb5b9a7a4c : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) :=
    TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
-- plane: locally-orderable = false
public theorem certec74dbd6f4ea3d03 : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) :=
    TopologyByExample.LocalOrder.plane
-- plane: strongly-locally-homogeneous = true
public theorem cert58ff59a85a6417c3 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × ℝ) :=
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
public theorem cert9bd434aed1ecd6fe : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedRationalExtension.denseTrace
-- pointed-rational-extension: cardinality-c = true
public theorem certeeaf1f63962b0889 : Cardinal.mk TopologyByExample.PointedRationalExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- pointed-rational-extension: closed-discrete-continuum = true
public theorem cert32c305192c60a700 : ∃ s : Set TopologyByExample.PointedRationalExtension, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.PointedRationalExtension.exists_closed_discrete_continuum_le
-- pointed-rational-extension: connected = true
public theorem cert4ccce0f0779662a7 : PreconnectedSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.preconnectedSpace
-- pointed-rational-extension: countably-metacompact = true
public theorem certb153b6c5fb662997 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.countablyMetacompactSpace
-- pointed-rational-extension: cut-point-space = true
public theorem cert350da1667e6e5c63 : TopologyByExample.CutPointSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.cutPointSpace
-- pointed-rational-extension: developable = true
public theorem cert548cdd73ec0b34c6 : TopologyByExample.Develop.Developable TopologyByExample.PointedRationalExtension :=
    TopologyByExample.Develop.pointed
-- pointed-rational-extension: first-countable = true
public theorem certaacfb8d11c4a762c : FirstCountableTopology TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.firstCountableTopology
-- pointed-rational-extension: fixed-point-property = false
public theorem certaa529052c3677814 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_fixedPointProperty
-- pointed-rational-extension: has-countable-dispersion-set = true
public theorem cert064e664ffc993a24 : TopologyByExample.HasCountableDispersionSet TopologyByExample.PointedRationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.pointedRationalExtension_hasCountableDispersionSet
-- pointed-rational-extension: homogeneous = true
public theorem cert95838266a70d0ed1 : TopologyByExample.HomogeneousSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.rational_homogeneous
-- pointed-rational-extension: locally-connected = false
public theorem cert77cefa3e26ef8810 : ¬(LocallyConnectedSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_locallyConnectedSpace
-- pointed-rational-extension: locally-countable = true
public theorem certa49286fc5d0794e3 : TopologyByExample.LocallyCountableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.locallyCountable
-- pointed-rational-extension: locally-metrizable = true
public theorem cert096ff6d9b19295eb : TopologyByExample.LocallyMetrizableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.LocalMore.pointed
-- pointed-rational-extension: pseudocompact = false
public theorem cert3b8b6ed68e807952 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_pseudocompactSpace
-- pointed-rational-extension: second-category = false
public theorem certc1e2b0fbe4590d34 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.PointedRationalExtension)) :=
    TopologyByExample.PointedRationalExtension.not_not_isMeagre_univ
-- pointed-rational-extension: semiregular = false
public theorem cert8bfd19b8fffedd3a : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_semiregularSpace
-- pointed-rational-extension: separable = true
public theorem certa0e64562a035f7a6 : TopologicalSpace.SeparableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.separableSpace
-- pointed-rational-extension: sigma-connected = false
public theorem cert6823fb3b806fe470 : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.RadialMore.pointed
-- pointed-rational-extension: sigma-locally-finite-k-network = true
public theorem certcddfa7698bc34788 : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedExtension.sigmaLocallyFiniteKNetwork
-- pointed-rational-extension: submetrizable = true
public theorem cert4cede95b248a3bf5 : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.submetrizableSpace
-- pointed-rational-extension: totally-path-disconnected = true
public theorem cert355fe2fa0ef96bf0 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.totallyPathDisconnectedSpace
-- Result pointed-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedRationalExtension.closure_eq
-- Result pointed-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of pointed-rational-extension
public theorem cert17a81522b60b63c2 : Nonempty TopologyByExample.PointedRationalExtension :=
    inferInstance
-- radial-interval
noncomputable example : TopologicalSpace TopologyByExample.RadialInterval := inferInstance
-- radial-interval: alpha-4 = false
public theorem certeafe679c49bc5132 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.RadialInterval) :=
    TopologyByExample.Alpha.radial
-- radial-interval: baire = true
public theorem certdd6c91fabd480bf3 : BaireSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: cardinality-c = true
public theorem certf586930971e6bb08 : Cardinal.mk TopologyByExample.RadialInterval = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-interval: closed-discrete-continuum = true
public theorem certa77c7fe8b9e5e37f : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
-- radial-interval: contractible = true
public theorem cert4717c984a3f2bf5a : ContractibleSpace TopologyByExample.RadialInterval :=
    TopologyByExample.HomotopyMore.radialInterval
-- radial-interval: cut-point-space = true
public theorem cert575ba986b237e568 : TopologyByExample.CutPointSpace TopologyByExample.RadialInterval :=
    TopologyByExample.CutMore.interval
-- radial-interval: cw-complex = true
public theorem cert73a17f29c2aa7cab : TopologyByExample.CWComplexSpace TopologyByExample.RadialInterval :=
    TopologyByExample.CWComplexes.radialInterval_cw
-- radial-interval: first-countable = false
public theorem cert8728cf876602ff19 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_firstCountableTopology
-- radial-interval: fixed-point-property = false
public theorem cert159e033de834987e : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_fixedPointProperty
-- radial-interval: frechet-urysohn = true
public theorem cert01840aad5b023ee0 : FrechetUrysohnSpace TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.frechet
-- radial-interval: has-countable-dispersion-set = false
public theorem certcea6a29a19b36796 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialInterval) :=
    TopologyByExample.TailCleanupMainClosures.radialInterval_not_hasCountableDispersionSet
-- radial-interval: homogeneous = false
public theorem cert82be74894b4f5517 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_homogeneous
-- radial-interval: locally-arc-connected = true
public theorem cert6da3d2758b5f27d9 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.locallyArcConnectedSpace
-- radial-interval: paracompact = true
public theorem certca8da0cdd38e5f29 : ParacompactSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: path-connected = true
public theorem cert86382725cb12b50d : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: perfectly-normal = true
public theorem cert3b4a0b1584a8dbd0 : PerfectlyNormalSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: separable-compression = true
public theorem cert887a929d42fdd29d : TopologyByExample.SeparableCompression TopologyByExample.RadialInterval :=
    TopologyByExample.SeparableCompression.interval
-- radial-interval: sigma-locally-finite-k-network = false
public theorem cert7f3b59d135f97cb4 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_sigmaLocallyFiniteKNetwork
-- radial-interval: sigma-locally-finite-network = true
public theorem cert0308376cf60495f0 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.sigmaLocallyFiniteNetwork
-- radial-interval: strongly-choquet = true
public theorem certcc8586bd805513d9 : TopologyByExample.StronglyChoquetSpace TopologyByExample.RadialInterval :=
    TopologyByExample.StronglyChoquetSpace.radial
-- radial-interval: t1 = true
public theorem cert63918f45dfbe9ee2 : T1Space TopologyByExample.RadialInterval :=
    inferInstance
-- Result radial-interval/wedge: The radial interval topology is the wedge of the lines through the origin
noncomputable example := @TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
assert_standard_axioms TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
-- Condition nonempty of radial-interval
public theorem cert7a03d1a6ce8ea68e : Nonempty TopologyByExample.RadialInterval :=
    inferInstance
-- ray-extension-comb
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionComb := inferInstance
-- ray-extension-comb: arc-connected = true
public theorem cert0b8fd1ec02d55ab8 : TopologyByExample.ArcConnectedSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.arcConnectedSpace
-- ray-extension-comb: biconnected = false
public theorem cert8442cd8d2120a50c : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_biconnectedSpace
-- ray-extension-comb: coherent = true
public theorem cert9676fab7b80e7a98 : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.coherentSpace
-- ray-extension-comb: completely-normal = true
public theorem certf449c582cf90c0cf : CompletelyNormalSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.completelyNormalSpace
-- ray-extension-comb: countably-metacompact = false
public theorem cert2549b45271e11e0b : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_countablyMetacompactSpace
-- ray-extension-comb: has-countable-dispersion-set = false
public theorem cert19880e4eca1e5f74 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_hasCountableDispersionSet
-- ray-extension-comb: locally-compact = true
public theorem cert3b8689afe20ceafc : LocallyCompactSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.locallyCompactSpace
-- ray-extension-comb: locally-connected = false
public theorem cert8175b61581286ae7 : ¬(LocallyConnectedSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_locallyConnectedSpace
-- ray-extension-comb: locally-relatively-compact = false
public theorem cert90ef7d7267bb5d7e : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_locallyRelativelyCompactSpace
-- ray-extension-comb: scattered = false
public theorem cert2846675ada1e21df : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.RayExtensionComb.not_scatteredSpace
-- ray-extension-comb: second-category = true
public theorem cert54eb16c0a91b7990 : ¬ IsMeagre (Set.univ : Set TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_isMeagre_univ
-- ray-extension-comb: second-countable = true
public theorem cert479115bc8cf590d6 : SecondCountableTopology TopologyByExample.RayExtensionComb :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.secondCountableTopology
-- ray-extension-comb: semiregular = false
public theorem cert792b2c998072a5f0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionComb) :=
    TopologyByExample.MediumCluster5MainClosures.RayExtensionCombClosures.not_semiregularSpace
-- ray-extension-comb: t0 = true
public theorem cert9f0f7499f415b7b3 : T0Space TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.t0Space
-- ray-extension-comb: ultraconnected = true
public theorem cert69bb4fc8e7a0ce19 : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.ultraconnectedSpace
-- Condition nonempty of ray-extension-comb
public theorem cert55743821e48e4ef3 : Nonempty TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.nonempty
-- Condition nontrivial of ray-extension-comb
public theorem cert4f99c321d2b493a2 : Nontrivial TopologyByExample.RayExtensionComb :=
    TopologyByExample.RayExtensionComb.nontrivial
-- rsw-space
noncomputable example : TopologicalSpace TopologyByExample.RSWSpace := inferInstance
-- rsw-space: compact-open-homeo-group = false
public theorem cert7ddcf54660a55c20 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_compactOpenHomeoGroup
-- rsw-space: completely-metrizable = true
public theorem certf481fe9394fb1485 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_completelyMetrizable
-- rsw-space: countable-dense-homogeneous = false
public theorem cert81c7c9f50f39ffd5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_countableDenseHomogeneous
-- rsw-space: has-isolated-point = true
public theorem certde88830d7fc00669 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_hasIsolatedPoint
-- rsw-space: rigid = false
public theorem cert3cea07b4275ac521 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_rigid
-- rsw-space: separable = true
public theorem certc8d94786c12e2cdf : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_separable
-- rsw-space: totally-separated = true
public theorem cert2b97a7fca4e9f46c : TotallySeparatedSpace TopologyByExample.RSWSpace :=
    TopologyByExample.rswSpace_totallySeparated
-- rsw-space: weakly-infinite-dimensional = false
public theorem cert50f377e534d74430 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) :=
    TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
-- Condition nonempty of rsw-space
public theorem cert3b177ecee53dbfd5 : Nonempty TopologyByExample.RSWSpace :=
    @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
-- Condition nontrivial of rsw-space
public theorem certc7358e646065e6d3 : Nontrivial TopologyByExample.RSWSpace :=
    not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance
-- rudin-manifold
noncomputable example : TopologicalSpace TopologyByExample.RudinManifold.Space := inferInstance
-- rudin-manifold: locally-n-euclidean = true
public theorem cert6f66fb460a5368da : TopologyByExample.LocalModels.Fixed false TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.locally_euclidean
-- rudin-manifold: locally-orderable = false
public theorem cert052be64548bb0beb : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.RudinManifold.Space) :=
    TopologyByExample.RudinManifold.not_locally_orderable
-- rudin-manifold: metrizable = false
public theorem cert08f3620005de49fc : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinManifold.Space) :=
    TopologyByExample.RudinManifold.not_metrizable
-- rudin-manifold: normal-hausdorff = true
public theorem cert2026e539bdbb6392 : NormalSpace TopologyByExample.RudinManifold.Space ∧ T2Space TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.normal_hausdorff
-- rudin-manifold: separable = true
public theorem cert9c6ac271da900a5b : TopologicalSpace.SeparableSpace TopologyByExample.RudinManifold.Space :=
    TopologyByExample.RudinManifold.separable
-- Condition nonempty of rudin-manifold
public theorem cert1e491ede78fac4b4 : Nonempty TopologyByExample.RudinManifold.Space :=
    inferInstance
-- Condition nontrivial of rudin-manifold
public theorem cert2a8fab5845beda95 : Nontrivial TopologyByExample.RudinManifold.Space :=
    inferInstance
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
public theorem cert02db4b91d639bed6 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicStrongSProdSeq.cardinalityAtMostContinuum
-- Case 1 of todorcevic-strong-s-prod-seq/cardinality-c: ch → cardinality-c = true
public theorem cert5eff94b52f54595e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 2 of todorcevic-strong-s-prod-seq/cardinality-c: ~ch → cardinality-c = false
public theorem cert02c82bec47ffdf60 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 1 of todorcevic-strong-s-prod-seq/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert46c6e6536e0eb4b2 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- Case 2 of todorcevic-strong-s-prod-seq/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert9a22955f0428b11e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TodorcevicStrongSProdSeq.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.CardinalityOnlyMainClosures.todorcevicStrongSProdSeq_cardinality
-- todorcevic-strong-s-prod-seq: compact = true
public theorem cert8e9dbe92e0eaf87d (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.compactSpace
-- todorcevic-strong-s-prod-seq: completely-normal = false
public theorem certf99142ca64d770de (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace TopologyByExample.TodorcevicStrongSProdSeq.Space) :=
    TopologyByExample.TodorcevicStrongSProdSeq.not_completelyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: first-countable = false
public theorem cert7bbf4a0a02a33745 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.TodorcevicStrongSProdSeq.Space) :=
    TopologyByExample.TodorcevicStrongSProdSeq.not_firstCountableTopology required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: frechet-urysohn = true
public theorem certae798c5e0e42f38d (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.frechetUrysohnSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: hereditarily-separable = true
public theorem certd11f55aaa03ceb43 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.hereditarilySeparableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: scattered = true
public theorem cert6c308919fdfcd5de (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.scatteredSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: separable = true
public theorem cert04a961020b9cb657 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: t2 = true
public theorem cert51374a2affc2b6c4 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: weight-at-most-c = true
public theorem cert5dbfe2d1e5f55751 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-prod-seq: zero-dimensional = true
public theorem cert87d0a2a3ab2c71c4 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.zeroDimensionalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of todorcevic-strong-s-prod-seq
public theorem cert8e7f7e25626c4405 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.nonempty
-- Condition nontrivial of todorcevic-strong-s-prod-seq
public theorem certecb338056e85269e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSProdSeq.Space :=
    TopologyByExample.TodorcevicStrongSProdSeq.nontrivial
-- topologists-sine-curve-chain
noncomputable example : TopologicalSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space := inferInstance
-- topologists-sine-curve-chain: compact = false
public theorem cert500d91ae372d8912 : ¬(CompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact
-- topologists-sine-curve-chain: completely-metrizable = true
public theorem cert5fe3804c96054ffd : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    inferInstance
-- topologists-sine-curve-chain: fixed-point-property = true
public theorem cert0193ae4838a404b4 : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.fixedPoint
-- topologists-sine-curve-chain: has-countable-dispersion-set = true
public theorem cert616480f6f8ecaa0f : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.hasCountableDispersionSet
-- topologists-sine-curve-chain: locally-compact = true
public theorem certd3c099b9ed84c11d : LocallyCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    inferInstance
-- topologists-sine-curve-chain: path-connected = false
public theorem certf138027457319dd7 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
-- topologists-sine-curve-chain: separable = true
public theorem cert160778bd59113e9e : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    TopologyByExample.Spaces.TopologistsSineCurveChain.separableSpace
-- Condition nonempty of topologists-sine-curve-chain
public theorem cert09c026f41c1b65e5 : Nonempty TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact)
-- ultrafilter-attachment-punctured-fan-naturals-power
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCap.fanPower := inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: biconnected = true
public theorem certc707dbe1dc3b5c93 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: cardinality-at-most-2-to-c = true
public theorem cert55d7b78c188d1f2f : Cardinal.mk TopologyByExample.UltrafilterCap.fanPower ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.cardinality_le_two_pow_c
-- ultrafilter-attachment-punctured-fan-naturals-power: cardinality-c = false
public theorem cert8221b4e33ad49998 : ¬(Cardinal.mk TopologyByExample.UltrafilterCap.fanPower = Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_cardinality_c
-- ultrafilter-attachment-punctured-fan-naturals-power: countable-tightness = false
public theorem cert91a102a4e6be3f64 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_countablyTightSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: countably-metacompact = false
public theorem cert8016ad817c1e63b1 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_countablyMetacompact_power_summand
-- ultrafilter-attachment-punctured-fan-naturals-power: has-countable-dispersion-set = true
public theorem cert82f94117f960ab44 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.hasCountableDispersionSet
-- ultrafilter-attachment-punctured-fan-naturals-power: has-dispersion-point = false
public theorem certb5fb20cc8fe456c7 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_hasDispersionPoint
-- ultrafilter-attachment-punctured-fan-naturals-power: kc-square = true
public theorem certb402b7e2e0706b02 : TopologyByExample.KCSquare TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.KCSquareAttachments.fan_power
-- ultrafilter-attachment-punctured-fan-naturals-power: lindelof = false
public theorem certae98f063543c5acc : ¬(LindelofSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_lindelofSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: pseudocompact = false
public theorem certda495479a4eee7b6 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_pseudocompactSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: second-category = true
public theorem cert18bb6080772c72fa : ¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.secondCategory
-- ultrafilter-attachment-punctured-fan-naturals-power: semiregular = false
public theorem certa3308e774ede2e30 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_semiregularSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: separable = true
public theorem certb594b28b26d24428 : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCap.fanPower :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.separableSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: sequentially-discrete = false
public theorem certe2545d4750edc25c : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_sequentiallyDiscreteSpace
-- ultrafilter-attachment-punctured-fan-naturals-power: strongly-connected = false
public theorem cert65daadf131715ace : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_stronglyConnected_fan
-- ultrafilter-attachment-punctured-fan-naturals-power: t1 = true
public theorem cert63e53cd0da7df787 : T1Space TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-attachment-punctured-fan-naturals-power: t2 = false
public theorem cert60154235618582ed : ¬(T2Space TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.UltrafilterCap.not_t2
-- ultrafilter-attachment-punctured-fan-naturals-power: weakly-locally-compact = false
public theorem cert16ecc7eaaff1a2d4 : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCap.fanPower) :=
    TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPowerClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of ultrafilter-attachment-punctured-fan-naturals-power
public theorem cert7cc91c8c6a3e6e89 : Nonempty TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- Condition nontrivial of ultrafilter-attachment-punctured-fan-naturals-power
public theorem cert9a9bb8f448a4e2fd : Nontrivial TopologyByExample.UltrafilterCap.fanPower :=
    inferInstance
-- ultrafilter-doubled-rudin-rationals
noncomputable example : TopologicalSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals := inferInstance
-- ultrafilter-doubled-rudin-rationals: baire = false
public theorem certc25fbe9acc0c88be : ¬(BaireSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_baireSpace
-- ultrafilter-doubled-rudin-rationals: biconnected = true
public theorem certb9c915e3e6e8e888 : TopologyByExample.BiconnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.biconnectedSpace
-- ultrafilter-doubled-rudin-rationals: cardinality-less-than-c = false
public theorem cert8a977ba53ed8ebe1 : ¬(Cardinal.mk TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals < Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_cardinality_less
-- ultrafilter-doubled-rudin-rationals: coherent = false
public theorem certe176c43240e88996 : ¬(TopologyByExample.CoherentSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_coherentSpace
-- ultrafilter-doubled-rudin-rationals: countable-chain-condition = false
public theorem cert2053e5e61aa397eb : ¬(∀ S : Set (Set TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countableChainCondition
-- ultrafilter-doubled-rudin-rationals: countable-tightness = false
public theorem cert8cee6780a986a031 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countablyTightSpace
-- ultrafilter-doubled-rudin-rationals: countably-metacompact = false
public theorem certa9f05980d3614fc8 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_countablyMetacompactSpace
-- ultrafilter-doubled-rudin-rationals: first-countable = false
public theorem cert1bf7518d6cfe291d : ¬(FirstCountableTopology TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_firstCountableTopology
-- ultrafilter-doubled-rudin-rationals: has-countable-dispersion-set = true
public theorem certd27a829ec8cfe62c : TopologyByExample.HasCountableDispersionSet TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.hasCountableDispersionSet
-- ultrafilter-doubled-rudin-rationals: has-dispersion-point = false
public theorem certdd4bee535d671289 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_hasDispersionPoint
-- ultrafilter-doubled-rudin-rationals: homogeneous = false
public theorem cert7d4838cd6667c80a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_homogeneousSpace
-- ultrafilter-doubled-rudin-rationals: lindelof = false
public theorem cert36c65fc63dd79418 : ¬(LindelofSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_lindelofSpace
-- ultrafilter-doubled-rudin-rationals: locally-connected = false
public theorem cert6426e86a88c4f0d6 : ¬(LocallyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_locallyConnectedSpace
-- ultrafilter-doubled-rudin-rationals: second-category = false
public theorem certbef2cc2611bd0a0e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_secondCategory
-- ultrafilter-doubled-rudin-rationals: semiregular = false
public theorem cert878799764afcdaea : ¬(TopologyByExample.SemiregularSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_semiregularSpace
-- ultrafilter-doubled-rudin-rationals: separable = false
public theorem cert5c6eaa23a75b445f : ¬(TopologicalSpace.SeparableSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_separableSpace
-- ultrafilter-doubled-rudin-rationals: strongly-connected = true
public theorem cert9e39fc0a76b23748 : TopologyByExample.StronglyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.stronglyConnectedSpace
-- ultrafilter-doubled-rudin-rationals: t1 = true
public theorem cert72a8eec80d01a540 : T1Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.t1Space
-- ultrafilter-doubled-rudin-rationals: t2 = false
public theorem cert43c666262fdb8aec : ¬(T2Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_t2Space
-- ultrafilter-doubled-rudin-rationals: unique-sequential-limits = false
public theorem certcf279c238aa699c1 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.MultipleLimits.rudin
-- ultrafilter-doubled-rudin-rationals: weakly-locally-compact = false
public theorem cert7bb04c79cd9395fb : ¬(WeaklyLocallyCompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_weaklyLocallyCompactSpace
-- Condition nonempty of ultrafilter-doubled-rudin-rationals
public theorem cert9b715f79f529c7d7 : Nonempty TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    inferInstance
-- Condition nontrivial of ultrafilter-doubled-rudin-rationals
public theorem cert414bb5e2d6115845 : Nontrivial TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals :=
    inferInstance
-- uncountable-star
noncomputable example : TopologicalSpace TopologyByExample.UncountableStar := inferInstance
-- uncountable-star: cardinality-c = true
public theorem cert7ada54965f4a6f93 : Cardinal.mk TopologyByExample.UncountableStar = Cardinal.continuum :=
    TopologyByExample.TailCleanup2MainClosures.uncountableStar_cardinalityContinuum
-- uncountable-star: compact-open-homeo-group = true
public theorem certeadb27c608d29a2d : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.compactOpenHomeoGroup
-- uncountable-star: contractible = true
public theorem certd0083980e71f2602 : ContractibleSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.contractibleSpace
-- uncountable-star: countable-chain-condition = false
public theorem cert5e6119be6063485a : ¬(∀ S : Set (Set TopologyByExample.UncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CWComplexes.uncountableStar_not_ccc
-- uncountable-star: cw-complex = true
public theorem certe84db107667f0857 : TopologyByExample.CWComplexSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.cwComplexSpace
-- uncountable-star: dim-at-most-one = true
public theorem cert44a409bd1db2af3f : TopologyByExample.DimAtMostOneSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.dimAtMostOneSpace
-- uncountable-star: finitely-many-orbits = true
public theorem certd2e36a345cf4a41d : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.finitelyManyOrbitsSpace
-- uncountable-star: fixed-point-property = true
public theorem certd2fd9b5186023c20 : TopologyByExample.FixedPointProperty TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.fixedPointProperty
-- uncountable-star: frechet-urysohn = true
public theorem certceb687034eacc111 : FrechetUrysohnSpace TopologyByExample.UncountableStar :=
    TopologyByExample.CWComplexes.star_frechet
-- uncountable-star: h-space = true
public theorem cert575b44b4d1f30033 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.admitsHSpaceStructure
-- uncountable-star: has-countable-dispersion-set = false
public theorem certde66eb457476a154 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountableStar) :=
    TopologyByExample.TailCleanupMainClosures.uncountableStar_not_hasCountableDispersionSet
-- uncountable-star: locally-compact = false
public theorem cert46851266c4d64195 : ¬(LocallyCompactSpace TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_locallyCompactSpace
-- uncountable-star: separable = false
public theorem cert80a0c2249c1542f4 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_separableSpace_uncountableStar
-- uncountable-star: subsingleton = false
public theorem certe5e0a4e86ae70830 : ¬(Subsingleton TopologyByExample.UncountableStar) :=
    TopologyByExample.CWStar.not_subsingleton
-- Condition nonempty of uncountable-star
public theorem cert9a4b6a0557b83f68 : Nonempty TopologyByExample.UncountableStar :=
    TopologyByExample.CWStar.nonempty

end TopologyByExample.Generated.ContentCheck.Spaces15
