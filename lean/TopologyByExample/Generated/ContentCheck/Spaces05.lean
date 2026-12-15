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
public import TopologyByExample.Cardinals.Density
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardCountSparse
public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardNetwork
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreExtensionTransfers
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
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedSpine
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompactBooleanHomeoSpace
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DenseTree
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.ForkTips
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GenericLuzinSpace
public import TopologyByExample.Spaces.HartModifiedCocountable
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.HartModifiedSubspaces
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NestedIntervalContinuum
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaTimesOmegaOneInfinityPoint
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.ScottPowerSetOmegaOne
public import TopologyByExample.Spaces.SorgenfreyHomogeneous
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.SpecialLuzinMenger
public import TopologyByExample.Spaces.SpecialLuzinSpace
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
public import TopologyByExample.Theorems.DeletedTychonoffMetacompact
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
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FixedPointProperty
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareAttachments
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMorePlanks
public import TopologyByExample.Theorems.LocalMoreRays
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerIntervals
public import TopologyByExample.Theorems.MengerSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMoreEmbedding
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PengOffsets
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PositiveExtentExamples
public import TopologyByExample.Theorems.PowerGroups
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SorgenfreyNonOrderable
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TangentDiscArcs
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TriageBatch7Theorems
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
# Machine check of canonical spaces, families, and values (shard 05)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces05

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- cocountable-topology: Cocountable topologies
noncomputable example (X : Type u) : TopologicalSpace (TopologyByExample.CocountableTopology X) := inferInstance
-- Family value cocountable-topology/anticompact: anticompact = true
example (X : Type u) :
    TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.anticompactSpace
-- Family value cocountable-topology/countable-sets-closed: countable-sets-closed = true
example (X : Type u) :
    TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.countableSetsClosed
-- Family value cocountable-topology/hereditarily-lindelof: hereditarily-lindelof = true
example (X : Type u) :
    HereditarilyLindelofSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CoverMore.cocountable X
-- Family value cocountable-topology/hyperconnected: hyperconnected = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    PreirreducibleSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.preirreducibleSpace
-- Family value cocountable-topology/lindelof: lindelof = true
example (X : Type u) :
    LindelofSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.lindelofSpace
-- Family value cocountable-topology/nonempty: nonempty = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.nonempty
-- Family value cocountable-topology/not-biconnected: biconnected = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_biconnected
-- Family value cocountable-topology/not-closed-retracts: closed-retracts = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_closedRetracts
-- Family value cocountable-topology/not-countable-dimensional: countable-dimensional = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_countableDimensional
-- Family value cocountable-topology/not-countable-tightness: countable-tightness = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.FamilyMainClosures.cocountable_not_countablyTightSpace
-- Family value cocountable-topology/not-door: door = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.DoorSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_door
-- Family value cocountable-topology/not-has-countable-dispersion-set: has-countable-dispersion-set = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.FamilyMainClosures.cocountable_not_hasCountableDispersionSet
-- Family value cocountable-topology/not-separable: separable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_separableSpace
-- Family value cocountable-topology/p-space: p-space = true
example (X : Type u) :
    TopologyByExample.PSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.SampleTrivialResolutions.cocountableTopology_pSpace
-- Family value cocountable-topology/radial: radial = true
example (X : Type u) :
    TopologyByExample.RadialSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.radial
-- Family value cocountable-topology/second-category: second-category = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_isMeagre_univ
-- Family value cocountable-topology/sigma-connected: sigma-connected = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialMore.SigmaConnected (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.RadialMore.cocountable
-- Family value cocountable-topology/sigma-relatively-compact: sigma-relatively-compact = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CoverGames.not_sigma_cocountable
-- Family value cocountable-topology/strategically-rothberger: strategically-rothberger = true
example (X : Type u) :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CoverGames.cocountable
-- Family value cocountable-topology/strongly-choquet: strongly-choquet = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.StronglyChoquetSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.StronglyChoquetSpace.cocountable
-- Family value cocountable-topology/t1: t1 = true
example (X : Type u) :
    T1Space (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.t1Space
-- Family value cocountable-topology/toronto: toronto = true
example (X : Type u) :
    TopologyByExample.TorontoSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.toronto
-- Result cocountable-topology/countable-discrete: Countable sets give the discrete topology
noncomputable example := @TopologyByExample.CocountableTopology.discreteTopology
assert_standard_axioms TopologyByExample.CocountableTopology.discreteTopology
-- Result cocountable-topology/compact-iff-finite: The compact sets are the finite sets
noncomputable example := @TopologyByExample.CocountableTopology.isCompact_iff_finite
assert_standard_axioms TopologyByExample.CocountableTopology.isCompact_iff_finite
-- Result cocountable-topology/convergent-sequences: Convergent sequences are eventually constant
noncomputable example := @TopologyByExample.CocountableTopology.tendsto_nhds_iff
assert_standard_axioms TopologyByExample.CocountableTopology.tendsto_nhds_iff
-- excluded-point-topologies: Excluded point topologies
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (TopologyByExample.OpenExtension X) := inferInstance
-- Implication in excluded-point-topologies: nontrivial implies nonempty
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] : Nonempty X :=
    inferInstance
-- Implication in excluded-point-topologies: uncountable implies nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Nontrivial X :=
    TopologyByExample.nontrivial_of_uncountable X
-- Family value excluded-point-topologies/alexandrov: alexandrov = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    AlexandrovDiscrete (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/almost-discrete: almost-discrete = true when nonempty
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nonempty : Nonempty X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/at-least-three-points: at-least-three-points = true when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X) :=
    TopologyByExample.SmallCardinalities.three_option (X := X)
-- Family value excluded-point-topologies/at-least-two-points: subsingleton = false when nonempty
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nonempty : Nonempty X] :
    ¬(Subsingleton (TopologyByExample.OpenExtension X)) :=
    not_subsingleton _
-- Family value excluded-point-topologies/compact: compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    CompactSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/fixed-point-property: fixed-point-property = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.fixedPointProperty
-- Family value excluded-point-topologies/has-dispersion-point: has-dispersion-point = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance
-- Family value excluded-point-topologies/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.OpenExtension X)) :=
    TopologyByExample.openExtension_not_finite
-- Family value excluded-point-topologies/nonempty: nonempty = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    Nonempty (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/semiregular: semiregular = true when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/ultraconnected: ultraconnected = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- Family value excluded-point-topologies/uncountable: countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.OpenExtension X)) :=
    not_countable
-- Result excluded-point-topologies/closed-sets: The closed sets are the empty set and the sets containing the excluded point
noncomputable example := @TopologyByExample.OpenExtension.isClosed_iff_of_discrete
assert_standard_axioms TopologyByExample.OpenExtension.isClosed_iff_of_discrete
-- Result excluded-point-topologies/closure: The closure of a nonempty set is the set with the excluded point added
noncomputable example := @TopologyByExample.OpenExtension.closure_eq_insert_point
assert_standard_axioms TopologyByExample.OpenExtension.closure_eq_insert_point
-- Result excluded-point-topologies/sequences: Every sequence converges to the excluded point
noncomputable example := @TopologyByExample.OpenExtension.tendsto_atTop_nhds_iff
assert_standard_axioms TopologyByExample.OpenExtension.tendsto_atTop_nhds_iff
-- beta-half-line-high-weight-remainder
noncomputable example : TopologicalSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space := inferInstance
-- beta-half-line-high-weight-remainder: cardinality-at-most-2-to-c = false
public theorem cert6cb27d2e776536a2 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_mk_le_two_pow_continuum
-- beta-half-line-high-weight-remainder: compact = true
public theorem cert72e4062576d7af65 : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
-- beta-half-line-high-weight-remainder: connected = true
public theorem cert427fbc1c225e7082 : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
-- beta-half-line-high-weight-remainder: countable-chain-condition = false
public theorem cert6c19b95d49808f71 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
-- beta-half-line-high-weight-remainder: f-space = true
public theorem cert71579c54a3a987b4 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
-- beta-half-line-high-weight-remainder: has-countable-dispersion-set = false
public theorem cert5849d31ea7b60705 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_hasCountableDispersionSet
-- beta-half-line-high-weight-remainder: locally-connected = false
public theorem certcfa6cb0e004eb6e4 : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_locallyConnectedSpace
-- beta-half-line-high-weight-remainder: t2 = true
public theorem cert76c24760c6366d61 : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
-- beta-half-line-high-weight-remainder: weight-at-most-c = false
public theorem cert4a0c91e26fae1f08 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
-- Condition nonempty of beta-half-line-high-weight-remainder
public theorem certe4b957e68545ed8d : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
-- Condition nontrivial of beta-half-line-high-weight-remainder
public theorem certa11071af7f6e88b6 : Nontrivial TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.nontrivial
-- carvalho-rodrigues-dowker-p-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace := inferInstance
-- carvalho-rodrigues-dowker-p-space: cardinality-at-most-2-to-c = true
public theorem certdc2362ce1e0afee3 : Cardinal.mk TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_le_two_pow_continuum
-- carvalho-rodrigues-dowker-p-space: countably-metacompact = false
public theorem cert224a7891b1383f1b : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace) :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.not_countablyMetacompactSpace
-- carvalho-rodrigues-dowker-p-space: normal = true
public theorem cert3620bfab8e2a7bdc : NormalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.normalSpace
-- carvalho-rodrigues-dowker-p-space: p-space = true
public theorem cert0bfd791c5889c168 : TopologyByExample.PSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.pSpace
-- carvalho-rodrigues-dowker-p-space: t1 = true
public theorem cert486234c0ce8ac4d6 : T1Space TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- carvalho-rodrigues-dowker-p-space: zero-dimensional = true
public theorem certaaa71743b7275077 : ZeroDimensionalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.zeroDimensionalSpace
-- Result carvalho-rodrigues-dowker-p-space/cardinality: Cardinality $\aleph_2$
noncomputable example := @TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_eq_aleph_two
assert_standard_axioms TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_eq_aleph_two
-- Condition nonempty of carvalho-rodrigues-dowker-p-space
public theorem certffaf8b3e59f09321 : Nonempty TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- Condition nontrivial of carvalho-rodrigues-dowker-p-space
public theorem cert457b6dc2b0602eaa : Nontrivial TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- circle-cross-tailed-figure-eight-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphStick.Loops := inferInstance
-- circle-cross-tailed-figure-eight-stick: abelian-fundamental-group = false
public theorem cert67343337461d8c37 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.nonabelian
-- circle-cross-tailed-figure-eight-stick: aspherical = true
public theorem certb0385ee2e404d839 : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.aspherical
-- circle-cross-tailed-figure-eight-stick: compact = true
public theorem cert12c791146bf8c764 : CompactSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.compact
-- circle-cross-tailed-figure-eight-stick: connected = true
public theorem cert6cd284f19e9367ec : PreconnectedSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.connected
-- circle-cross-tailed-figure-eight-stick: cw-complex = true
public theorem certa9c249d6cca01c94 : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.cw
-- circle-cross-tailed-figure-eight-stick: dim-at-most-one = false
public theorem certa9312ce60fa91275 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.dimension
-- circle-cross-tailed-figure-eight-stick: euler-characteristic-zero = true
public theorem cert5d94a6bbad02c7c8 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.euler
-- circle-cross-tailed-figure-eight-stick: finitely-many-orbits = true
public theorem cert5fe502d8c633a9ac : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.finitelyManyOrbits
-- circle-cross-tailed-figure-eight-stick: fixed-point-property = false
public theorem certedf099bdc39ebf23 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.noFpp
-- circle-cross-tailed-figure-eight-stick: homeomorphism-fixed-point-property = true
public theorem cert39bf3da329ebcf5f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.hfpp
-- circle-cross-tailed-figure-eight-stick: homogeneous = false
public theorem cert12e127489beaff2a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.nonhomogeneous
-- circle-cross-tailed-figure-eight-stick: torsion-free-fundamental-group = true
public theorem certea59d86a14dcd889 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.torsionFree
-- circle-cross-tailed-figure-eight-stick: torsion-free-homology = true
public theorem cert1f7b53445556353e : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.homology
-- circle-cross-tailed-figure-eight-stick: trivial-first-homology = false
public theorem certc2a1b93e3de28aa7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-stick
public theorem cert3bad22fdb7cb411b : Nonempty TopologyByExample.GraphStick.Loops :=
    inferInstance
-- circle-cross-three-sphere
noncomputable example : TopologicalSpace (Circle × TopologyByExample.ThreeSphere) := inferInstance
-- circle-cross-three-sphere: euler-characteristic-zero = true
public theorem cert7f6869cd7042cbe2 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere) :=
    TopologyByExample.circleCrossThreeSphere_eulerCharacteristicZero
-- circle-cross-three-sphere: rationally-acyclic = false
public theorem cert9bd8cf30e0f0f2d6 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.circleCrossThreeSphere_not_rationallyAcyclic
-- circle-cross-three-sphere: torsion-free-homology = true
public theorem cert4cd50487a2587db3 : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere) :=
    TopologyByExample.circleCrossThreeSphere_torsionFreeHomology
-- circle-three-sphere-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval) := inferInstance
-- circle-three-sphere-cylinder: homogeneous = false
public theorem certee902cbe46dfa8d9 : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) :=
    TopologyByExample.Cylinders.threeSphereCircle
-- cocountable-reals
noncomputable example : TopologicalSpace (TopologyByExample.CocountableTopology ℝ) := inferInstance
-- member cocountable-reals of cocountable-topology: hypothesis uncountable; witness X := ℝ
example : Uncountable ℝ :=
    TopologyByExample.CocountableReal.uncountable
-- cocountable-reals: anticompact = true, from cocountable-topology/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.anticompactSpace
-- cocountable-reals: countable-sets-closed = true, from cocountable-topology/countable-sets-closed, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CountableSetsClosed (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.countableSetsClosed
-- cocountable-reals: hereditarily-lindelof = true, from cocountable-topology/hereditarily-lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    HereditarilyLindelofSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CoverMore.cocountable X
-- cocountable-reals: hyperconnected = true, from cocountable-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    PreirreducibleSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.preirreducibleSpace
-- cocountable-reals: lindelof = true, from cocountable-topology/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.lindelofSpace
-- cocountable-reals: nonempty = true, from cocountable-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.nonempty
-- cocountable-reals: biconnected = false, from cocountable-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_biconnected
-- cocountable-reals: closed-retracts = false, from cocountable-topology/not-closed-retracts, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_closedRetracts
-- cocountable-reals: countable-dimensional = false, from cocountable-topology/not-countable-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_countableDimensional
-- cocountable-reals: countable-tightness = false, from cocountable-topology/not-countable-tightness, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.FamilyMainClosures.cocountable_not_countablyTightSpace
-- cocountable-reals: door = false, from cocountable-topology/not-door, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.DoorSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_door
-- cocountable-reals: has-countable-dispersion-set = false, from cocountable-topology/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.FamilyMainClosures.cocountable_not_hasCountableDispersionSet
-- cocountable-reals: separable = false, from cocountable-topology/not-separable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_separableSpace
-- cocountable-reals: p-space = true, from cocountable-topology/p-space, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.PSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.SampleTrivialResolutions.cocountableTopology_pSpace
-- cocountable-reals: radial = true, from cocountable-topology/radial, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.radial
-- cocountable-reals: second-category = true, from cocountable-topology/second-category, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_isMeagre_univ
-- cocountable-reals: sigma-connected = true, from cocountable-topology/sigma-connected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialMore.SigmaConnected (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.RadialMore.cocountable
-- cocountable-reals: sigma-relatively-compact = false, from cocountable-topology/sigma-relatively-compact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CoverGames.not_sigma_cocountable
-- cocountable-reals: strategically-rothberger = true, from cocountable-topology/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CoverGames.cocountable
-- cocountable-reals: strongly-choquet = true, from cocountable-topology/strongly-choquet, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.StronglyChoquetSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.StronglyChoquetSpace.cocountable
-- cocountable-reals: t1 = true, from cocountable-topology/t1, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    T1Space (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.t1Space
-- cocountable-reals: toronto = true, from cocountable-topology/toronto, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.TorontoSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.toronto
-- cocountable-reals: baire = true
public theorem cert40388eb4f57415ea : BaireSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
-- cocountable-reals: cardinality-c = true
public theorem certaaf154ccb010ff64 : Cardinal.mk (TopologyByExample.CocountableTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- cocountable-reals: compact-open-homeo-group = false
public theorem cert1c0ff642b4b32e91 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
-- cocountable-reals: countable-dense-homogeneous = true
public theorem cert8a5934feb6cd04a7 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_cdh
-- cocountable-reals: homeomorphism-fixed-point-property = false
public theorem certf1694367fc1c946f : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
-- cocountable-reals: sober = false
public theorem certc53586054b2a542f : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
-- cocountable-reals: strongly-2-homogeneous = true
public theorem certac4151a6fa267461 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
-- cocountable-reals: strongly-locally-homogeneous = true
public theorem cert2e5e579e4f241632 : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_slh
-- cocountable-reals: torsion-homeomorphism-group = false
public theorem certa36f4414e1b2ea94 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_torsion
-- cocountable-reals: weight-at-most-c = true
public theorem cert4ceb6f6f33eaa833 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.cocountableReal_weightAtMostContinuum
-- cocountable-reals: countable-network = false
public theorem cert20eb94167e7ba771 : ¬(TopologyByExample.CountableNetwork (TopologyByExample.CocountableTopology ℝ)) :=
    mt TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_sepCountable) TopologyByExample.Cardinals.Standard.cocountable_networkWeight.ge))
-- cocountable-reals: countable-pi-character = false
public theorem cert278c1936b83dd4bf : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.CocountableTopology ℝ)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cocountable_piCharacter))
-- collapsed-spine
noncomputable example : TopologicalSpace TopologyByExample.CollapsedSpine.Compactification := inferInstance
-- collapsed-spine: cardinality-at-most-2-to-c = true
public theorem cert0ec29c8a769265f6 : Cardinal.mk TopologyByExample.CollapsedSpine.Compactification ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.cardinality_at_most_2_to_c
-- collapsed-spine: cardinality-c = false
public theorem cert897be673ee552cdf : ¬(Cardinal.mk TopologyByExample.CollapsedSpine.Compactification = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_cardinality_c
-- collapsed-spine: cardinality-less-than-c = false
public theorem cert3827aeb02a2b701f : ¬(Cardinal.mk TopologyByExample.CollapsedSpine.Compactification < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_cardinality_less_than_continuum
-- collapsed-spine: compact = true
public theorem cert29404e92f9b4370c : CompactSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.compactSpace
-- collapsed-spine: countable-chain-condition = false
public theorem cert5ec6e7eb095f0bc6 : ¬(∀ S : Set (Set TopologyByExample.CollapsedSpine.Compactification), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_ccc
-- collapsed-spine: countable-tightness = false
public theorem cert2ae93559e476d644 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.CollapsedSpine.not_countablyTightSpace
-- collapsed-spine: extremally-disconnected = false
public theorem cert499ef990962786a3 : ¬(ExtremallyDisconnected TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_extremallyDisconnected
-- collapsed-spine: kc-space = true
public theorem certbfcf383724bacbe6 : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.kcSpace
-- collapsed-spine: second-category = true
public theorem certd0a58d7311b0e21c : ¬ IsMeagre (Set.univ : Set TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.secondCategory
-- collapsed-spine: sequentially-discrete = true
public theorem certddb74c920ad2049c : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
-- collapsed-spine: t2 = false
public theorem cert1caa9a7c68e04b1f : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.CollapsedSpine.not_t2Space
-- collapsed-spine: totally-disconnected = true
public theorem cert5872b03185172ebb : TotallyDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.totallyDisconnectedSpace
-- comb-space
noncomputable example : TopologicalSpace TopologyByExample.CombSpace := inferInstance
-- comb-space: arc-connected = true
public theorem certae1a28bffa2a6f4f : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.arcConnectedSpace
-- comb-space: compact = true
public theorem cert92cd86f66d192a54 : CompactSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.instCompactSpace
-- comb-space: contractible = true
public theorem cert2f4890750042e848 : ContractibleSpace TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_contractible
-- comb-space: embeddable-in-real-line = false
public theorem cert0556a1dc44dd7543 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) :=
    TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
-- comb-space: fixed-point-property = true
public theorem certb589fa161cf27c94 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
-- comb-space: has-countable-dispersion-set = true
public theorem certa6ea4b2551e1576a : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
-- comb-space: homogeneous = false
public theorem certe6209c33737417f1 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) :=
    TopologyByExample.PolishSpaces.combSpace_not_homogeneous
-- comb-space: locally-connected = false
public theorem certcbc308757a06ec16 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) :=
    TopologyByExample.CombSpace.not_locallyConnectedSpace
-- comb-space: metrizable = true
public theorem cert04c0d3ed32575801 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.metrizableSpace
-- comb-space: rigid = false
public theorem certddc4b8fcc73fc259 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) :=
    TopologyByExample.PolishSpaces.combSpace_not_rigid
-- Result comb-space/connected-sets-in-one-tooth: A connected set above the base lies in a single tooth
noncomputable example := @TopologyByExample.CombSpace.fst_eq_of_isPreconnected
assert_standard_axioms TopologyByExample.CombSpace.fst_eq_of_isPreconnected
-- Result comb-space/contractible: The comb is contractible
noncomputable example := @TopologyByExample.CombSpace.instContractibleSpace
assert_standard_axioms TopologyByExample.CombSpace.instContractibleSpace
-- Result comb-space/deleted-comb-connected: The deleted comb is connected
noncomputable example := @TopologyByExample.CombSpace.isConnected_deletedComb
assert_standard_axioms TopologyByExample.CombSpace.isConnected_deletedComb
-- Result comb-space/deleted-comb-not-path-connected: The deleted comb is not path connected
noncomputable example := @TopologyByExample.DeletedCombSpace.not_joined_top_origin
assert_standard_axioms TopologyByExample.DeletedCombSpace.not_joined_top_origin
-- Condition nonempty of comb-space
public theorem certfe12254eae1ebf10 : Nonempty TopologyByExample.CombSpace :=
    inferInstance
-- compact-boolean-homeo-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point := inferInstance
-- compact-boolean-homeo-space: abelian-homeomorphism-group = true
public theorem cert9426cbf4c9a8c241 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.abelianHomeomorphismGroup
-- compact-boolean-homeo-space: compact = true
public theorem cert280a966807202594 : CompactSpace TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.compactSpace
-- compact-boolean-homeo-space: countable-homeomorphism-group = false
public theorem cert8cfec3364798289d : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point) :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.not_countableHomeomorphismGroup
-- compact-boolean-homeo-space: t2 = true
public theorem certd248ed1a17794bc2 : T2Space TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.t2Space
-- compact-boolean-homeo-space: torsion-homeomorphism-group = true
public theorem certd179cd68ec4954a2 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.torsionHomeomorphismGroup
-- Condition nonempty of compact-boolean-homeo-space
public theorem certe1abca55e83d35f3 : Nonempty TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    inferInstance
-- Condition nontrivial of compact-boolean-homeo-space
public theorem cert1e832e68e52afa3c : Nontrivial TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    inferInstance
-- cross-fan
noncomputable example : TopologicalSpace TopologyByExample.CrossFan := inferInstance
-- cross-fan: cardinality-c = true
public theorem cert01691d11a0ce9640 : Cardinal.mk TopologyByExample.CrossFan = Cardinal.continuum :=
    TopologyByExample.CrossFan.cardinality
-- cross-fan: countable-chain-condition = false
public theorem cert5ca70af5f73715e4 : ¬(∀ S : Set (Set TopologyByExample.CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CrossFan.not_ccc
-- cross-fan: countably-compact = false
public theorem certd57344fa2ef8a19a : ¬(CountablyCompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.CrossFan.not_countablyCompactSpace
-- cross-fan: finite-cantor-bendixson-rank = true
public theorem certeb0c016a79fc9f30 : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.finiteRank
-- cross-fan: frechet-urysohn = true
public theorem cert7352502a80f3d2cc : FrechetUrysohnSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.instFrechetUrysohnSpace
-- cross-fan: kc-square = true
public theorem certdeeaac16d0fc9e06 : TopologyByExample.KCSquare TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.instKCSquare
-- cross-fan: paracompact = true
public theorem cert23690edee790d0c5 : ParacompactSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.paracompactSpace
-- cross-fan: pseudocompact = false
public theorem certc6ba698db8a91294 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.not_pseudocompactSpace
-- cross-fan: scattered = true
public theorem cert855708e0753bcd41 : TopologyByExample.ScatteredSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.scatteredSpace
-- cross-fan: semiregular = true
public theorem cert1459a6c08509b28d : TopologyByExample.SemiregularSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.semiregularSpace
-- cross-fan: sigma-compact = true
public theorem certb9c6add9e7957d8d : SigmaCompactSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.sigmaCompactSpace
-- cross-fan: t2 = false
public theorem cert4ba7f6d4f5b13c8d : ¬(T2Space TopologyByExample.CrossFan) :=
    TopologyByExample.CrossFan.not_t2Space
-- cross-fan: weakly-locally-compact = false
public theorem cert7edf7df3280a4461 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.not_weaklyLocallyCompactSpace
-- deleted-sequence-of-intervals
noncomputable example : TopologicalSpace TopologyByExample.DeletedSequenceOfIntervals := inferInstance
-- deleted-sequence-of-intervals: baire = true
public theorem certad32bba4677e859b : BaireSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.baireSpace
-- deleted-sequence-of-intervals: connected = true
public theorem certf52aa156e2880879 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
-- deleted-sequence-of-intervals: countably-paracompact = false
public theorem cert5b1a8eb364034675 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
-- deleted-sequence-of-intervals: cut-point-space = true
public theorem cert9a5b6ca9dedc0568 : TopologyByExample.CutPointSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.CutMore.deletedIntervals
-- deleted-sequence-of-intervals: fixed-point-property = false
public theorem cert5a4fccd14d67dd3e : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_fixedPointProperty
-- deleted-sequence-of-intervals: has-countable-dispersion-set = true
public theorem certa5ed73fb8338758a : TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.deletedSequenceOfIntervals_hasCountableDispersionSet
-- deleted-sequence-of-intervals: locally-connected = false
public theorem certcd84f61cf12267b4 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
-- deleted-sequence-of-intervals: locally-orderable = true
public theorem certff1a74da258ee139 : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.LocalMore.intervals
-- deleted-sequence-of-intervals: path-connected = false
public theorem certb57d0d940fea1540 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
-- deleted-sequence-of-intervals: pseudocompact = false
public theorem certd03df3727d06bed9 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_pseudocompactSpace
-- deleted-sequence-of-intervals: second-countable = true
public theorem certba8f86fe846f7344 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
-- deleted-sequence-of-intervals: semiregular = true
public theorem cert159a6cd4d686a7f0 : TopologyByExample.SemiregularSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.semiregularSpace
-- deleted-sequence-of-intervals: sigma-compact = true
public theorem cert5a405318877e76ac : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
-- deleted-sequence-of-intervals: sigma-connected = true
public theorem cert4f8ac32983ea74db : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.RadialMore.deletedIntervals
-- deleted-sequence-of-intervals: strongly-choquet = true
public theorem cert33b9da98bcda81b4 : TopologyByExample.StronglyChoquetSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.StronglyChoquetSpace.deletedSequence
-- deleted-sequence-of-intervals: submetrizable = true
public theorem certf70c467184b69273 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
-- deleted-sequence-of-intervals: totally-path-disconnected = false
public theorem cert55ec6e7fbae23e50 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
-- Result deleted-sequence-of-intervals/euclidean-away-from-zero: Away from $0$ the topology agrees with the Euclidean topology
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
-- Result deleted-sequence-of-intervals/regular-open-neighbourhoods-of-zero: The sets $(-\delta, \delta) \setminus A$ are regular open
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
-- Condition nonempty of deleted-sequence-of-intervals
public theorem cert6f72e3b5a146654d : Nonempty TopologyByExample.DeletedSequenceOfIntervals :=
    inferInstance
-- deleted-tychonoff-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedTychonoffPlank := inferInstance
-- deleted-tychonoff-plank: cardinality-aleph-one = true
public theorem cert0902113d15d5d0f9 : Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: cardinality-at-most-2-to-c = true
public theorem cert3cbf793cd3608928 : Cardinal.mk TopologyByExample.DeletedTychonoffPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: cardinality-at-most-c = true
public theorem cert464f698496ed1786 : Cardinal.mk TopologyByExample.DeletedTychonoffPlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 1 of deleted-tychonoff-plank/cardinality-c: ch → cardinality-c = true
public theorem cert1ae888b78b5ac8f0 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 2 of deleted-tychonoff-plank/cardinality-c: ~ch → cardinality-c = false
public theorem certe0ba29bf25a54236 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 1 of deleted-tychonoff-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert5d467d8cd1188fc5 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffPlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 2 of deleted-tychonoff-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certe1ca0942b5147fef : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedTychonoffPlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: countable-chain-condition = false
public theorem certca8c81aa36bf2c9c : ¬(∀ S : Set (Set TopologyByExample.DeletedTychonoffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedTychonoffPlank.not_countableChainCondition
-- deleted-tychonoff-plank: countable-extent = true
public theorem cert9d85ef076dd1b6de : ∀ s : Set TopologyByExample.DeletedTychonoffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.DeletedTychonoffPlank.countableExtent
-- deleted-tychonoff-plank: countably-metacompact = true
public theorem certe13eabf567fef19d : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.countablyMetacompactSpace
-- deleted-tychonoff-plank: countably-paracompact = false
public theorem cert30424b3f5b6676e3 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
-- deleted-tychonoff-plank: cozero-complemented = true
public theorem cert5b8afde2b78a12f9 : TopologyByExample.CozeroComplementedSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.CozeroMore.deleted
-- deleted-tychonoff-plank: finite-cantor-bendixson-rank = false
public theorem certe9f5cec4cc40b98e : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_finiteRank
-- deleted-tychonoff-plank: locally-orderable = true
public theorem cert66a845525eb3d63c : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.LocalMore.tych
-- deleted-tychonoff-plank: meta-lindelof = false
public theorem certaa164563b1101839 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_meta
-- deleted-tychonoff-plank: metacompact = false
public theorem cert2c0c07b562d0d826 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_metacompactSpace
-- deleted-tychonoff-plank: pseudocompact = true
public theorem certd42cd5cc14f4eb13 : TopologyByExample.PseudocompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.pseudocompactSpace
-- deleted-tychonoff-plank: pseudonormal = false
public theorem certbf6c3d817dddc873 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_pseudonormal
-- deleted-tychonoff-plank: radial = true
public theorem certfe6f016696c42153 : TopologyByExample.RadialSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.OpenProblemSpaceProperties.deletedTychonoffPlank_radial
-- deleted-tychonoff-plank: scattered = true
public theorem certb888a11803b40693 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.scatteredSpace
-- deleted-tychonoff-plank: sequential = false
public theorem certb3860880b33524d0 : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
-- deleted-tychonoff-plank: sequentially-discrete = false
public theorem certdf277579e4946682 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
-- deleted-tychonoff-plank: strongly-kc = false
public theorem cert5a171b12705d4166 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_stronglyKC
-- deleted-tychonoff-plank: strongly-zero-dimensional = true
public theorem cert0286d5edae55856c : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.stronglyZeroDimensional
-- deleted-tychonoff-plank: submetacompact = false
public theorem cert5022149c092c2021 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_submeta
-- deleted-tychonoff-plank: totally-separated = true
public theorem certa94263f68e1869a9 : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
-- deleted-tychonoff-plank: weakly-lindelof = true
public theorem cert56917cc9f6cd57bb : TopologyByExample.WeaklyLindelofSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.weaklyLindelof
-- deleted-tychonoff-plank: weakly-locally-compact = true
public theorem certf1782fce47d767df : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
-- deleted-tychonoff-plank: well-based = true
public theorem cert4cd957072c0bae19 : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.RadialMore.deletedT
-- deleted-tychonoff-plank: weight-at-most-c = true
public theorem cert7ed9651c171adc05 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_deletedTychonoffPlank.trans Cardinal.aleph_one_le_continuum)
-- deleted-tychonoff-plank: countable-pi-character = false
public theorem cert7646bf19ad71fc78 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedTychonoffPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_deletedTychonoffPlank))
-- Result deleted-tychonoff-plank/not-normal: An open subspace of a compact Hausdorff space that is not normal
noncomputable example := @TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace
assert_standard_axioms TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace
-- Result deleted-tychonoff-plank/eventually-constant-rows: Continuous maps are eventually constant along the rows
noncomputable example := @TopologyByExample.DeletedTychonoffPlank.exists_forall_apply_eq
assert_standard_axioms TopologyByExample.DeletedTychonoffPlank.exists_forall_apply_eq
-- Result deleted-tychonoff-plank/extension: Continuous maps into metric spaces extend to the plank
noncomputable example := @TopologyByExample.DeletedTychonoffPlank.exists_continuous_extension
assert_standard_axioms TopologyByExample.DeletedTychonoffPlank.exists_continuous_extension
-- Result deleted-tychonoff-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.deletedTychonoff
assert_standard_axioms TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Condition nonempty of deleted-tychonoff-plank
public theorem cert59c2ca8891315977 : Nonempty TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- Condition nontrivial of deleted-tychonoff-plank
public theorem certa3cc48f72c9ac956 : Nontrivial TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- dense-open-rigid-cardinal-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.DenseTree.Y := inferInstance
-- dense-open-rigid-cardinal-tree: anticompact = true
public theorem certde8ed3c297f145b2 : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: countable-tightness = false
public theorem cert99312590e6b373b2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_countablyTightSpace
-- dense-open-rigid-cardinal-tree: has-isolated-point = false
public theorem certd7fee6913c7956bd : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_hasIsolatedPoint
-- dense-open-rigid-cardinal-tree: hyperconnected = true
public theorem cert85ee2c718a8426fc : PreirreducibleSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: lindelof = false
public theorem cert493e807c25d76adc : ¬(LindelofSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_lindelofSpace
-- dense-open-rigid-cardinal-tree: rigid = true
public theorem cert5654f79476a87ec6 : TopologyByExample.RigidSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: sequentially-discrete = true
public theorem cert44692622e597c58c : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: sober = false
public theorem certbeb5b43dc8bd0635 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_soberSpace
-- dense-open-rigid-cardinal-tree: t1 = true
public theorem certad6f9aeeccd02dbe : T1Space TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: weight-at-most-c = false
public theorem cert30a12218fec785ef : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_weightAtMostContinuum
-- discrete-reals-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := inferInstance
-- excluded-point-countable
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension Bool) := inferInstance
-- member excluded-point-countable of excluded-point-topologies: hypothesis countable, nontrivial; witness X := Bool
noncomputable example : TopologicalSpace Bool := inferInstance
noncomputable example : DiscreteTopology Bool := inferInstance
example : Countable Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- excluded-point-countable: alexandrov = true, from excluded-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    AlexandrovDiscrete (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: almost-discrete = true, from excluded-point-topologies/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- excluded-point-countable: at-least-three-points = true, from excluded-point-topologies/at-least-three-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.SmallCardinalities.three_option (X := X)
-- excluded-point-countable: subsingleton = false, from excluded-point-topologies/at-least-two-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (TopologyByExample.OpenExtension X)) := by
  have h_nonempty : Nonempty X := inferInstance
  exact not_subsingleton _
-- excluded-point-countable: compact = true, from excluded-point-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    CompactSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: countable = true, from excluded-point-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    Countable (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: fixed-point-property = true, from excluded-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.fixedPointProperty
-- excluded-point-countable: has-dispersion-point = true, from excluded-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance
-- excluded-point-countable: nonempty = true, from excluded-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    Nonempty (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: semiregular = true, from excluded-point-topologies/semiregular, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: ultraconnected = true, from excluded-point-topologies/ultraconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-countable: at-least-four-points = false
public theorem cert23af8887724af8fa : ¬(4 ≤ Cardinal.mk (TopologyByExample.OpenExtension Bool)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.option_three Cardinal.mk_bool)
-- excluded-point-countable: finite = true
public theorem cert1f338860d1c3c497 : Finite (TopologyByExample.OpenExtension Bool) :=
    TopologyByExample.BasicSeparation.excludedPoint_finite
-- excluded-point-naturals
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension ℕ) := inferInstance
-- member excluded-point-naturals of excluded-point-topologies: hypothesis countable, nontrivial, infinite; witness X := ℕ
noncomputable example : TopologicalSpace ℕ := inferInstance
noncomputable example : DiscreteTopology ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : Nontrivial ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- excluded-point-naturals: alexandrov = true, from excluded-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    AlexandrovDiscrete (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-naturals: almost-discrete = true, from excluded-point-topologies/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- excluded-point-naturals: at-least-three-points = true, from excluded-point-topologies/at-least-three-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.SmallCardinalities.three_option (X := X)
-- excluded-point-naturals: subsingleton = false, from excluded-point-topologies/at-least-two-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    ¬(Subsingleton (TopologyByExample.OpenExtension X)) := by
  have h_nonempty : Nonempty X := inferInstance
  exact not_subsingleton _
-- excluded-point-naturals: compact = true, from excluded-point-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    CompactSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-naturals: countable = true, from excluded-point-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    Countable (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-naturals: fixed-point-property = true, from excluded-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.fixedPointProperty
-- excluded-point-naturals: has-dispersion-point = true, from excluded-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance
-- excluded-point-naturals: finite = false, from excluded-point-topologies/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.OpenExtension X)) := by
  exact TopologyByExample.openExtension_not_finite
-- excluded-point-naturals: nonempty = true, from excluded-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    Nonempty (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-naturals: semiregular = true, from excluded-point-topologies/semiregular, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-naturals: ultraconnected = true, from excluded-point-topologies/ultraconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_nontrivial : Nontrivial X] [h_infinite : Infinite X] :
    TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := inferInstance
-- member excluded-point-uncountable of excluded-point-topologies: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- excluded-point-uncountable: alexandrov = true, from excluded-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    AlexandrovDiscrete (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-uncountable: almost-discrete = true, from excluded-point-topologies/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X) := by
  have h_nontrivial : Nontrivial X := TopologyByExample.nontrivial_of_uncountable X
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- excluded-point-uncountable: at-least-three-points = true, from excluded-point-topologies/at-least-three-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X) := by
  have h_nontrivial : Nontrivial X := TopologyByExample.nontrivial_of_uncountable X
  exact TopologyByExample.SmallCardinalities.three_option (X := X)
-- excluded-point-uncountable: subsingleton = false, from excluded-point-topologies/at-least-two-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Subsingleton (TopologyByExample.OpenExtension X)) := by
  have h_nontrivial : Nontrivial X := TopologyByExample.nontrivial_of_uncountable X
  have h_nonempty : Nonempty X := inferInstance
  exact not_subsingleton _
-- excluded-point-uncountable: compact = true, from excluded-point-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    CompactSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-uncountable: fixed-point-property = true, from excluded-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.fixedPointProperty
-- excluded-point-uncountable: has-dispersion-point = true, from excluded-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X) := by
  exact TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance
-- excluded-point-uncountable: nonempty = true, from excluded-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-uncountable: semiregular = true, from excluded-point-topologies/semiregular, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X) := by
  have h_nontrivial : Nontrivial X := TopologyByExample.nontrivial_of_uncountable X
  exact inferInstance
-- excluded-point-uncountable: ultraconnected = true, from excluded-point-topologies/ultraconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X) := by
  exact inferInstance
-- excluded-point-uncountable: countable = false, from excluded-point-topologies/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.OpenExtension X)) := by
  exact not_countable
-- excluded-point-uncountable: cardinality-c = true
public theorem certcdfebae257a2303b : Cardinal.mk (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- excluded-point-uncountable: coherent = true
public theorem cert8a012d5f7423977f : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_coherentSpace
-- excluded-point-uncountable: d-space = true
public theorem certbcfedb572e9c7d65 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
-- excluded-point-uncountable: noetherian = false
public theorem cert4c6899f1a6cb6097 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
-- Condition nontrivial of excluded-point-uncountable
public theorem certaee954cbbd1f299d : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    inferInstance
-- fedorchuk-cone-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-partial-duplicate: cardinality-at-most-c = false
public theorem cert823aced0284cc9e3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-cone-partial-duplicate: compact = true
public theorem certd587ca9a6685e39c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.compactSpace
-- fedorchuk-cone-partial-duplicate: completely-normal = false
public theorem cert73f1b69191376f16 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_completelyNormalSpace
-- fedorchuk-cone-partial-duplicate: connected = true
public theorem cert977ca28ca738f70f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.preconnectedSpace
-- fedorchuk-cone-partial-duplicate: countable-chain-condition = false
public theorem cert5ee96b03f1565370 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_ccc
-- fedorchuk-cone-partial-duplicate: countable-tightness = true
public theorem cert27f04f985a1abf93 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.countablyTightSpace
-- fedorchuk-cone-partial-duplicate: has-countable-dispersion-set = false
public theorem certf6fe07152f8e09a8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConePartialDuplicate_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-cone-partial-duplicate: has-nontrivial-convergent-sequence = false
public theorem certbccf9b85ec0cd4bf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-partial-duplicate: locally-connected = false
public theorem cert2afa2439b13284d0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConePartialDuplicate_not_locallyConnectedSpace required_pos_diamond
-- fedorchuk-cone-partial-duplicate: t2 = true
public theorem cert9f04b3534bf6f69c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.t2Space
-- fedorchuk-cone-partial-duplicate: weight-at-most-c = true
public theorem certc2c3c940f249e4d7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-partial-duplicate
public theorem certb7effaa0aed4374c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.nonempty
-- Condition nontrivial of fedorchuk-cone-partial-duplicate
public theorem cert839c0a631b2dcbd7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.nontrivial
-- fork-with-nondiscrete-tips
noncomputable example : TopologicalSpace TopologyByExample.ForkTips := inferInstance
-- fork-with-nondiscrete-tips: anticompact = true
public theorem cert170fbd749bc9ca52 : TopologyByExample.AnticompactSpace TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: contractible = true
public theorem certff5dd9a3c7f507ec : ContractibleSpace TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: countable-chain-condition = false
public theorem certbe1e07937a58756d : ¬(∀ S : Set (Set TopologyByExample.ForkTips), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ForkTips.not_ccc
-- fork-with-nondiscrete-tips: fixed-point-property = true
public theorem certc2aa1cdf9267b99f : TopologyByExample.FixedPointProperty TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: locally-connected = false
public theorem certa3fd1a92517b1073 : ¬(LocallyConnectedSpace TopologyByExample.ForkTips) :=
    TopologyByExample.ForkTips.not_locallyConnected
-- fork-with-nondiscrete-tips: p-space = true
public theorem certfe1125dc1605383e : TopologyByExample.PSpace TopologyByExample.ForkTips :=
    inferInstance
-- Condition nonempty of fork-with-nondiscrete-tips
public theorem cert296129c4a6694438 : Nonempty TopologyByExample.ForkTips :=
    ⟨TopologyByExample.ForkTips.centre⟩
-- franklin-rajagopalan-point
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanPoint := inferInstance
-- Case 1 of franklin-rajagopalan-point/cardinality-c: tower-number-continuum → cardinality-c = true
public theorem cert780f5777c7b2a530 : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk TopologyByExample.FranklinRajagopalanPoint = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.TowerCardinalityCases.point
-- Case 2 of franklin-rajagopalan-point/cardinality-c: ~tower-number-continuum → cardinality-c = false
public theorem cert2b12cd74f8449875 : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanPoint = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.TowerCardinalityCases.point
-- Case 1 of franklin-rajagopalan-point/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
public theorem certa7dca52493c21a23 : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanPoint < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.TowerCardinalityCases.point
-- Case 2 of franklin-rajagopalan-point/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
public theorem cert9434d159f16a9c4c : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanPoint < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.TowerCardinalityCases.point
-- Case 1 of franklin-rajagopalan-point/countable-tightness: tower-number-aleph-one → countable-tightness = true
public theorem certb4ea10989f63b2a9 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_countablyTightSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-point/countable-tightness: ~tower-number-aleph-one → countable-tightness = false
public theorem cert8b118f86457e952d : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalanPoint)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_not_countablyTightSpace_of_towerNumber_ne
-- franklin-rajagopalan-point: regular = false
public theorem cert78c232265da3c84b : ¬(RegularSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.FranklinRajagopalanPoint.not_regularSpace
-- franklin-rajagopalan-point: scattered = true
public theorem cert98f8d14c0780471a : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instScatteredSpace
-- franklin-rajagopalan-point: semiregular = false
public theorem cert4bd3be9b228841db : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.FranklinRajagopalanPoint.not_semiregularSpace
-- franklin-rajagopalan-point: separable = true
public theorem cert567e61446df405ec : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instSeparableSpace
-- franklin-rajagopalan-point: sequential = false
public theorem certa22d37f0c5a6fdee : ¬(SequentialSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_not_sequentialSpace
-- franklin-rajagopalan-point: sequentially-compact = true
public theorem certc334a9a69e60e97c : SeqCompactSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instSeqCompactSpace
-- franklin-rajagopalan-point: totally-separated = true
public theorem cert3c28da9c67e6b620 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instTotallySeparatedSpace
-- Result franklin-rajagopalan-point/open-subspace: The Franklin–Rajagopalan space is an open subspace
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.isOpenEmbedding_some
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.isOpenEmbedding_some
-- Result franklin-rajagopalan-point/dense-subspace: The Franklin–Rajagopalan space is dense
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.denseRange_some
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.denseRange_some
-- Result franklin-rajagopalan-point/clopen-sets: The sets $D_\alpha$ are open and closed
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.isClopen_image_downSet
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.isClopen_image_downSet
-- Result franklin-rajagopalan-point/closure-of-neighbourhood: The closure of every neighbourhood of $\infty$ contains a final segment of the indices
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.exists_forall_some_index_mem_closure
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.exists_forall_some_index_mem_closure
-- Result franklin-rajagopalan-point/infinity-and-indices-not-separated: The point $\infty$ and the set of indices cannot be separated
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.not_disjoint_nhds_infty_nhdsSet_range_index
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.not_disjoint_nhds_infty_nhdsSet_range_index
-- Result franklin-rajagopalan-point/no-compact-neighbourhood: The point $\infty$ has no compact neighbourhood
noncomputable example := @TopologyByExample.FranklinRajagopalanPoint.not_exists_isCompact_mem_nhds_infty
assert_standard_axioms TopologyByExample.FranklinRajagopalanPoint.not_exists_isCompact_mem_nhds_infty
-- Result franklin-rajagopalan-point/cardinality: Cardinality
noncomputable example := @TopologyByExample.TowerCardinalityCases.point
assert_standard_axioms TopologyByExample.TowerCardinalityCases.point
-- Condition nonempty of franklin-rajagopalan-point
public theorem certcdb733622c71ae8f : Nonempty TopologyByExample.FranklinRajagopalanPoint :=
    inferInstance
-- generic-luzin-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.GenericLuzinSpace := inferInstance
-- generic-luzin-set: cardinality-aleph-one = true
public theorem cert68eae57baf27462e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.GenericLuzinSpace = Cardinal.aleph 1 :=
    (TopologyByExample.GenericLuzinSpace.cardinalityContinuum required_pos_ch).trans required_pos_ch
-- generic-luzin-set: cardinality-c = true
public theorem cert12857e8a2271c05c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.GenericLuzinSpace = Cardinal.continuum :=
    TopologyByExample.GenericLuzinSpace.cardinalityContinuum required_pos_ch
-- generic-luzin-set: completely-metrizable = false
public theorem cert7d63546101806d3d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
-- generic-luzin-set: metrizable = true
public theorem cert3fa9dffa4b2e6106 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.metrizableSpace
-- generic-luzin-set: omega-rothberger = true
public theorem cert93ad76bfb27aa9fd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.CoverGames.generic_luzin required_pos_ch
-- generic-luzin-set: second-category = true
public theorem cert990ac5761e7c69b2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.secondCategory required_pos_ch
-- generic-luzin-set: second-countable = true
public theorem cert188431f0eea559d8 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.secondCountableTopology
-- generic-luzin-set: sigma-compact = false
public theorem cert96d49f81f838566f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.not_sigmaCompactSpace required_pos_ch
-- generic-luzin-set: zero-dimensional = true
public theorem certec0dbdd84dd54981 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.zeroDimensionalSpace required_pos_ch
-- Result generic-luzin-set/compact-subsets: Compact subsets are countable
noncomputable example := @TopologyByExample.GenericLuzinSpace.compact_countable
assert_standard_axioms TopologyByExample.GenericLuzinSpace.compact_countable
-- Result generic-luzin-set/construction: Generic Luzin construction
noncomputable example := @TopologyByExample.GenericLuzinSpace.isLuzinSet
assert_standard_axioms TopologyByExample.GenericLuzinSpace.isLuzinSet
-- Result generic-luzin-set/selection: Diagonal selection for open finite-subset covers
noncomputable example := @TopologyByExample.GenericLuzinSpace.selection
assert_standard_axioms TopologyByExample.GenericLuzinSpace.selection
-- Condition nonempty of generic-luzin-set
public theorem cert8c4e8fd5e39e20aa (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch
-- Condition nontrivial of generic-luzin-set
public theorem cert96c974aa38161889 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch
-- hart-modified-cocountable
noncomputable example : TopologicalSpace TopologyByExample.HartModifiedCocountable := inferInstance
-- hart-modified-cocountable: biconnected = false
public theorem cert33bd13931be61cd6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_biconnectedSpace
-- hart-modified-cocountable: cardinality-c = true
public theorem cert5ff3d56d27186836 : Cardinal.mk TopologyByExample.HartModifiedCocountable = Cardinal.continuum :=
    TopologyByExample.HartModifiedCocountable.cardinalityContinuum
-- hart-modified-cocountable: countable-tightness = false
public theorem cert0752a4399dc84f2c : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_tight
-- hart-modified-cocountable: countably-metacompact = false
public theorem certdba2505f504aa0ff : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_countablyMetacompactSpace
-- hart-modified-cocountable: first-countable = false
public theorem certae5117889ffbfc7a : ¬(FirstCountableTopology TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_firstCountableTopology
-- hart-modified-cocountable: has-countable-dispersion-set = false
public theorem certd015552d57ba99ea : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.MediumCluster10.hartModifiedCocountable_not_hasCountableDispersionSet
-- hart-modified-cocountable: hyperconnected = true
public theorem cert0a46c65cf9c6c94a : PreirreducibleSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: kc-square = true
public theorem cert54113ca65f7541d2 : TopologyByExample.KCSquare TopologyByExample.HartModifiedCocountable :=
    TopologyByExample.KCSquareAttachments.hart
-- hart-modified-cocountable: lindelof = true
public theorem certe92d7cb65283435d : LindelofSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: second-category = true
public theorem cert0222b6eb752e5587 : ¬ IsMeagre (Set.univ : Set TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_isMeagre_univ
-- hart-modified-cocountable: separable = false
public theorem cert4e53e725851c446c : ¬(TopologicalSpace.SeparableSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_separableSpace
-- hart-modified-cocountable: sequentially-discrete = false
public theorem cert14bbe525c9e41b11 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_seq_discrete
-- hart-modified-cocountable: sigma-compact = false
public theorem certfbfc1e0ce31638c1 : ¬(SigmaCompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_sigmaCompactSpace
-- hart-modified-cocountable: strongly-kc = true
public theorem certeca56069387e36bd : TopologyByExample.StronglyKCSpace TopologyByExample.HartModifiedCocountable :=
    TopologyByExample.HartModifiedCocountable.stronglyKC
-- hart-modified-cocountable: t1 = true
public theorem cert10535d4a16fd7854 : T1Space TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: totally-path-disconnected = true
public theorem certaa955448e3af9c6f : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: weakly-locally-compact = false
public theorem certe4f27aeb77dc9b1f : ¬(WeaklyLocallyCompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_weaklyLocallyCompactSpace
-- hart-modified-cocountable: weight-at-most-c = true
public theorem certc6ecd96386f01cb9 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HartModifiedCocountable :=
    TopologyByExample.HartModifiedCocountable.weightAtMostContinuum
-- Result hart-modified-cocountable/closed-sequence: The attached convergent sequence is a closed subspace
noncomputable example := @TopologyByExample.HartModifiedCocountable.isClosedEmbedding_right
assert_standard_axioms TopologyByExample.HartModifiedCocountable.isClosedEmbedding_right
-- Result hart-modified-cocountable/collapse-map: Collapsing the attached sequence
noncomputable example := @TopologyByExample.HartModifiedCocountable.continuous_collapse
assert_standard_axioms TopologyByExample.HartModifiedCocountable.continuous_collapse
-- Result hart-modified-cocountable/compact-subsets: Compact subsets are countable
noncomputable example := @TopologyByExample.HartModifiedCocountable.countable_of_isCompact
assert_standard_axioms TopologyByExample.HartModifiedCocountable.countable_of_isCompact
-- Result hart-modified-cocountable/open-cocountable-part: The cocountable part is an open subspace
noncomputable example := @TopologyByExample.HartModifiedCocountable.isOpenEmbedding_cocountableInclusion
assert_standard_axioms TopologyByExample.HartModifiedCocountable.isOpenEmbedding_cocountableInclusion
-- Condition nonempty of hart-modified-cocountable
public theorem cert7a4a89c62c9ed3d7 : Nonempty TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- Condition nontrivial of hart-modified-cocountable
public theorem cert6a4706bb1f9b4392 : Nontrivial TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hewitt-star-indiscrete-loop
noncomputable example : TopologicalSpace TopologyByExample.HewittStarIndiscreteLoop := inferInstance
-- hewitt-star-indiscrete-loop: arc-connected = true
public theorem certd8bfab9c5f0d73b5 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.arcConnectedSpace
-- hewitt-star-indiscrete-loop: cardinality-c = true
public theorem certa06ea41a9dff2ddf : Cardinal.mk TopologyByExample.HewittStarIndiscreteLoop = Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.cardinal_eq_continuum
-- hewitt-star-indiscrete-loop: coherent = true
public theorem certc6ce1426a43285c3 : TopologyByExample.CoherentSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.coherentSpace
-- hewitt-star-indiscrete-loop: countable-chain-condition = false
public theorem certea550db4a36f81a8 : ¬(∀ S : Set (Set TopologyByExample.HewittStarIndiscreteLoop), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_ccc
-- hewitt-star-indiscrete-loop: countably-metacompact = true
public theorem cert01992b2b865b1721 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.countablyMetacompactSpace
-- hewitt-star-indiscrete-loop: countably-paracompact = false
public theorem cert6b80d385a28f424e : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_countablyParacompactSpace
-- hewitt-star-indiscrete-loop: frechet-urysohn = false
public theorem cert7911853e0a5301ae : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_frechetUrysohnSpace
-- hewitt-star-indiscrete-loop: has-closed-point = true
public theorem cert7f5c82fc884fb248 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.hasClosedPoint
-- hewitt-star-indiscrete-loop: has-countable-dispersion-set = false
public theorem certdff7d381c2f270f5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_hasCountableDispersionSet
-- hewitt-star-indiscrete-loop: limit-point-compact = false
public theorem cert31278a05ac0ae1cb : ¬(∀ s : Set TopologyByExample.HewittStarIndiscreteLoop, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_limitPointCompact
-- hewitt-star-indiscrete-loop: locally-arc-connected = false
public theorem cert064cf9f563bcc843 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.HewittStarIndiscreteLoop.not_locallyArcConnectedSpace
-- hewitt-star-indiscrete-loop: locally-path-connected = true
public theorem cert64cbaed8055b0890 : LocallyPathConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.locallyPathConnectedSpace
-- hewitt-star-indiscrete-loop: metacompact = false
public theorem certb1b9bcd478eba0ff : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_metacompactSpace
-- hewitt-star-indiscrete-loop: regular = true
public theorem cert937582150f10eb13 : RegularSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.regularSpace
-- hewitt-star-indiscrete-loop: second-category = false
public theorem cert1c44d52720fed185 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarIndiscreteLoop)) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_secondCategory
-- hewitt-star-indiscrete-loop: sequential = true
public theorem cert0d9c8a2744e3aa85 : SequentialSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.sequentialSpace
-- hewitt-star-indiscrete-loop: strongly-connected = true
public theorem certda2dcecad829266f : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.stronglyConnectedSpace
-- Condition nonempty of hewitt-star-indiscrete-loop
public theorem cert91e1c91ae84257dd : Nonempty TopologyByExample.HewittStarIndiscreteLoop :=
    inferInstance
-- Condition nontrivial of hewitt-star-indiscrete-loop
public theorem cert053d4b5ce2d31f10 : Nontrivial TopologyByExample.HewittStarIndiscreteLoop :=
    inferInstance
-- indiscrete-three-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) := inferInstance
-- indiscrete-three-closed-extension: biconnected = false
public theorem cert39f396ad1cbabc14 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤))) :=
    TopologyByExample.not_biconnectedSpace_closedExtension_indiscreteThree
-- indiscrete-three-closed-extension: at-least-four-points = true
public theorem certede030b73288d74c : 4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    by rw [TopologyByExample.Cardinals.Sizes.indiscreteThreeClosedExtension]
-- integer-broom
noncomputable example : TopologicalSpace TopologyByExample.IntegerBroom := inferInstance
-- integer-broom: biconnected = false
public theorem cert66374b3e423c680e : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_biconnected
-- integer-broom: coherent = true
public theorem cert0782360868a947ab : TopologyByExample.CoherentSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.TailCleanup2MainClosures.integerBroom_coherentSpace
-- integer-broom: compact = true
public theorem cert86e33e6562adfa1f : CompactSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.compactSpace
-- integer-broom: completely-normal = false
public theorem certfd6964e244bb8777 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_completelyNormalSpace
-- integer-broom: countable = true
public theorem cert942fbb1a7f596bf6 : Countable TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.countable
-- integer-broom: first-countable = true
public theorem cert2fa74dcd776dc3df : FirstCountableTopology TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.firstCountableTopology
-- integer-broom: has-cut-point = true
public theorem cert44636f03f11a1221 : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom :=
    TopologyByExample.CutMore.integerBroom
-- integer-broom: homeomorphism-fixed-point-property = true
public theorem cert3f6b77a8142ec288 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.IntegerBroom :=
    TopologyByExample.HomeoGroups.openExtension_hfpp
-- integer-broom: locally-compact = true
public theorem cert837d7e5be8db3255 : LocallyCompactSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.TailCleanupMainClosures.integerBroom_locallyCompactSpace
-- integer-broom: locally-connected = false
public theorem certeddb42b35f8e53c8 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_locallyConnectedSpace
-- integer-broom: noetherian = false
public theorem cert8d8feee7a1a053cc : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.NoetherianValues.broom
-- integer-broom: second-category = false
public theorem certd75f291cf9537fbc : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) :=
    TopologyByExample.IntegerBroom.not_not_isMeagre_univ
-- integer-broom: semiregular = false
public theorem cert875317a42d6f0d71 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_semiregularSpace
-- integer-broom: t0 = true
public theorem cert83b83aca392f1d8d : T0Space TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.t0Space
-- integer-broom: ultraconnected = true
public theorem certb44610f1a4e994a3 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.ultraconnectedSpace
-- Condition nonempty of integer-broom
public theorem certfa27d40f0ca3da64 : Nonempty TopologyByExample.IntegerBroom :=
    inferInstance
-- klein-bottle-cross-sphere
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := inferInstance
-- klein-bottle-cross-sphere: euler-characteristic-zero = true
public theorem cert0a84bc8af07ca58f : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.KleinProducts.Sphere.eulerProduct
-- klein-bottle-cross-sphere: torsion-free-homology = false
public theorem certcddc37f4eb64e0d3 : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.KleinProducts.Sphere.homology
-- klein-bottle-cross-sphere: trivial-first-homology = false
public theorem certc9d4c6b69166479b : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.KleinProducts.Sphere.firstHomology
-- knaster-omega-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOneBouquet := inferInstance
-- knaster-omega-one-bouquet: baire = true
public theorem cert0710c4e15863173d : BaireSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-bouquet: cardinality-c = true
public theorem cert675585dc313550aa : Cardinal.mk TopologyByExample.KnasterOmegaOneBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.omega_card
-- knaster-omega-one-bouquet: completely-normal = true
public theorem cert6d519779f570fb07 : CompletelyNormalSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.completelyNormalSpace
-- knaster-omega-one-bouquet: countable-chain-condition = false
public theorem certb4b0452498f46e5c : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.omega_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-bouquet: countable-dimensional = true
public theorem cert91be426d1c00ca9f : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-bouquet: countable-extent = false
public theorem cert282b5a281fabd135 : ¬(∀ s : Set TopologyByExample.KnasterOmegaOneBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.omega_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-bouquet: countably-metacompact = true
public theorem cert9a753f8a0c8a4731 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.countablyMetacompactSpace
-- knaster-omega-one-bouquet: first-countable = true
public theorem certea5bc5baae72eb42 : FirstCountableTopology TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.first
-- knaster-omega-one-bouquet: fully-t4 = false
public theorem cert2d2a7bf325d0f230 : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_fullyT4Space
-- knaster-omega-one-bouquet: has-dispersion-point = true
public theorem certe7cbaedb2a6ac47b : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.hasDispersionPoint
-- knaster-omega-one-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert17b6c3bf139e7d31 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-bouquet: metacompact = false
public theorem cert4041cb1f060ce8e5 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_metacompactSpace
-- knaster-omega-one-bouquet: paracompact = false
public theorem certc6922bc7f421332f : ¬(ParacompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.CompactParacompactProfiles.knasterOmegaOneBouquet_not_paracompactSpace
-- knaster-omega-one-bouquet: perfectly-normal = false
public theorem certa5a312c61b70ad4c : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.KnasterOmegaOneBouquet.not_perfectlyNormalSpace
-- knaster-omega-one-bouquet: second-category = true
public theorem cert3ba999a7b28967ad : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.secondCategory
-- knaster-omega-one-bouquet: sequentially-compact = false
public theorem cert3aa000ea1fecdc62 : ¬(SeqCompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_seqCompactSpace
-- knaster-omega-one-bouquet: t2 = true
public theorem certa6a858d5ab323d50 : T2Space TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.t2Space
-- Condition nonempty of knaster-omega-one-bouquet
public theorem cert67f51d51bd389883 : Nonempty TopologyByExample.KnasterOmegaOneBouquet :=
    inferInstance
-- Condition nontrivial of knaster-omega-one-bouquet
public theorem certf561c4cdb8618fb3 : Nontrivial TopologyByExample.KnasterOmegaOneBouquet :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) := inferInstance
-- large-rigid-tree-2-to-2-to-c: anticompact = true
public theorem certbd317347aac27e19 : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: cardinality-at-most-2-to-c = false
public theorem cert577fd40822a29445 : ¬(Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.LargeRigidTree.realDoublePowerset_not_cardinality_le
-- large-rigid-tree-2-to-2-to-c: countable-chain-condition = false
public theorem certe6fe92439fd8bea2 : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: countable-tightness = false
public theorem cert531eed986dc547b1 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: extremally-disconnected = true
public theorem cert0b854dd7ae6d29c1 : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: hereditarily-paracompact = true
public theorem cert181eb4d52f3727db : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: lindelof = false
public theorem cert9cf724056c1edd52 : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: perfectly-normal = true
public theorem cert8e06114bcfb3cdbb : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: radial = false
public theorem cert9f62ab553e507c6f : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: rigid = true
public theorem cert02a0d59b2553de90 : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: second-category = false
public theorem cert7b4e46693b7ecd7d : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: submetrizable = true
public theorem certdd0d0c5c2b91a6fd : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: zero-dimensional = true
public theorem cert214db1d1ab7ca657 : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-2-to-2-to-c
public theorem cert4b407fe6bf2dc42f : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- nested-interval-continuum
noncomputable example : TopologicalSpace TopologyByExample.NestedIntervalContinuum.Space := inferInstance
-- nested-interval-continuum: arc-connected = true
public theorem certc2d2e4e108119f12 : TopologyByExample.ArcConnectedSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.arcConnectedSpace
-- nested-interval-continuum: artinian = true
public theorem cert5c82352a042f125d : TopologyByExample.ArtinianSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.artinian
-- nested-interval-continuum: countable = false
public theorem cert04a688a0a585d67b : ¬(Countable TopologyByExample.NestedIntervalContinuum.Space) :=
    TopologyByExample.NestedIntervalContinuum.not_countable
-- nested-interval-continuum: locally-arc-connected = true
public theorem cert8984b36b6c28011c : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.locallyArcConnectedSpace
-- Result nested-interval-continuum/interval-description: The interval presentation
noncomputable example := @TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
assert_standard_axioms TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
-- omega-one-power-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) := inferInstance
-- omega-one-tail-kirch
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKirch := inferInstance
-- omega-one-tail-kirch: arc-connected = false
public theorem certc86120c2b6957384 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_arcConnectedSpace
-- omega-one-tail-kirch: biconnected = false
public theorem cert1e1808101e93d361 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_biconnectedSpace
-- omega-one-tail-kirch: cardinality-at-most-2-to-c = true
public theorem cert067a1d8693eb1ef8 : Cardinal.mk TopologyByExample.OmegaOneTailKirch ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.card_at_most_2_to_c
-- Case 1 of omega-one-tail-kirch/cardinality-c: ch → cardinality-c = true
public theorem certac472ee1407879ef : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch/cardinality-c: ~ch → cardinality-c = false
public theorem certe338c5fe3b5af8a1 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 1 of omega-one-tail-kirch/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert3b8ec2721b783f45 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirch < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certd0c37a47999160c5 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKirch < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- omega-one-tail-kirch: coherent = true
public theorem cert2b059669a087b975 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.coherent
-- omega-one-tail-kirch: compact = false
public theorem certbafb4668f9960f83 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_compactSpace
-- omega-one-tail-kirch: completely-normal = false
public theorem cert5e82a0064bc0973e : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_completelyNormalSpace
-- omega-one-tail-kirch: contractible = true
public theorem cert21b1b4409ff118a1 : ContractibleSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-kirch: countably-compact = true
public theorem cert6ca55284649397f5 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.countablyCompactSpace
-- omega-one-tail-kirch: extremally-disconnected = false
public theorem cert47576851d11147bf : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_extremallyDisconnected
-- omega-one-tail-kirch: finitely-many-orbits = false
public theorem cert1e87b792881889a2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-kirch: first-countable = true
public theorem cert191e9f057f88d941 : FirstCountableTopology TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.firstCountable
-- omega-one-tail-kirch: h-space = true
public theorem certb523741b97b78815 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-kirch: has-countable-dispersion-set = false
public theorem cert11cb066292576da4 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-kirch: homeomorphism-fixed-point-property = true
public theorem cert0b2fe68b82771d53 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-kirch: locally-compact = false
public theorem cert1d5be0e9a20febf9 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_locallyCompact
-- omega-one-tail-kirch: locally-connected = true
public theorem certe33675a7c6e19f4f : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.locallyConnectedSpace
-- omega-one-tail-kirch: locally-path-connected = false
public theorem cert053f92abe238cce8 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_locallyPathConnectedSpace
-- omega-one-tail-kirch: locally-relatively-compact = false
public theorem cert554c42a20abeffeb : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-kirch: omega-bounded = false
public theorem certe70971dce7fe0108 : ¬(∀ s : Set TopologyByExample.OmegaOneTailKirch, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-kirch: scattered = false
public theorem certa178a4424f9c44e5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_scatteredSpace
-- omega-one-tail-kirch: second-category = false
public theorem cert9b63e931b5ca81ee : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailKirch)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_secondCategory
-- omega-one-tail-kirch: semiregular = false
public theorem cert3419eda597223a0b : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-kirch: separable = true
public theorem cert34eb6596b1bd0f0f : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.separable
-- omega-one-tail-kirch: sequentially-compact = true
public theorem cert30b64a03b90eb1e9 : SeqCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-kirch: t0 = true
public theorem cert5834feace5ba0ff4 : T0Space TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.t0Space
-- omega-one-tail-kirch: ultraconnected = true
public theorem certd2a7e0b906b45f4c : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.ultraconnectedSpace
-- omega-one-tail-kirch: weakly-locally-compact = true
public theorem cert0dc09955b473b288 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-kirch: cardinality-aleph-one = true
public theorem cert06812ae9dda31f14 : Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-kirch: hereditarily-separable = true
public theorem certa7d7bde957062ee1 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-kirch
public theorem cert1ef7742fbbd68f1b : Nonempty TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.nonempty
-- Condition nontrivial of omega-one-tail-kirch
public theorem certfa7b630c99007bc5 : Nontrivial TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.nontrivial
-- omega-times-omega-one-plus-infinity-point
noncomputable example : TopologicalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint := inferInstance
-- omega-times-omega-one-plus-infinity-point: embeds-in-w-group = true
public theorem cert1374e047b9d39fa7 : TopologyByExample.EmbedsInWGroup TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.embedsInWGroup
-- omega-times-omega-one-plus-infinity-point: first-countable = false
public theorem cert5ecf37c604e4e452 : ¬(FirstCountableTopology TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_firstCountableTopology
-- omega-times-omega-one-plus-infinity-point: gdelta-diagonal = true
public theorem certd61676055a767d52 : IsGδ (Set.diagonal TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.isGδ_diagonal
-- omega-times-omega-one-plus-infinity-point: hereditarily-paracompact = true
public theorem cert85623083b186f7a0 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.hereditarilyParacompactSpace
-- omega-times-omega-one-plus-infinity-point: locally-compact = false
public theorem cert49eaa2892190a7c1 : ¬(LocallyCompactSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_locallyCompactSpace
-- omega-times-omega-one-plus-infinity-point: monotonically-normal = true
public theorem certd5013378ba0ecad2 : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.monotonicallyNormalSpace
-- omega-times-omega-one-plus-infinity-point: proximal = true
public theorem certad16578219c46f04 : TopologyByExample.ProximalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.proximalSpace
-- omega-times-omega-one-plus-infinity-point: separable = false
public theorem cert358ae4eafd6aeacf : ¬(TopologicalSpace.SeparableSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_separableSpace
-- omega-times-omega-one-plus-infinity-point: t2 = true
public theorem cert668cb5aa1f00be2f : T2Space TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.t2Space
-- Condition nonempty of omega-times-omega-one-plus-infinity-point
public theorem cert65364970c6b9069e : Nonempty TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    inferInstance
-- opc-discrete-naturals
noncomputable example : TopologicalSpace (OnePoint ℕ) := inferInstance
-- Condition nonempty of opc-discrete-naturals
public theorem cert89e25c29ffb978d9 : Nonempty (OnePoint ℕ) :=
    inferInstance
-- peng-wu-group
noncomputable example : TopologicalSpace TopologyByExample.PengWu.Space := inferInstance
-- peng-wu-group: admits-topological-group-structure = true
public theorem certe34b7c3c52e642c2 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.group
-- peng-wu-group: cardinality-aleph-one = true
public theorem certeb312f63bee2a7dd : Cardinal.mk TopologyByExample.PengWu.Space = Cardinal.aleph 1 :=
    TopologyByExample.PengWu.cardinality
-- peng-wu-group: hereditarily-lindelof = true
public theorem cert54d9c7051d7fa01d : HereditarilyLindelofSpace TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.hereditary
-- peng-wu-group: omega-lindelof = false
public theorem cert20ff8d20792ba3a9 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space) :=
    TopologyByExample.PengWu.not_omega
-- peng-wu-group: regular-hausdorff = true
public theorem certd49dd5acdff356f8 : RegularSpace TopologyByExample.PengWu.Space ∧ T2Space TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.regular
-- peng-wu-group: separable = false
public theorem cert1b5a30758690dedb : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PengWu.Space) :=
    TopologyByExample.PengWu.not_separable
-- Condition nonempty of peng-wu-group
public theorem certa5ae2c6dba29b7e8 : Nonempty TopologyByExample.PengWu.Space :=
    inferInstance
-- punctured-large-rigid-dyadic-continuum
noncomputable example : TopologicalSpace TopologyByExample.RigidCubeQuotient.Puncture.X := inferInstance
-- punctured-large-rigid-dyadic-continuum: arc-connected = true
public theorem certd5163f128025bc86 : TopologyByExample.ArcConnectedSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.arcConnectedSpace
-- punctured-large-rigid-dyadic-continuum: contains-beta-nat = true
public theorem cert13db9d155880fa68 : TopologyByExample.ContainsBetaNat TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.containsBetaNat
-- punctured-large-rigid-dyadic-continuum: countably-metacompact = false
public theorem cert9233fca14f06f7b1 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_countablyMetacompactSpace
-- punctured-large-rigid-dyadic-continuum: limit-point-compact = false
public theorem cert3f35750bdd6fa0ff : ¬(∀ s : Set TopologyByExample.RigidCubeQuotient.Puncture.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_limitPointCompact
-- punctured-large-rigid-dyadic-continuum: locally-arc-connected = true
public theorem certbbb65cc81232dbe1 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.locallyArcConnectedSpace
-- punctured-large-rigid-dyadic-continuum: locally-compact = true
public theorem certf828dc65255c0d8f : LocallyCompactSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.locallyCompactSpace
-- punctured-large-rigid-dyadic-continuum: normal = false
public theorem certa9a95fa43436d6c9 : ¬(NormalSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_normalSpace
-- punctured-large-rigid-dyadic-continuum: rigid = true
public theorem cert79c72a38f16411c5 : TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.rigidSpace
-- punctured-large-rigid-dyadic-continuum: separable = false
public theorem cert8eef3f82946785cc : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_separableSpace
-- punctured-large-rigid-dyadic-continuum: t2 = true
public theorem cert6c3d7273c67de532 : T2Space TopologyByExample.RigidCubeQuotient.Puncture.X :=
    inferInstance
-- rational-tangent-disc
noncomputable example : TopologicalSpace TopologyByExample.RationalTangentDisc := inferInstance
-- rational-tangent-disc: completely-metrizable = true
public theorem cert812b943eea502699 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
-- rational-tangent-disc: contractible = true
public theorem cert99b9cb0671d9f9e1 : ContractibleSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
-- rational-tangent-disc: countable-dense-homogeneous = false
public theorem cert3ae9052036c11e59 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
-- rational-tangent-disc: countable-dimensional = true
public theorem certbbf56059d763b0f6 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
-- rational-tangent-disc: dim-at-most-one = false
public theorem cert2cf91cb6bb0bda66 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
-- rational-tangent-disc: embeddable-in-euclidean-space = true
public theorem cert0fc662b39fb6ca1b : TopologyByExample.EuclideanEmbeddable TopologyByExample.RationalTangentDisc :=
    TopologyByExample.EuclideanEmbeddable.rationalTangent
-- rational-tangent-disc: embeddable-in-real-line = false
public theorem cert30d7c99a9aa06d6b : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
-- rational-tangent-disc: finite-dimensional = true
public theorem cert478b2de4a8c5d578 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
-- rational-tangent-disc: fixed-point-property = false
public theorem certf79b94d9b0ae4b12 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
-- rational-tangent-disc: has-countable-dispersion-set = false
public theorem cert494f5b94cb81ea65 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
-- rational-tangent-disc: has-cut-point = false
public theorem certbf9949e68db431f4 : ¬(TopologyByExample.HasCutPoint TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.CutMore.rationalDisc
-- rational-tangent-disc: homogeneous = false
public theorem cert7321aaeb048f7b5f : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
-- rational-tangent-disc: locally-arc-connected = true
public theorem cert533f7e823282900a : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
-- rational-tangent-disc: locally-compact = false
public theorem certd70f0c509b62fea5 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
-- rational-tangent-disc: nowhere-locally-compact = false
public theorem certb875321a6eb386b3 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
-- rational-tangent-disc: path-connected = true
public theorem cert1fd0c282c8f00787 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: rigid = false
public theorem cert29876908cb3583f3 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
-- rational-tangent-disc: sigma-compact = true
public theorem cert653421ea554264d1 : SigmaCompactSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: weakly-locally-compact = false
public theorem cert6fde548aa5026797 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
-- Result rational-tangent-disc/dense-subspace: A dense subspace of the Niemytzki plane
noncomputable example := @TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
assert_standard_axioms TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
-- Condition nonempty of rational-tangent-disc
public theorem certce1bf8ebc7501589 : Nonempty TopologyByExample.RationalTangentDisc :=
    inferInstance
-- real-line-plus-point
noncomputable example : TopologicalSpace (ℝ ⊕ Unit) := inferInstance
-- rigid-nowhere-locally-compact-polish
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := inferInstance
-- rigid-nowhere-locally-compact-polish: completely-metrizable = true
public theorem cert4f86e5148ba9d644 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
-- rigid-nowhere-locally-compact-polish: connected = false
public theorem cert53d8d8c2e70b3d74 : ¬(PreconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_preconnectedSpace
-- rigid-nowhere-locally-compact-polish: discrete = false
public theorem certdea02f66e66f287a : ¬(DiscreteTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology
-- rigid-nowhere-locally-compact-polish: has-countable-dispersion-set = false
public theorem cert059bef38a8673010 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_hasCountableDispersionSet
-- rigid-nowhere-locally-compact-polish: locally-connected = false
public theorem cert609c2e5196452c73 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_locallyConnectedSpace
-- rigid-nowhere-locally-compact-polish: nowhere-locally-compact = true
public theorem cert11face11947661ac : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
-- rigid-nowhere-locally-compact-polish: rigid = true
public theorem cert55837719570d3e25 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
-- rigid-nowhere-locally-compact-polish: separable = true
public theorem cert51eaeb5790e2bc1d : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
-- rigid-nowhere-locally-compact-polish: totally-path-disconnected = false
public theorem certe956ad6576976ae7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_totallyPathDisconnectedSpace
-- Condition nonempty of rigid-nowhere-locally-compact-polish
public theorem cert7fe7c0bf906af1fe : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
-- rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.RP3Stick := inferInstance
-- rp3-stick: abelian-fundamental-group = true
public theorem certc7d73e6836cfe70e : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_abelianFundamentalGroup
-- rp3-stick: aspherical = false
public theorem cert080f0e5ac48b1407 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_aspherical
-- rp3-stick: compact = true
public theorem cert550c3b27a2ef9ab9 : CompactSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_compactSpace
-- rp3-stick: connected = true
public theorem cert793ab4902ec0e0ba : PreconnectedSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_preconnectedSpace
-- rp3-stick: cw-complex = true
public theorem cert37f020a2595b0226 : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_cwComplexSpace
-- rp3-stick: dim-at-most-one = false
public theorem cert1063da0c17b8d6a8 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_dimAtMostOne
-- rp3-stick: euler-characteristic-zero = true
public theorem cert91e4b744ceeb7622 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_eulerCharacteristicZero
-- rp3-stick: finite-fundamental-group = true
public theorem cert8258204fc67a6013 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_finiteFundamentalGroup
-- rp3-stick: finitely-many-orbits = true
public theorem certb5f9d8db62444a6d : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_finitelyManyOrbits
-- rp3-stick: fixed-point-property = false
public theorem cert478668623059ea4d : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_fixedPointProperty
-- rp3-stick: h-space = true
public theorem certe96572ea86d9a905 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_admitsHSpaceStructure
-- rp3-stick: homeomorphism-fixed-point-property = true
public theorem cert9d9050887a7fa9b8 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_homeomorphismFixedPointProperty
-- rp3-stick: homogeneous = false
public theorem certca151c7354c1a2c1 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_homogeneous
-- rp3-stick: simply-connected = false
public theorem cert925979f3061a3c16 : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_simplyConnected
-- rp3-stick: subsingleton = false
public theorem cert11ece95f5838b700 : ¬(Subsingleton TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_subsingleton
-- Condition nonempty of rp3-stick
public theorem cert47e38aebb0fb357f : Nonempty TopologyByExample.RP3Stick :=
    inferInstance
-- scott-power-set-omega-one
noncomputable example : TopologicalSpace TopologyByExample.ScottPowerSetOmegaOne := inferInstance
-- scott-power-set-omega-one: b-space = true
public theorem cert6b8c39bc202ed870 : TopologyByExample.BSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: compact = true
public theorem cert20eae69d28d513aa : CompactSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: connected = true
public theorem cert2f63eb026e8a2ab6 : PreconnectedSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: d-space = true
public theorem cert2fcd40da9751090c : TopologyByExample.DSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: radial = false
public theorem certa1fd212fdeba6896 : ¬(TopologyByExample.RadialSpace TopologyByExample.ScottPowerSetOmegaOne) :=
    TopologyByExample.ScottPowerSetOmegaOne.not_radialSpace
-- scott-power-set-omega-one: t0 = true
public theorem cert3014272a5500a054 : T0Space TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: t1 = false
public theorem cert81c8a68abcb955be : ¬(T1Space TopologyByExample.ScottPowerSetOmegaOne) :=
    TopologyByExample.ScottPowerSetOmegaOne.not_t1Space
-- Condition nonempty of scott-power-set-omega-one
public theorem cert8ff9bec32be55382 : Nonempty TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- sierpinski-cube
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiCube := inferInstance
-- sierpinski-cube: abelian-homeomorphism-group = false
public theorem cert35d0f5c25b146f53 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) :=
    TopologyByExample.SierpinskiCube.not_abelian
-- sierpinski-cube: completely-normal = false
public theorem cert7caf1bc1f505d771 : ¬(CompletelyNormalSpace TopologyByExample.SierpinskiCube) :=
    TopologyByExample.MediumCluster1MainClosures.SierpinskiCube.not_completelyNormalSpace
-- sierpinski-cube: connected = true
public theorem cert5db3690062e1a989 : PreconnectedSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.preconnectedSpace
-- sierpinski-cube: finite = true
public theorem certee29070d12b426ca : Finite TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.finite
-- sierpinski-cube: homeomorphism-fixed-point-property = true
public theorem cert3621e5a14a04cbc7 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.hfpp
-- sierpinski-cube: hyperconnected = true
public theorem certb55d90cd7fc48920 : PreirreducibleSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.preirreducibleSpace
-- sierpinski-cube: t0 = true
public theorem certa6a3184bf323bff4 : T0Space TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.t0Space
-- sierpinski-cube: t1 = false
public theorem cert0daddf1a5f95bf8f : ¬(T1Space TopologyByExample.SierpinskiCube) :=
    TopologyByExample.SierpinskiCube.not_t1Space
-- sierpinski-cube: ultraconnected = true
public theorem certd1d14a961c0cee7a : TopologyByExample.UltraconnectedSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.ultraconnectedSpace
-- sierpinski-cube: at-least-four-points = true
public theorem cert82e53ba741c4d91d : 4 ≤ Cardinal.mk TopologyByExample.SierpinskiCube :=
    by rw [TopologyByExample.Cardinals.Sizes.sierpinskiCube]; norm_num
-- Condition nonempty of sierpinski-cube
public theorem cert5cc04bc4a97f49be : Nonempty TopologyByExample.SierpinskiCube :=
    inferInstance
-- Condition nontrivial of sierpinski-cube
public theorem certe9b81cb6614248ab : Nontrivial TopologyByExample.SierpinskiCube :=
    inferInstance
-- sorgenfrey-line
noncomputable example : TopologicalSpace TopologyByExample.SorgenfreyLine := inferInstance
-- sorgenfrey-line: baire = true
public theorem certa4d3714f2789879d : BaireSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.baireSpace
-- sorgenfrey-line: cardinality-c = true
public theorem certdf6892a4c5dfdbba : Cardinal.mk TopologyByExample.SorgenfreyLine = Cardinal.continuum :=
    Cardinal.mk_real
-- sorgenfrey-line: completely-normal = true
public theorem cert783cfff1d79dfeb6 : CompletelyNormalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instCompletelyNormalSpace
-- sorgenfrey-line: countable-network = false
public theorem cert2faeb3c8d6354284 : ¬(TopologyByExample.CountableNetwork TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_countableNetwork
-- sorgenfrey-line: first-countable = true
public theorem cert179a98943ff3026d : FirstCountableTopology TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instFirstCountableTopology
-- sorgenfrey-line: go-space = true
public theorem cert81486ee236cfe6f0 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.generalizedOrdered
-- sorgenfrey-line: hereditarily-lindelof = true
public theorem cert726870e285ebcd77 : HereditarilyLindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instHereditarilyLindelofSpace
-- sorgenfrey-line: homeomorphism-fixed-point-property = false
public theorem cert1b44bde6a66d1b59 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
-- sorgenfrey-line: homogeneous = true
public theorem certbb56f88dd599d259 : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.homogeneousSpace
-- sorgenfrey-line: lindelof = true
public theorem cert42e0d2f40212aa46 : LindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instLindelofSpace
-- sorgenfrey-line: linearly-orderable = false
public theorem cert3ad3ed5d38d26d7d : ¬(∃ o : LinearOrder TopologyByExample.SorgenfreyLine, @OrderTopology TopologyByExample.SorgenfreyLine _ o.toPreorder) :=
    TopologyByExample.SatV1.sorgenfreyLine_not_linearlyOrderable
-- sorgenfrey-line: menger = false
public theorem certf78a7f119c679634 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.MengerMore.sorgenfrey
-- sorgenfrey-line: nowhere-locally-compact = true
public theorem cert57b53c2ca9855d03 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
-- sorgenfrey-line: omega-lindelof = false
public theorem certb33cd8b6f6314c4a : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.MengerMore.sorgenfrey_omega
-- sorgenfrey-line: second-countable = false
public theorem certde29b1887c6f8d3c : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_secondCountableTopology
-- sorgenfrey-line: semimetrizable = false
public theorem cert7fdd8f76d17adea5 : ¬(TopologyByExample.Develop.Semi TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.Develop.sorgenfrey
-- sorgenfrey-line: separable-compression = true
public theorem certd10dcc5005dc558c : TopologyByExample.SeparableCompression TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.separableCompression
-- sorgenfrey-line: separable = true
public theorem cert2633865f6b3faa0a : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instSeparableSpace
-- sorgenfrey-line: sigma-compact = false
public theorem cert244132e17365b13d : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
-- sorgenfrey-line: strongly-choquet = true
public theorem cert2ae0658569559ac4 : TopologyByExample.StronglyChoquetSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.StronglyChoquetSpace.sorgenfrey
-- sorgenfrey-line: t2 = true
public theorem cert6d82cb1b95bea592 : T2Space TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instT2Space
-- sorgenfrey-line: zero-dimensional = true
public theorem cert7029953a553bf78c : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
-- sorgenfrey-line: hereditarily-separable = true
public theorem cert10c03d6118719429 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (TopologyByExample.Cardinals.sorgenfrey_hereditaryDensity)
-- Result sorgenfrey-line/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.SorgenfreyLine.continuous_toReal
assert_standard_axioms TopologyByExample.SorgenfreyLine.continuous_toReal
-- Result sorgenfrey-line/half-open-intervals-clopen: Half-open intervals are clopen
noncomputable example := @TopologyByExample.SorgenfreyLine.isClopen_Ico
assert_standard_axioms TopologyByExample.SorgenfreyLine.isClopen_Ico
-- Result sorgenfrey-line/compact-subsets-countable: Compact subsets are countable
noncomputable example := @TopologyByExample.SorgenfreyLine.countable_of_isCompact
assert_standard_axioms TopologyByExample.SorgenfreyLine.countable_of_isCompact
-- Result sorgenfrey-line/continuous-addition: Addition is continuous
noncomputable example := @TopologyByExample.SorgenfreyLine.instContinuousAdd
assert_standard_axioms TopologyByExample.SorgenfreyLine.instContinuousAdd
-- Result sorgenfrey-line/countable-subfamily-same-union: Countably many members of any family of open sets have the same union
noncomputable example := @TopologyByExample.SorgenfreyLine.exists_countable_biUnion_eq
assert_standard_axioms TopologyByExample.SorgenfreyLine.exists_countable_biUnion_eq
-- Condition nonempty of sorgenfrey-line
public theorem certca00eabc25f0b672 : Nonempty TopologyByExample.SorgenfreyLine :=
    inferInstance
-- Condition nontrivial of sorgenfrey-line
public theorem certb09e0c72931eb946 : Nontrivial TopologyByExample.SorgenfreyLine :=
    inferInstance
-- sparse-gap-grid
noncomputable example : TopologicalSpace TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
-- sparse-gap-grid: abelian-homeomorphism-group = true
public theorem certbc89bb02f058d152 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.abelian
-- sparse-gap-grid: biconnected = false
public theorem certb30bbf4c4b998b12 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_biconnectedSpace
-- sparse-gap-grid: coherent = false
public theorem cert5761642179aef2b1 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_coherentSpace
-- sparse-gap-grid: compact-open-homeo-group = true
public theorem certbb1152e826146f83 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.compactOpen
-- sparse-gap-grid: compact = false
public theorem certd0bb424f06fda8cf : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Spaces.SparseGapGrid.not_compact
-- sparse-gap-grid: countable = true
public theorem certe4eaa95a0394f25e : Countable TopologyByExample.Spaces.SparseGapGrid.X :=
    inferInstance
-- sparse-gap-grid: first-countable = false
public theorem cert5380a0c8e6f3a554 : ¬(FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_firstCountableTopology
-- sparse-gap-grid: frechet-urysohn = true
public theorem cert69993256f99440f6 : FrechetUrysohnSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_frechetUrysohnSpace
-- sparse-gap-grid: homogeneous = true
public theorem cert25b0c517a44377a1 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.homogeneous
-- sparse-gap-grid: hyperconnected = true
public theorem cert68f60785212b5fc4 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.hyperconnected
-- sparse-gap-grid: t1 = true
public theorem cert3cd8df5498dd9494 : T1Space TopologyByExample.Spaces.SparseGapGrid.X :=
    inferInstance
-- sparse-gap-grid: torsion-homeomorphism-group = false
public theorem certe7da7555f02ef469 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Spaces.SparseGapGrid.not_torsion
-- sparse-gap-grid: unique-sequential-limits = false
public theorem certdbe0f9d60efce5a0 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.MultipleLimits.grid
-- sparse-gap-grid: weakly-locally-compact = false
public theorem cert5df8b65cb846c8ed : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_weaklyLocallyCompactSpace
-- sparse-gap-grid: countable-pi-weight = false
public theorem certed322b7b22ec8df0 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.Spaces.SparseGapGrid.X) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.sparse_piWeight))
-- special-luzin-square
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.SpecialLuzinSpace × TopologyByExample.SpecialLuzinSpace) := inferInstance
-- special-luzin-square: menger = false
public theorem cert9eb8ef08feec539b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.SpecialLuzinSpace × TopologyByExample.SpecialLuzinSpace)) :=
    TopologyByExample.ForbiddenTriples.special_luzin_square_not_menger required_pos_ch
-- sphere-cross-rp3
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
-- sphere-cross-rp3: euler-characteristic-zero = true
public theorem cert1f1a0c5ada4dbbc5 : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.eulerProduct
-- stationary-staircase
noncomputable example : TopologicalSpace TopologyByExample.StationaryStaircase := inferInstance
-- stationary-staircase: cardinality-aleph-one = true
public theorem cert94338a2f88a13074 : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.aleph 1 :=
    TopologyByExample.StationaryStaircase.mk_eq_aleph_one
-- Case 1 of stationary-staircase/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certf9cb22fbfd110d02 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.StationaryStaircase.mk_eq_aleph_one
-- Case 2 of stationary-staircase/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert38713c03d8351950 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum) :=
    TopologyByExample.StationaryStaircase.mk_lt_continuum
-- stationary-staircase: countably-metacompact = false
public theorem cert51c5c7b2c405cc97 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryStaircase) :=
    TopologyByExample.StationaryStaircase.not_countablyMetacompactSpace
-- stationary-staircase: totally-separated = true
public theorem certcc24f341767924d4 : TotallySeparatedSpace TopologyByExample.StationaryStaircase :=
    inferInstance
-- Condition nonempty of stationary-staircase
public theorem cert1e4508917124facb : Nonempty TopologyByExample.StationaryStaircase :=
    by nonempty_of_literal (TopologyByExample.StationaryStaircase.not_countablyMetacompactSpace)
-- stone-cech-uncountable
noncomputable example : TopologicalSpace TopologyByExample.StoneCechUncountable.Space := inferInstance
-- stone-cech-uncountable: cardinality-at-most-2-to-c = false
public theorem certea2d8bf52c86c3c4 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC
-- stone-cech-uncountable: compact = true
public theorem cert8079eed76ce9b124 : CompactSpace TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.compactSpace
-- stone-cech-uncountable: countable-chain-condition = false
public theorem certda793e80cbccb2e4 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechUncountable.not_countableChainCondition
-- stone-cech-uncountable: extremally-disconnected = true
public theorem certecdaa5ad91e31caf : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.extremallyDisconnected
-- stone-cech-uncountable: homeomorphism-fixed-point-property = false
public theorem certa9893797ee784c9e : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechUncountable.Space) :=
    TopologyByExample.HomeoGroups.ultrafilter_not_homeomorphismFixedPointProperty
-- stone-cech-uncountable: t2 = true
public theorem cert5e4ef8c086646240 : T2Space TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.t2Space
-- stone-cech-uncountable: weight-at-most-c = false
public theorem cert4dbaa4359661db5b : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) :=
    TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
-- stone-cech-uncountable: countable-pi-character = false
public theorem cert96bad17ed52a0e74 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechUncountable.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_real_piCharacter))
-- stone-cech-uncountable: density-at-most-c = true
public theorem cert98bcdea6c28b242b : TopologyByExample.Cardinals.density TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.beta_real_piWeight)
-- stone-cech-uncountable: countable-spread = false
public theorem cert9565db074a2ff75f : ¬(TopologyByExample.CountableSpread TopologyByExample.StoneCechUncountable.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_real_spread))
-- stone-cech-uncountable: countable-tightness = false
public theorem cert599582c4b27d21d3 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_real_tightness))
-- Condition nonempty of stone-cech-uncountable
public theorem cert95b76113d7b64efb : Nonempty TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.nonempty
-- Condition nontrivial of stone-cech-uncountable
public theorem cert9269617e4325275a : Nontrivial TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.nontrivial
-- suspended-projective-plane
noncomputable example : TopologicalSpace TopologyByExample.SuspendedPlane := inferInstance
-- suspended-projective-plane: compact = true
public theorem certb671c06fbd42f438 : CompactSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.compact
-- suspended-projective-plane: cw-complex = true
public theorem cert9b6731bf75f37424 : TopologyByExample.CWComplexSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.cwComplexSpace
-- suspended-projective-plane: finitely-many-orbits = true
public theorem cert69596ff0eb7713c7 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.orbits
-- suspended-projective-plane: homogeneous = false
public theorem cert9ab9db82284b8efb : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane) :=
    TopologyByExample.SuspendedPlane.nonhomogeneous
-- suspended-projective-plane: rationally-acyclic = true
public theorem cert0fdfa0485a5325fc : TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.rational
-- suspended-projective-plane: simply-connected = true
public theorem certac9fa8b9d624f412 : SimplyConnectedSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.simply
-- suspended-projective-plane: torsion-free-homology = false
public theorem certd10ece3273dc9300 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane) :=
    TopologyByExample.SuspendedPlane.torsion
-- Condition nonempty of suspended-projective-plane
public theorem certdd25149af455da29 : Nonempty TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.nonempty
-- suspended-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WSuspendedPlane := inferInstance
-- suspended-projective-plane-oscillating-wedge: compact = true
public theorem cert52a5325e1be3c794 : CompactSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.compact
-- suspended-projective-plane-oscillating-wedge: cw-complex = true
public theorem cert237f831647a5d962 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.cw
-- suspended-projective-plane-oscillating-wedge: finitely-many-orbits = false
public theorem cert4a7684d38bb6b0b2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane) :=
    TopologyByExample.Wild.WSuspendedPlane.orbits
-- suspended-projective-plane-oscillating-wedge: rationally-acyclic = true
public theorem cert35e6956c57f5a24b : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.rational
-- suspended-projective-plane-oscillating-wedge: simply-connected = true
public theorem certd3c1cd7d7d529700 : SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.simply
-- suspended-projective-plane-oscillating-wedge: torsion-free-homology = false
public theorem cert43f31eebb1db67d1 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane) :=
    TopologyByExample.Wild.WSuspendedPlane.torsion
-- Condition nonempty of suspended-projective-plane-oscillating-wedge
public theorem certd5bb753363df6bc6 : Nonempty TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.nonempty
-- tychonoff-plank
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- tychonoff-plank: alpha-1 = true
public theorem certb4c20ea3a82619ca : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.Alpha.tychonoff
-- tychonoff-plank: completely-normal = false
public theorem certa1448a1328593cf3 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.TychonoffPlank.not_completelyNormalSpace
-- tychonoff-plank: countable-tightness = false
public theorem certe858dabb453aee4a : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.CompactHausdorff.tychonoffPlank_not_countablyTight
-- tychonoff-plank: pseudoradial = true
public theorem cert81437491f1c62860 : TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.RadialMore.tych
-- tychonoff-plank: radial = false
public theorem cert2ae7c7c1527c4b62 : ¬(TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.CompactHausdorff.tychonoffPlank_not_radial
-- tychonoff-plank: weight-at-most-c = true
public theorem cert649510f6f4e83824 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tychonoffPlank.trans Cardinal.aleph_one_le_continuum)
-- tychonoff-plank: countable-pi-character = false
public theorem cert14103d7e9cc11bf0 : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_tychonoffPlank))
-- Result tychonoff-plank/deleted-plank-not-normal: The deleted plank is an open subspace that is not normal
noncomputable example := @TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
-- Result tychonoff-plank/ordinal-product: The plank is the product of the ordinal spaces $\omega_1 + 1$ and $\omega + 1$
noncomputable example := @TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
assert_standard_axioms TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
-- Condition nonempty of tychonoff-plank
public theorem cert7bcc43ec978b03f8 : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
-- Condition nontrivial of tychonoff-plank
public theorem cert94b3880664db6110 : Nontrivial (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    by have : Nonempty (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩⟩; infer_instance
-- uncountable-johnstone-dcpo
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
-- uncountable-johnstone-dcpo: arc-connected = false
public theorem cert725db1cc44f619e9 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_arcConnected
-- uncountable-johnstone-dcpo: baire = true
public theorem certb4767d1ce5c93e3c : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
-- uncountable-johnstone-dcpo: cardinality-at-most-2-to-c = true
public theorem certa2fb8926d3391d36 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_cardLeTwoPowC
-- Case 1 of uncountable-johnstone-dcpo/cardinality-c: ch → cardinality-c = true
public theorem certb1b09146beb34e77 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 2 of uncountable-johnstone-dcpo/cardinality-c: ~ch → cardinality-c = false
public theorem cert6f7b5cbadfe4ece5 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 1 of uncountable-johnstone-dcpo/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert6e01dcc035b8d97c : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 2 of uncountable-johnstone-dcpo/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert5b391db8b0a07085 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- uncountable-johnstone-dcpo: coherent = false
public theorem certeb0bf3cab1b1151f : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
-- uncountable-johnstone-dcpo: compact = false
public theorem cert4e032c9c86c67509 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
-- uncountable-johnstone-dcpo: countable-tightness = false
public theorem certefa86c47d5ee167c : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_countablyTight
-- uncountable-johnstone-dcpo: countable = false
public theorem cert0da9d555a95be6fa : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
-- uncountable-johnstone-dcpo: has-countable-dispersion-set = false
public theorem cert06b9d0a23f8ff936 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_hasCountableDispersionSet
-- uncountable-johnstone-dcpo: hyperconnected = true
public theorem certd66da2e55c37f0ad : PreirreducibleSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.preirreducibleSpace
-- uncountable-johnstone-dcpo: limit-point-compact = false
public theorem cert6809a726bed68e2e : ¬(∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_limitPointCompact
-- uncountable-johnstone-dcpo: lindelof = false
public theorem certa78aff50e753ff27 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_lindelof
-- uncountable-johnstone-dcpo: locally-arc-connected = false
public theorem certc5e331a36768f7bb : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_locallyArcConnected
-- uncountable-johnstone-dcpo: locally-path-connected = true
public theorem cert4306a25f22cfed06 : LocallyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_locallyPathConnected
-- uncountable-johnstone-dcpo: scott = true
public theorem cert6ac8d46be622230b : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
-- uncountable-johnstone-dcpo: separable = false
public theorem cert02a29461987bed5c : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_separable
-- uncountable-johnstone-dcpo: sober = false
public theorem cert93e800e5c14fb45d : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
-- uncountable-johnstone-dcpo: t0 = true
public theorem cert9afc996a3d1e9cf5 : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
-- uncountable-johnstone-dcpo: weakly-locally-compact = false
public theorem cert0f70c86d432b98be : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_wlc
-- uncountable-johnstone-dcpo: well-filtered = true
public theorem certb75666ecb94ec4f0 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
-- Condition nonempty of uncountable-johnstone-dcpo
public theorem cert587a219744ad835c : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    inferInstance
-- van-mill-pol-baire-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace := inferInstance
-- van-mill-pol-baire-space: baire = true
public theorem cert3f1c4218b2204b99 : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_baire
-- van-mill-pol-baire-space: cardinality-c = true
public theorem certb26eee7031431b26 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.vanMillPolBaireSpace_cardinalityContinuum
-- van-mill-pol-baire-space: completely-metrizable = false
public theorem certe7324411515b0e0d : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    TopologyByExample.BasicSeparation.vanMillPol_not_completelyMetrizable
-- van-mill-pol-baire-space: metrizable = true
public theorem certdb38d0ec5696fd17 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.BasicSeparation.vanMillPol_metrizable
-- van-mill-pol-baire-space: separable = false
public theorem cert7d7517978abb2cb7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    TopologyByExample.BasicSeparation.vanMillPol_not_separable
-- van-mill-pol-baire-space: subsingleton = false
public theorem certef72d1a72474c6a2 : ¬(Subsingleton TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    by intro h; apply TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire; infer_instance
-- van-mill-pol-baire-space: zero-dimensional = true
public theorem cert70050bcc5fa93310 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.BasicSeparation.vanMillPol_zeroDimensional
-- Condition nonempty of van-mill-pol-baire-space
public theorem certff8bde2c401e97fc : Nonempty TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    by have h : Nontrivial TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace := by { by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance }; exact h.to_nonempty
-- Condition nontrivial of van-mill-pol-baire-space
public theorem certb5e4e9ef524748dc : Nontrivial TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    by by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces05
