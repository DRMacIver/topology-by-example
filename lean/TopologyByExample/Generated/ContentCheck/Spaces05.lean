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
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.AntipodalSequences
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
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.DescendingCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.FibreLine
public import TopologyByExample.Spaces.FivePresentation
public import TopologyByExample.Spaces.FixedPointPseudocircle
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
public import TopologyByExample.Spaces.NoetherianTests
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
public import TopologyByExample.Spaces.PoincareHomologySphereMinusOpenBall
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.Presentation.Relations
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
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
public import TopologyByExample.Spaces.SpineOfTwoEndedQuadrants
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Spaces.SumOfEuclideanSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.TwoEndedQuadrant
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
public import TopologyByExample.Theorems.DiscreteKernels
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
public import TopologyByExample.Theorems.GroupPowerCharts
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
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMorePlanks
public import TopologyByExample.Theorems.LocalMoreRays
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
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
public import TopologyByExample.Theorems.PiCharacterTransfers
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
example : ¬(Cardinal.mk TopologyByExample.BetaHalfLineHighWeightRemainder.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_mk_le_two_pow_continuum
-- beta-half-line-high-weight-remainder: compact = true
example : CompactSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.compactSpace
-- beta-half-line-high-weight-remainder: connected = true
example : PreconnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.preconnectedSpace
-- beta-half-line-high-weight-remainder: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineHighWeightRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.not_countableChainCondition
-- beta-half-line-high-weight-remainder: f-space = true
example : TopologyByExample.FSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.fSpace
-- beta-half-line-high-weight-remainder: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_hasCountableDispersionSet
-- beta-half-line-high-weight-remainder: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.MediumCluster5MainClosures.BetaHalfLineHighWeightRemainderClosures.not_locallyConnectedSpace
-- beta-half-line-high-weight-remainder: t2 = true
example : T2Space TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.t2Space
-- beta-half-line-high-weight-remainder: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineHighWeightRemainder.Space) :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.not_weightAtMostContinuum
-- Condition nonempty of beta-half-line-high-weight-remainder
example : Nonempty TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.nonempty
-- Condition nontrivial of beta-half-line-high-weight-remainder
example : Nontrivial TopologyByExample.BetaHalfLineHighWeightRemainder.Space :=
    TopologyByExample.BetaHalfLineHighWeightRemainder.nontrivial
-- carvalho-rodrigues-dowker-p-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace := inferInstance
-- carvalho-rodrigues-dowker-p-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_le_two_pow_continuum
-- carvalho-rodrigues-dowker-p-space: countable-extent = true
example : ∀ s : Set TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.DowkerAlephTwo.countableExtent_core
-- carvalho-rodrigues-dowker-p-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace) :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.not_countablyMetacompactSpace
-- carvalho-rodrigues-dowker-p-space: normal = true
example : NormalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.normalSpace
-- carvalho-rodrigues-dowker-p-space: p-space = true
example : TopologyByExample.PSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.pSpace
-- carvalho-rodrigues-dowker-p-space: t1 = true
example : T1Space TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- carvalho-rodrigues-dowker-p-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    TopologyByExample.Spaces.CarvalhoRodriguesDowker.zeroDimensionalSpace
-- Result carvalho-rodrigues-dowker-p-space/cardinality: Cardinality $\aleph_2$
noncomputable example := @TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_eq_aleph_two
assert_standard_axioms TopologyByExample.Spaces.CarvalhoRodriguesDowker.card_eq_aleph_two
-- Result carvalho-rodrigues-dowker-p-space/countable-extent-walk-space: Countable extent of the ambient walk space
noncomputable example := @TopologyByExample.DowkerAlephTwo.countableExtent_walkSpace
assert_standard_axioms TopologyByExample.DowkerAlephTwo.countableExtent_walkSpace
-- Condition nonempty of carvalho-rodrigues-dowker-p-space
example : Nonempty TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- Condition nontrivial of carvalho-rodrigues-dowker-p-space
example : Nontrivial TopologyByExample.Spaces.CarvalhoRodriguesDowker.CarvalhoRodriguesDowkerPSpace :=
    inferInstance
-- circle-cross-tailed-figure-eight-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphStick.Loops := inferInstance
-- circle-cross-tailed-figure-eight-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.nonabelian
-- circle-cross-tailed-figure-eight-stick: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.aspherical
-- circle-cross-tailed-figure-eight-stick: compact = true
example : CompactSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.compact
-- circle-cross-tailed-figure-eight-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.connected
-- circle-cross-tailed-figure-eight-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.cw
-- circle-cross-tailed-figure-eight-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.dimension
-- circle-cross-tailed-figure-eight-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.euler
-- circle-cross-tailed-figure-eight-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.finitelyManyOrbits
-- circle-cross-tailed-figure-eight-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.noFpp
-- circle-cross-tailed-figure-eight-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.hfpp
-- circle-cross-tailed-figure-eight-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.nonhomogeneous
-- circle-cross-tailed-figure-eight-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.torsionFree
-- circle-cross-tailed-figure-eight-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops :=
    TopologyByExample.GraphStick.Loops.homology
-- circle-cross-tailed-figure-eight-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops) :=
    TopologyByExample.GraphStick.Loops.first
-- Condition nonempty of circle-cross-tailed-figure-eight-stick
example : Nonempty TopologyByExample.GraphStick.Loops :=
    inferInstance
-- circle-cross-three-sphere
noncomputable example : TopologicalSpace (Circle × TopologyByExample.ThreeSphere) := inferInstance
-- circle-cross-three-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere) :=
    TopologyByExample.circleCrossThreeSphere_eulerCharacteristicZero
-- circle-cross-three-sphere: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere)) :=
    TopologyByExample.circleCrossThreeSphere_not_rationallyAcyclic
-- circle-cross-three-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere) :=
    TopologyByExample.circleCrossThreeSphere_torsionFreeHomology
-- circle-three-sphere-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval) := inferInstance
-- circle-three-sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) :=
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
example : BaireSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
-- cocountable-reals: cardinality-c = true
example : Cardinal.mk (TopologyByExample.CocountableTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- cocountable-reals: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
-- cocountable-reals: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_cdh
-- cocountable-reals: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
-- cocountable-reals: sober = false
example : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
-- cocountable-reals: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
-- cocountable-reals: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.HomeoGroups.cocountableReal_slh
-- cocountable-reals: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ)) :=
    TopologyByExample.HomeoGroups.cocountableReal_not_torsion
-- cocountable-reals: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (TopologyByExample.CocountableTopology ℝ) :=
    TopologyByExample.cocountableReal_weightAtMostContinuum
-- cocountable-reals: countable-network = false
example : ¬(TopologyByExample.CountableNetwork (TopologyByExample.CocountableTopology ℝ)) :=
    mt TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_sepCountable) TopologyByExample.Cardinals.Standard.cocountable_networkWeight.ge))
-- cocountable-reals: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.CocountableTopology ℝ)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cocountable_piCharacter))
-- collapsed-spine
noncomputable example : TopologicalSpace TopologyByExample.CollapsedSpine.Compactification := inferInstance
-- collapsed-spine: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CollapsedSpine.Compactification ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.cardinality_at_most_2_to_c
-- collapsed-spine: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.CollapsedSpine.Compactification = Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_cardinality_c
-- collapsed-spine: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CollapsedSpine.Compactification < Cardinal.continuum) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_cardinality_less_than_continuum
-- collapsed-spine: compact = true
example : CompactSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.compactSpace
-- collapsed-spine: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CollapsedSpine.Compactification), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_ccc
-- collapsed-spine: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.CollapsedSpine.not_countablyTightSpace
-- collapsed-spine: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.not_extremallyDisconnected
-- collapsed-spine: kc-space = true
example : TopologyByExample.KCSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.kcSpace
-- collapsed-spine: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.secondCategory
-- collapsed-spine: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.CollapsedSpine.sequentiallyDiscreteSpace
-- collapsed-spine: t2 = false
example : ¬(T2Space TopologyByExample.CollapsedSpine.Compactification) :=
    TopologyByExample.CollapsedSpine.not_t2Space
-- collapsed-spine: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.CollapsedSpine.Compactification :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedSpine.totallyDisconnectedSpace
-- comb-space
noncomputable example : TopologicalSpace TopologyByExample.CombSpace := inferInstance
-- comb-space: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.injectivelyPathConnectedSpace
-- comb-space: compact = true
example : CompactSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.instCompactSpace
-- comb-space: contractible = true
example : ContractibleSpace TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_contractible
-- comb-space: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) :=
    TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
-- comb-space: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
-- comb-space: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace :=
    TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
-- comb-space: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) :=
    TopologyByExample.PolishSpaces.combSpace_not_homogeneous
-- comb-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) :=
    TopologyByExample.CombSpace.not_locallyConnectedSpace
-- comb-space: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.metrizableSpace
-- comb-space: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) :=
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
example : Nonempty TopologyByExample.CombSpace :=
    inferInstance
-- compact-boolean-homeo-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point := inferInstance
-- compact-boolean-homeo-space: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.abelianHomeomorphismGroup
-- compact-boolean-homeo-space: compact = true
example : CompactSpace TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.compactSpace
-- compact-boolean-homeo-space: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point) :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.not_countableHomeomorphismGroup
-- compact-boolean-homeo-space: t2 = true
example : T2Space TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.t2Space
-- compact-boolean-homeo-space: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    TopologyByExample.Spaces.CompactBooleanHomeoSpace.torsionHomeomorphismGroup
-- Condition nonempty of compact-boolean-homeo-space
example : Nonempty TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    inferInstance
-- Condition nontrivial of compact-boolean-homeo-space
example : Nontrivial TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point :=
    inferInstance
-- countable-power-circle
noncomputable example : TopologicalSpace (ℕ → Circle) := inferInstance
-- Condition nonempty of countable-power-circle
example : Nonempty (ℕ → Circle) :=
    inferInstance
-- Condition nontrivial of countable-power-circle
example : Nontrivial (ℕ → Circle) :=
    TopologyByExample.GroupPowerCharts.torus_nontrivial
-- cross-fan
noncomputable example : TopologicalSpace TopologyByExample.CrossFan := inferInstance
-- cross-fan: cardinality-c = true
example : Cardinal.mk TopologyByExample.CrossFan = Cardinal.continuum :=
    TopologyByExample.CrossFan.cardinality
-- cross-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CrossFan.not_ccc
-- cross-fan: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.CrossFan.not_countablyCompactSpace
-- cross-fan: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.finiteRank
-- cross-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.instFrechetUrysohnSpace
-- cross-fan: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.instKCSquare
-- cross-fan: paracompact = true
example : ParacompactSpace TopologyByExample.CrossFan :=
    TopologyByExample.CrossFan.paracompactSpace
-- cross-fan: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.not_pseudocompactSpace
-- cross-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.scatteredSpace
-- cross-fan: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.semiregularSpace
-- cross-fan: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.CrossFan :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.sigmaCompactSpace
-- cross-fan: t2 = false
example : ¬(T2Space TopologyByExample.CrossFan) :=
    TopologyByExample.CrossFan.not_t2Space
-- cross-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CrossFan) :=
    TopologyByExample.MediumCluster1MainClosures.CrossFan.not_weaklyLocallyCompactSpace
-- deleted-sequence-of-intervals
noncomputable example : TopologicalSpace TopologyByExample.DeletedSequenceOfIntervals := inferInstance
-- deleted-sequence-of-intervals: baire = true
example : BaireSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.baireSpace
-- deleted-sequence-of-intervals: connected = true
example : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
-- deleted-sequence-of-intervals: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
-- deleted-sequence-of-intervals: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.CutMore.deletedIntervals
-- deleted-sequence-of-intervals: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_fixedPointProperty
-- deleted-sequence-of-intervals: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.deletedSequenceOfIntervals_hasCountableDispersionSet
-- deleted-sequence-of-intervals: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
-- deleted-sequence-of-intervals: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.LocalMore.intervals
-- deleted-sequence-of-intervals: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
-- deleted-sequence-of-intervals: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_pseudocompactSpace
-- deleted-sequence-of-intervals: second-countable = true
example : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
-- deleted-sequence-of-intervals: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.semiregularSpace
-- deleted-sequence-of-intervals: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
-- deleted-sequence-of-intervals: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.RadialMore.deletedIntervals
-- deleted-sequence-of-intervals: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.StronglyChoquetSpace.deletedSequence
-- deleted-sequence-of-intervals: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
-- deleted-sequence-of-intervals: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
-- Result deleted-sequence-of-intervals/euclidean-away-from-zero: Away from $0$ the topology agrees with the Euclidean topology
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
-- Result deleted-sequence-of-intervals/regular-open-neighbourhoods-of-zero: The sets $(-\delta, \delta) \setminus A$ are regular open
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
-- Condition nonempty of deleted-sequence-of-intervals
example : Nonempty TopologyByExample.DeletedSequenceOfIntervals :=
    inferInstance
-- deleted-tychonoff-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedTychonoffPlank := inferInstance
-- deleted-tychonoff-plank: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffPlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 1 of deleted-tychonoff-plank/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 2 of deleted-tychonoff-plank/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffPlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 1 of deleted-tychonoff-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffPlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- Case 2 of deleted-tychonoff-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedTychonoffPlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedTychonoffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedTychonoffPlank.not_countableChainCondition
-- deleted-tychonoff-plank: countable-extent = true
example : ∀ s : Set TopologyByExample.DeletedTychonoffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.DeletedTychonoffPlank.countableExtent
-- deleted-tychonoff-plank: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.countablyMetacompactSpace
-- deleted-tychonoff-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
-- deleted-tychonoff-plank: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.CozeroMore.deleted
-- deleted-tychonoff-plank: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_finiteRank
-- deleted-tychonoff-plank: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.LocalMore.tych
-- deleted-tychonoff-plank: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_meta
-- deleted-tychonoff-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_metacompactSpace
-- deleted-tychonoff-plank: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.pseudocompactSpace
-- deleted-tychonoff-plank: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_pseudonormal
-- deleted-tychonoff-plank: radial = true
example : TopologyByExample.RadialSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.OpenProblemSpaceProperties.deletedTychonoffPlank_radial
-- deleted-tychonoff-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.scatteredSpace
-- deleted-tychonoff-plank: sequential = false
example : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
-- deleted-tychonoff-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
-- deleted-tychonoff-plank: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_stronglyKC
-- deleted-tychonoff-plank: strongly-zero-dimensional = true
example : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.stronglyZeroDimensional
-- deleted-tychonoff-plank: submetacompact = false
example : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_submeta
-- deleted-tychonoff-plank: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
-- deleted-tychonoff-plank: weakly-lindelof = true
example : TopologyByExample.WeaklyLindelofSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.weaklyLindelof
-- deleted-tychonoff-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
-- deleted-tychonoff-plank: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.RadialMore.deletedT
-- deleted-tychonoff-plank: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_deletedTychonoffPlank.trans Cardinal.aleph_one_le_continuum)
-- deleted-tychonoff-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedTychonoffPlank) :=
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
example : Nonempty TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- Condition nontrivial of deleted-tychonoff-plank
example : Nontrivial TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- dense-open-rigid-cardinal-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.DenseTree.Y := inferInstance
-- dense-open-rigid-cardinal-tree: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_countablyTightSpace
-- dense-open-rigid-cardinal-tree: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_hasIsolatedPoint
-- dense-open-rigid-cardinal-tree: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_lindelofSpace
-- dense-open-rigid-cardinal-tree: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_soberSpace
-- dense-open-rigid-cardinal-tree: t1 = true
example : T1Space TopologyByExample.Spaces.DenseTree.Y :=
    inferInstance
-- dense-open-rigid-cardinal-tree: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.DenseTree.Y) :=
    TopologyByExample.Spaces.DenseTree.not_weightAtMostContinuum
-- descending-circles
noncomputable example : TopologicalSpace TopologyByExample.DescendingCircles.Point := inferInstance
-- descending-circles: compact = true
example : CompactSpace TopologyByExample.DescendingCircles.Point :=
    TopologyByExample.DescendingCircles.compact
-- descending-circles: countable = true
example : Countable TopologyByExample.DescendingCircles.Point :=
    inferInstance
-- descending-circles: lc = true
example : LocallyContractibleSpace (TopologyByExample.DescendingCircles.Point) :=
    TopologyByExample.DescendingCircles.lc
-- descending-circles: t0 = true
example : T0Space TopologyByExample.DescendingCircles.Point :=
    inferInstance
-- descending-circles: weakly-locally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.DescendingCircles.Point)) :=
    TopologyByExample.DescendingCircles.not_weak
-- Result descending-circles/retracts: A four-point circle in every neighbourhood of the limit point
noncomputable example := @TopologyByExample.DescendingCircles.circle_retract
assert_standard_axioms TopologyByExample.DescendingCircles.circle_retract
-- Condition nonempty of descending-circles
example : Nonempty TopologyByExample.DescendingCircles.Point :=
    inferInstance
-- Condition nontrivial of descending-circles
example : Nontrivial TopologyByExample.DescendingCircles.Point :=
    inferInstance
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
example : ¬(4 ≤ Cardinal.mk (TopologyByExample.OpenExtension Bool)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.option_three Cardinal.mk_bool)
-- excluded-point-countable: finite = true
example : Finite (TopologyByExample.OpenExtension Bool) :=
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
example : Cardinal.mk (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- excluded-point-uncountable: coherent = true
example : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_coherentSpace
-- excluded-point-uncountable: d-space = true
example : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
-- excluded-point-uncountable: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
    TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
-- Condition nontrivial of excluded-point-uncountable
example : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
    inferInstance
-- fedorchuk-cone-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-cone-partial-duplicate: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-cone-partial-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.compactSpace
-- fedorchuk-cone-partial-duplicate: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_completelyNormalSpace
-- fedorchuk-cone-partial-duplicate: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.preconnectedSpace
-- fedorchuk-cone-partial-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_ccc
-- fedorchuk-cone-partial-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.countablyTightSpace
-- fedorchuk-cone-partial-duplicate: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConePartialDuplicate_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-cone-partial-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukConePartialDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-cone-partial-duplicate: locally-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster3MainClosures.fedorchukConePartialDuplicate_not_locallyConnectedSpace required_pos_diamond
-- fedorchuk-cone-partial-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.t2Space
-- fedorchuk-cone-partial-duplicate: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.weightAtMostContinuum
-- Condition nonempty of fedorchuk-cone-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.nonempty
-- Condition nontrivial of fedorchuk-cone-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukConePartialDuplicate.nontrivial
-- fibre-line
noncomputable example : TopologicalSpace TopologyByExample.FibreLine.Space := inferInstance
-- fibre-line: gdelta-diagonal = false
example : ¬(IsGδ (Set.diagonal TopologyByExample.FibreLine.Space)) :=
    TopologyByExample.FibreLine.not_gdelta
-- fibre-line: semimetrizable = true
example : TopologyByExample.Develop.Semi TopologyByExample.FibreLine.Space :=
    inferInstance
-- fibre-line: sigma-locally-finite-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.FibreLine.Space) :=
    TopologyByExample.FibreLine.not_network
-- Result fibre-line/fibre-squares: Squares of fibres in neighbourhoods of the diagonal
noncomputable example := @TopologyByExample.FibreLine.almost_all_squares
assert_standard_axioms TopologyByExample.FibreLine.almost_all_squares
-- Result fibre-line/fibre-intersections: Intersections of a locally finite family with fibres
noncomputable example := @TopologyByExample.FibreLine.almost_all_finite
assert_standard_axioms TopologyByExample.FibreLine.almost_all_finite
-- Condition nonempty of fibre-line
example : Nonempty TopologyByExample.FibreLine.Space :=
    inferInstance
-- Condition nontrivial of fibre-line
example : Nontrivial TopologyByExample.FibreLine.Space :=
    inferInstance
-- fork-with-nondiscrete-tips
noncomputable example : TopologicalSpace TopologyByExample.ForkTips := inferInstance
-- fork-with-nondiscrete-tips: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: contractible = true
example : ContractibleSpace TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ForkTips), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ForkTips.not_ccc
-- fork-with-nondiscrete-tips: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.ForkTips :=
    inferInstance
-- fork-with-nondiscrete-tips: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ForkTips) :=
    TopologyByExample.ForkTips.not_locallyConnected
-- fork-with-nondiscrete-tips: p-space = true
example : TopologyByExample.PSpace TopologyByExample.ForkTips :=
    inferInstance
-- Condition nonempty of fork-with-nondiscrete-tips
example : Nonempty TopologyByExample.ForkTips :=
    ⟨TopologyByExample.ForkTips.centre⟩
-- franklin-rajagopalan-point
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanPoint := inferInstance
-- Case 1 of franklin-rajagopalan-point/cardinality-c: tower-number-continuum → cardinality-c = true
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk TopologyByExample.FranklinRajagopalanPoint = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.TowerCardinalityCases.point
-- Case 2 of franklin-rajagopalan-point/cardinality-c: ~tower-number-continuum → cardinality-c = false
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanPoint = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.TowerCardinalityCases.point
-- Case 1 of franklin-rajagopalan-point/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
example : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanPoint < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.TowerCardinalityCases.point
-- Case 2 of franklin-rajagopalan-point/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
example : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanPoint < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.TowerCardinalityCases.point
-- Case 1 of franklin-rajagopalan-point/countable-tightness: tower-number-aleph-one → countable-tightness = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_countablyTightSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-point/countable-tightness: ~tower-number-aleph-one → countable-tightness = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalanPoint)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_not_countablyTightSpace_of_towerNumber_ne
-- franklin-rajagopalan-point: regular = false
example : ¬(RegularSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.FranklinRajagopalanPoint.not_regularSpace
-- franklin-rajagopalan-point: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instScatteredSpace
-- franklin-rajagopalan-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.FranklinRajagopalanPoint.not_semiregularSpace
-- franklin-rajagopalan-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instSeparableSpace
-- franklin-rajagopalan-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.FranklinRajagopalanPoint) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_not_sequentialSpace
-- franklin-rajagopalan-point: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instSeqCompactSpace
-- franklin-rajagopalan-point: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.FranklinRajagopalanPoint :=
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
example : Nonempty TopologyByExample.FranklinRajagopalanPoint :=
    inferInstance
-- generic-luzin-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.GenericLuzinSpace := inferInstance
-- generic-luzin-set: cardinality-aleph-one = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.GenericLuzinSpace = Cardinal.aleph 1 :=
    (TopologyByExample.GenericLuzinSpace.cardinalityContinuum required_pos_ch).trans required_pos_ch
-- generic-luzin-set: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.GenericLuzinSpace = Cardinal.continuum :=
    TopologyByExample.GenericLuzinSpace.cardinalityContinuum required_pos_ch
-- generic-luzin-set: completely-metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
-- generic-luzin-set: metrizable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.metrizableSpace
-- generic-luzin-set: omega-rothberger = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.CoverGames.generic_luzin required_pos_ch
-- generic-luzin-set: second-category = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.secondCategory required_pos_ch
-- generic-luzin-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.secondCountableTopology
-- generic-luzin-set: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.GenericLuzinSpace) :=
    TopologyByExample.GenericLuzinSpace.not_sigmaCompactSpace required_pos_ch
-- generic-luzin-set: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.GenericLuzinSpace :=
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
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch
-- Condition nontrivial of generic-luzin-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.GenericLuzinSpace :=
    TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch
-- hart-modified-cocountable
noncomputable example : TopologicalSpace TopologyByExample.HartModifiedCocountable := inferInstance
-- hart-modified-cocountable: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_biconnectedSpace
-- hart-modified-cocountable: cardinality-c = true
example : Cardinal.mk TopologyByExample.HartModifiedCocountable = Cardinal.continuum :=
    TopologyByExample.HartModifiedCocountable.cardinalityContinuum
-- hart-modified-cocountable: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_tight
-- hart-modified-cocountable: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_countablyMetacompactSpace
-- hart-modified-cocountable: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_firstCountableTopology
-- hart-modified-cocountable: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.MediumCluster10.hartModifiedCocountable_not_hasCountableDispersionSet
-- hart-modified-cocountable: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.HartModifiedCocountable :=
    TopologyByExample.KCSquareAttachments.hart
-- hart-modified-cocountable: lindelof = true
example : LindelofSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_isMeagre_univ
-- hart-modified-cocountable: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_separableSpace
-- hart-modified-cocountable: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_seq_discrete
-- hart-modified-cocountable: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_sigmaCompactSpace
-- hart-modified-cocountable: strongly-kc = true
example : TopologyByExample.StronglyKCSpace TopologyByExample.HartModifiedCocountable :=
    TopologyByExample.HartModifiedCocountable.stronglyKC
-- hart-modified-cocountable: t1 = true
example : T1Space TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hart-modified-cocountable: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.HartModifiedCocountable) :=
    TopologyByExample.HartModifiedCocountable.not_weaklyLocallyCompactSpace
-- hart-modified-cocountable: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.HartModifiedCocountable :=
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
example : Nonempty TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- Condition nontrivial of hart-modified-cocountable
example : Nontrivial TopologyByExample.HartModifiedCocountable :=
    inferInstance
-- hewitt-star-indiscrete-loop
noncomputable example : TopologicalSpace TopologyByExample.HewittStarIndiscreteLoop := inferInstance
-- hewitt-star-indiscrete-loop: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.injectivelyPathConnectedSpace
-- hewitt-star-indiscrete-loop: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittStarIndiscreteLoop = Cardinal.continuum :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.cardinal_eq_continuum
-- hewitt-star-indiscrete-loop: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.coherentSpace
-- hewitt-star-indiscrete-loop: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittStarIndiscreteLoop), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_ccc
-- hewitt-star-indiscrete-loop: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.countablyMetacompactSpace
-- hewitt-star-indiscrete-loop: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_countablyParacompactSpace
-- hewitt-star-indiscrete-loop: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_frechetUrysohnSpace
-- hewitt-star-indiscrete-loop: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.hasClosedPoint
-- hewitt-star-indiscrete-loop: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_hasCountableDispersionSet
-- hewitt-star-indiscrete-loop: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.HewittStarIndiscreteLoop, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_limitPointCompact
-- hewitt-star-indiscrete-loop: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.HewittStarIndiscreteLoop.not_locallyInjectivelyPathConnectedSpace
-- hewitt-star-indiscrete-loop: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.locallyPathConnectedSpace
-- hewitt-star-indiscrete-loop: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarIndiscreteLoop) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_metacompactSpace
-- hewitt-star-indiscrete-loop: regular = true
example : RegularSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.regularSpace
-- hewitt-star-indiscrete-loop: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarIndiscreteLoop)) :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.not_secondCategory
-- hewitt-star-indiscrete-loop: sequential = true
example : SequentialSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.MediumCluster8MainClosures.HewittStarIndiscreteLoop.sequentialSpace
-- hewitt-star-indiscrete-loop: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarIndiscreteLoop :=
    TopologyByExample.HewittStarIndiscreteLoop.stronglyConnectedSpace
-- Condition nonempty of hewitt-star-indiscrete-loop
example : Nonempty TopologyByExample.HewittStarIndiscreteLoop :=
    inferInstance
-- Condition nontrivial of hewitt-star-indiscrete-loop
example : Nontrivial TopologyByExample.HewittStarIndiscreteLoop :=
    inferInstance
-- indiscrete-three-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) := inferInstance
-- indiscrete-three-closed-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤))) :=
    TopologyByExample.not_biconnectedSpace_closedExtension_indiscreteThree
-- indiscrete-three-closed-extension: at-least-four-points = true
example : 4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) :=
    by rw [TopologyByExample.Cardinals.Sizes.indiscreteThreeClosedExtension]
-- integer-broom
noncomputable example : TopologicalSpace TopologyByExample.IntegerBroom := inferInstance
-- integer-broom: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_biconnected
-- integer-broom: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.TailCleanup2MainClosures.integerBroom_coherentSpace
-- integer-broom: compact = true
example : CompactSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.compactSpace
-- integer-broom: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_completelyNormalSpace
-- integer-broom: countable = true
example : Countable TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.countable
-- integer-broom: first-countable = true
example : FirstCountableTopology TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.firstCountableTopology
-- integer-broom: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom :=
    TopologyByExample.CutMore.integerBroom
-- integer-broom: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.IntegerBroom :=
    TopologyByExample.HomeoGroups.openExtension_hfpp
-- integer-broom: locally-compact = true
example : LocallyCompactSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.TailCleanupMainClosures.integerBroom_locallyCompactSpace
-- integer-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_locallyConnectedSpace
-- integer-broom: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.NoetherianValues.broom
-- integer-broom: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) :=
    TopologyByExample.IntegerBroom.not_not_isMeagre_univ
-- integer-broom: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_semiregularSpace
-- integer-broom: t0 = true
example : T0Space TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.t0Space
-- integer-broom: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom :=
    TopologyByExample.IntegerBroom.ultraconnectedSpace
-- Condition nonempty of integer-broom
example : Nonempty TopologyByExample.IntegerBroom :=
    inferInstance
-- klein-bottle-cross-sphere
noncomputable example : TopologicalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := inferInstance
-- klein-bottle-cross-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
    TopologyByExample.KleinProducts.Sphere.eulerProduct
-- klein-bottle-cross-sphere: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.KleinProducts.Sphere.homology
-- klein-bottle-cross-sphere: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
    TopologyByExample.KleinProducts.Sphere.firstHomology
-- knaster-omega-one-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOneBouquet := inferInstance
-- knaster-omega-one-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterOmegaOneBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.omega_card
-- knaster-omega-one-bouquet: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.completelyNormalSpace
-- knaster-omega-one-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.omega_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterOmegaOneBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.omega_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.countablyMetacompactSpace
-- knaster-omega-one-bouquet: first-countable = true
example : FirstCountableTopology TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.first
-- knaster-omega-one-bouquet: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_fullyT4Space
-- knaster-omega-one-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.hasDispersionPoint
-- knaster-omega-one-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_metacompactSpace
-- knaster-omega-one-bouquet: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.CompactParacompactProfiles.knasterOmegaOneBouquet_not_paracompactSpace
-- knaster-omega-one-bouquet: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.KnasterOmegaOneBouquet.not_perfectlyNormalSpace
-- knaster-omega-one-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.secondCategory
-- knaster-omega-one-bouquet: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.KnasterOmegaOneBouquet) :=
    TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_seqCompactSpace
-- knaster-omega-one-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterOmegaOneBouquet :=
    TopologyByExample.KnasterOmegaOneBouquet.t2Space
-- Condition nonempty of knaster-omega-one-bouquet
example : Nonempty TopologyByExample.KnasterOmegaOneBouquet :=
    inferInstance
-- Condition nontrivial of knaster-omega-one-bouquet
example : Nontrivial TopologyByExample.KnasterOmegaOneBouquet :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) := inferInstance
-- large-rigid-tree-2-to-2-to-c: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.LargeRigidTree.realDoublePowerset_not_cardinality_le
-- large-rigid-tree-2-to-2-to-c: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: lindelof = false
example : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: perfectly-normal = true
example : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: radial = false
example : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ)))) :=
    TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: rigid = true
example : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set (Set ℝ)))
-- large-rigid-tree-2-to-2-to-c: submetrizable = true
example : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- large-rigid-tree-2-to-2-to-c: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-2-to-2-to-c
example : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ × Set (Set ℝ))) :=
    inferInstance
-- nested-interval-continuum
noncomputable example : TopologicalSpace TopologyByExample.NestedIntervalContinuum.Space := inferInstance
-- nested-interval-continuum: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.injectivelyPathConnectedSpace
-- nested-interval-continuum: artinian = true
example : TopologyByExample.ArtinianSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.artinian
-- nested-interval-continuum: countable = false
example : ¬(Countable TopologyByExample.NestedIntervalContinuum.Space) :=
    TopologyByExample.NestedIntervalContinuum.not_countable
-- nested-interval-continuum: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.NestedIntervalContinuum.Space :=
    TopologyByExample.NestedIntervalContinuum.locallyInjectivelyPathConnectedSpace
-- Result nested-interval-continuum/interval-description: The interval presentation
noncomputable example := @TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
assert_standard_axioms TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
-- omega-one-power-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) := inferInstance
-- omega-one-tail-kirch
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKirch := inferInstance
-- omega-one-tail-kirch: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_injectivelyPathConnectedSpace
-- omega-one-tail-kirch: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_biconnectedSpace
-- omega-one-tail-kirch: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKirch ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.card_at_most_2_to_c
-- Case 1 of omega-one-tail-kirch/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 1 of omega-one-tail-kirch/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirch < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKirch < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.cardinal_aleph_one
-- omega-one-tail-kirch: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.coherent
-- omega-one-tail-kirch: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_compactSpace
-- omega-one-tail-kirch: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_completelyNormalSpace
-- omega-one-tail-kirch: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-kirch: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.countablyCompactSpace
-- omega-one-tail-kirch: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_extremallyDisconnected
-- omega-one-tail-kirch: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-kirch: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.firstCountable
-- omega-one-tail-kirch: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-kirch: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-kirch: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-kirch: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_locallyCompact
-- omega-one-tail-kirch: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.locallyConnectedSpace
-- omega-one-tail-kirch: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_locallyPathConnectedSpace
-- omega-one-tail-kirch: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-kirch: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailKirch, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-kirch: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.OmegaOneTailKirch.not_scatteredSpace
-- omega-one-tail-kirch: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailKirch)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.not_secondCategory
-- omega-one-tail-kirch: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKirch) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-kirch: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailKirch.separable
-- omega-one-tail-kirch: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-kirch: t0 = true
example : T0Space TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.t0Space
-- omega-one-tail-kirch: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.ultraconnectedSpace
-- omega-one-tail-kirch: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-kirch: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKirch = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-kirch: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-kirch
example : Nonempty TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.nonempty
-- Condition nontrivial of omega-one-tail-kirch
example : Nontrivial TopologyByExample.OmegaOneTailKirch :=
    TopologyByExample.OmegaOneTailKirch.nontrivial
-- omega-times-omega-one-plus-infinity-point
noncomputable example : TopologicalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint := inferInstance
-- omega-times-omega-one-plus-infinity-point: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.embedsInWGroup
-- omega-times-omega-one-plus-infinity-point: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_firstCountableTopology
-- omega-times-omega-one-plus-infinity-point: gdelta-diagonal = true
example : IsGδ (Set.diagonal TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.isGδ_diagonal
-- omega-times-omega-one-plus-infinity-point: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.hereditarilyParacompactSpace
-- omega-times-omega-one-plus-infinity-point: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_locallyCompactSpace
-- omega-times-omega-one-plus-infinity-point: monotonically-normal = true
example : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.monotonicallyNormalSpace
-- omega-times-omega-one-plus-infinity-point: proximal = true
example : TopologyByExample.ProximalSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.proximalSpace
-- omega-times-omega-one-plus-infinity-point: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint) :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.not_separableSpace
-- omega-times-omega-one-plus-infinity-point: t2 = true
example : T2Space TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint.t2Space
-- Condition nonempty of omega-times-omega-one-plus-infinity-point
example : Nonempty TopologyByExample.SatSD.OmegaTimesOmegaOneInfinityPoint :=
    inferInstance
-- opc-discrete-naturals
noncomputable example : TopologicalSpace (OnePoint ℕ) := inferInstance
-- Condition nonempty of opc-discrete-naturals
example : Nonempty (OnePoint ℕ) :=
    inferInstance
-- peng-wu-group
noncomputable example : TopologicalSpace TopologyByExample.PengWu.Space := inferInstance
-- peng-wu-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.group
-- peng-wu-group: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.PengWu.Space = Cardinal.aleph 1 :=
    TopologyByExample.PengWu.cardinality
-- peng-wu-group: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.hereditary
-- peng-wu-group: omega-lindelof = false
example : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space) :=
    TopologyByExample.PengWu.not_omega
-- peng-wu-group: regular-hausdorff = true
example : RegularSpace TopologyByExample.PengWu.Space ∧ T2Space TopologyByExample.PengWu.Space :=
    TopologyByExample.PengWu.regular
-- peng-wu-group: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PengWu.Space) :=
    TopologyByExample.PengWu.not_separable
-- Condition nonempty of peng-wu-group
example : Nonempty TopologyByExample.PengWu.Space :=
    inferInstance
-- poincare-homology-sphere-minus-open-ball
noncomputable example : TopologicalSpace TopologyByExample.PoincareMinusBall.Space := inferInstance
-- poincare-homology-sphere-minus-open-ball: acyclic = true
example : TopologyByExample.AcyclicSpace TopologyByExample.PoincareMinusBall.Space :=
    TopologyByExample.PoincareMinusBall.acyclic
-- poincare-homology-sphere-minus-open-ball: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.PoincareMinusBall.Space :=
    TopologyByExample.PoincareMinusBall.finiteFundamentalGroup
-- poincare-homology-sphere-minus-open-ball: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.PoincareMinusBall.Space) :=
    TopologyByExample.PoincareMinusBall.not_simplyConnected
-- point-star-real-projective-plane
noncomputable example : TopologicalSpace (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane)) := inferInstance
-- Condition nonempty of point-star-real-projective-plane
example : Nonempty (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane)) :=
    inferInstance
-- Condition nontrivial of point-star-real-projective-plane
example : Nontrivial (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane)) :=
    inferInstance
-- pseudocircle-cofinite-extension
noncomputable example : TopologicalSpace (TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) := inferInstance
-- pseudocircle-cofinite-extension: countably-infinite = true
example : Cardinal.mk (TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = Cardinal.aleph0 :=
    TopologyByExample.EulerComponents.countablyInfinite
-- pseudocircle-cofinite-extension: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
    TopologyByExample.EulerComponents.eulerZero
-- Condition nonempty of pseudocircle-cofinite-extension
example : Nonempty (TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
    inferInstance
-- Condition nontrivial of pseudocircle-cofinite-extension
example : Nontrivial (TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
    inferInstance
-- punctured-large-rigid-dyadic-continuum
noncomputable example : TopologicalSpace TopologyByExample.RigidCubeQuotient.Puncture.X := inferInstance
-- punctured-large-rigid-dyadic-continuum: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.injectivelyPathConnectedSpace
-- punctured-large-rigid-dyadic-continuum: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.containsBetaNat
-- punctured-large-rigid-dyadic-continuum: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_countablyMetacompactSpace
-- punctured-large-rigid-dyadic-continuum: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.RigidCubeQuotient.Puncture.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_limitPointCompact
-- punctured-large-rigid-dyadic-continuum: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.locallyInjectivelyPathConnectedSpace
-- punctured-large-rigid-dyadic-continuum: locally-compact = true
example : LocallyCompactSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.locallyCompactSpace
-- punctured-large-rigid-dyadic-continuum: normal = false
example : ¬(NormalSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_normalSpace
-- punctured-large-rigid-dyadic-continuum: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidCubeQuotient.Puncture.X :=
    TopologyByExample.RigidCubeQuotient.Puncture.rigidSpace
-- punctured-large-rigid-dyadic-continuum: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RigidCubeQuotient.Puncture.X) :=
    TopologyByExample.RigidCubeQuotient.Puncture.not_separableSpace
-- punctured-large-rigid-dyadic-continuum: t2 = true
example : T2Space TopologyByExample.RigidCubeQuotient.Puncture.X :=
    inferInstance
-- rational-tangent-disc
noncomputable example : TopologicalSpace TopologyByExample.RationalTangentDisc := inferInstance
-- rational-tangent-disc: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
-- rational-tangent-disc: contractible = true
example : ContractibleSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_contractible
-- rational-tangent-disc: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
-- rational-tangent-disc: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
-- rational-tangent-disc: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
-- rational-tangent-disc: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.RationalTangentDisc :=
    TopologyByExample.EuclideanEmbeddable.rationalTangent
-- rational-tangent-disc: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
-- rational-tangent-disc: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
-- rational-tangent-disc: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
-- rational-tangent-disc: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
-- rational-tangent-disc: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.CutMore.rationalDisc
-- rational-tangent-disc: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
-- rational-tangent-disc: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.locallyInjectivelyPathConnectedSpace
-- rational-tangent-disc: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
-- rational-tangent-disc: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
-- rational-tangent-disc: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
-- rational-tangent-disc: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
-- Result rational-tangent-disc/dense-subspace: A dense subspace of the Niemytzki plane
noncomputable example := @TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
assert_standard_axioms TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
-- Condition nonempty of rational-tangent-disc
example : Nonempty TopologyByExample.RationalTangentDisc :=
    inferInstance
-- real-line-plus-point
noncomputable example : TopologicalSpace (ℝ ⊕ Unit) := inferInstance
-- rigid-nowhere-locally-compact-polish
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := inferInstance
-- rigid-nowhere-locally-compact-polish: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
-- rigid-nowhere-locally-compact-polish: connected = false
example : ¬(PreconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_preconnectedSpace
-- rigid-nowhere-locally-compact-polish: discrete = false
example : ¬(DiscreteTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology
-- rigid-nowhere-locally-compact-polish: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_hasCountableDispersionSet
-- rigid-nowhere-locally-compact-polish: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_locallyConnectedSpace
-- rigid-nowhere-locally-compact-polish: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
-- rigid-nowhere-locally-compact-polish: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
-- rigid-nowhere-locally-compact-polish: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
-- rigid-nowhere-locally-compact-polish: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
    TopologyByExample.MediumCluster10.rigidNowhereLocallyCompactPolish_not_totallyPathDisconnectedSpace
-- Condition nonempty of rigid-nowhere-locally-compact-polish
example : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
    by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
-- rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.RP3Stick := inferInstance
-- rp3-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_abelianFundamentalGroup
-- rp3-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_aspherical
-- rp3-stick: compact = true
example : CompactSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_compactSpace
-- rp3-stick: connected = true
example : PreconnectedSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_preconnectedSpace
-- rp3-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_cwComplexSpace
-- rp3-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_dimAtMostOne
-- rp3-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_eulerCharacteristicZero
-- rp3-stick: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_finiteFundamentalGroup
-- rp3-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_finitelyManyOrbits
-- rp3-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_fixedPointProperty
-- rp3-stick: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_admitsHSpaceStructure
-- rp3-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick :=
    TopologyByExample.rp3Stick_homeomorphismFixedPointProperty
-- rp3-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_homogeneous
-- rp3-stick: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_simplyConnected
-- rp3-stick: subsingleton = false
example : ¬(Subsingleton TopologyByExample.RP3Stick) :=
    TopologyByExample.rp3Stick_not_subsingleton
-- Condition nonempty of rp3-stick
example : Nonempty TopologyByExample.RP3Stick :=
    inferInstance
-- scott-power-set-omega-one
noncomputable example : TopologicalSpace TopologyByExample.ScottPowerSetOmegaOne := inferInstance
-- scott-power-set-omega-one: b-space = true
example : TopologyByExample.BSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: compact = true
example : CompactSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: connected = true
example : PreconnectedSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: d-space = true
example : TopologyByExample.DSpace TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.ScottPowerSetOmegaOne) :=
    TopologyByExample.ScottPowerSetOmegaOne.not_radialSpace
-- scott-power-set-omega-one: t0 = true
example : T0Space TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- scott-power-set-omega-one: t1 = false
example : ¬(T1Space TopologyByExample.ScottPowerSetOmegaOne) :=
    TopologyByExample.ScottPowerSetOmegaOne.not_t1Space
-- Condition nonempty of scott-power-set-omega-one
example : Nonempty TopologyByExample.ScottPowerSetOmegaOne :=
    inferInstance
-- sierpinski-cube
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiCube := inferInstance
-- sierpinski-cube: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) :=
    TopologyByExample.SierpinskiCube.not_abelian
-- sierpinski-cube: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.SierpinskiCube) :=
    TopologyByExample.MediumCluster1MainClosures.SierpinskiCube.not_completelyNormalSpace
-- sierpinski-cube: connected = true
example : PreconnectedSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.preconnectedSpace
-- sierpinski-cube: finite = true
example : Finite TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.finite
-- sierpinski-cube: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.hfpp
-- sierpinski-cube: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.preirreducibleSpace
-- sierpinski-cube: t0 = true
example : T0Space TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.t0Space
-- sierpinski-cube: t1 = false
example : ¬(T1Space TopologyByExample.SierpinskiCube) :=
    TopologyByExample.SierpinskiCube.not_t1Space
-- sierpinski-cube: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.SierpinskiCube :=
    TopologyByExample.SierpinskiCube.ultraconnectedSpace
-- sierpinski-cube: at-least-four-points = true
example : 4 ≤ Cardinal.mk TopologyByExample.SierpinskiCube :=
    by rw [TopologyByExample.Cardinals.Sizes.sierpinskiCube]; norm_num
-- Condition nonempty of sierpinski-cube
example : Nonempty TopologyByExample.SierpinskiCube :=
    inferInstance
-- Condition nontrivial of sierpinski-cube
example : Nontrivial TopologyByExample.SierpinskiCube :=
    inferInstance
-- sorgenfrey-line
noncomputable example : TopologicalSpace TopologyByExample.SorgenfreyLine := inferInstance
-- sorgenfrey-line: baire = true
example : BaireSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.baireSpace
-- sorgenfrey-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.SorgenfreyLine = Cardinal.continuum :=
    Cardinal.mk_real
-- sorgenfrey-line: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instCompletelyNormalSpace
-- sorgenfrey-line: countable-network = false
example : ¬(TopologyByExample.CountableNetwork TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_countableNetwork
-- sorgenfrey-line: first-countable = true
example : FirstCountableTopology TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instFirstCountableTopology
-- sorgenfrey-line: go-space = true
example : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.generalizedOrdered
-- sorgenfrey-line: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instHereditarilyLindelofSpace
-- sorgenfrey-line: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
-- sorgenfrey-line: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.homogeneousSpace
-- sorgenfrey-line: lindelof = true
example : LindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instLindelofSpace
-- sorgenfrey-line: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.SorgenfreyLine, @OrderTopology TopologyByExample.SorgenfreyLine _ o.toPreorder) :=
    TopologyByExample.SatV1.sorgenfreyLine_not_linearlyOrderable
-- sorgenfrey-line: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.MengerMore.sorgenfrey
-- sorgenfrey-line: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
-- sorgenfrey-line: omega-lindelof = false
example : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.MengerMore.sorgenfrey_omega
-- sorgenfrey-line: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_secondCountableTopology
-- sorgenfrey-line: semimetrizable = false
example : ¬(TopologyByExample.Develop.Semi TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.Develop.sorgenfrey
-- sorgenfrey-line: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.separableCompression
-- sorgenfrey-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instSeparableSpace
-- sorgenfrey-line: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
-- sorgenfrey-line: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.StronglyChoquetSpace.sorgenfrey
-- sorgenfrey-line: t2 = true
example : T2Space TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instT2Space
-- sorgenfrey-line: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
-- sorgenfrey-line: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.SorgenfreyLine :=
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
example : Nonempty TopologyByExample.SorgenfreyLine :=
    inferInstance
-- Condition nontrivial of sorgenfrey-line
example : Nontrivial TopologyByExample.SorgenfreyLine :=
    inferInstance
-- sparse-gap-grid
noncomputable example : TopologicalSpace TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
-- sparse-gap-grid: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.abelian
-- sparse-gap-grid: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_biconnectedSpace
-- sparse-gap-grid: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_coherentSpace
-- sparse-gap-grid: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.compactOpen
-- sparse-gap-grid: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Spaces.SparseGapGrid.not_compact
-- sparse-gap-grid: countable = true
example : Countable TopologyByExample.Spaces.SparseGapGrid.X :=
    inferInstance
-- sparse-gap-grid: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_firstCountableTopology
-- sparse-gap-grid: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_frechetUrysohnSpace
-- sparse-gap-grid: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.homogeneous
-- sparse-gap-grid: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X :=
    TopologyByExample.Spaces.SparseGapGrid.hyperconnected
-- sparse-gap-grid: t1 = true
example : T1Space TopologyByExample.Spaces.SparseGapGrid.X :=
    inferInstance
-- sparse-gap-grid: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Spaces.SparseGapGrid.not_torsion
-- sparse-gap-grid: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.MultipleLimits.grid
-- sparse-gap-grid: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.SparseGapGrid.X) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sparseGapGrid_not_weaklyLocallyCompactSpace
-- sparse-gap-grid: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight TopologyByExample.Spaces.SparseGapGrid.X) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.sparse_piWeight))
-- special-luzin-square
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.SpecialLuzinSpace × TopologyByExample.SpecialLuzinSpace) := inferInstance
-- special-luzin-square: menger = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.SpecialLuzinSpace × TopologyByExample.SpecialLuzinSpace)) :=
    TopologyByExample.ForbiddenTriples.special_luzin_square_not_menger required_pos_ch
-- sphere-cross-rp3
noncomputable example : TopologicalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
-- sphere-cross-rp3: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.eulerProduct
-- star-five-sheet-presentation
noncomputable example : TopologicalSpace (TopologyByExample.PointStar (TopologyByExample.Presentation.Five.Space)) := inferInstance
-- Condition nonempty of star-five-sheet-presentation
example : Nonempty (TopologyByExample.PointStar (TopologyByExample.Presentation.Five.Space)) :=
    inferInstance
-- stationary-staircase
noncomputable example : TopologicalSpace TopologyByExample.StationaryStaircase := inferInstance
-- stationary-staircase: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.aleph 1 :=
    TopologyByExample.StationaryStaircase.mk_eq_aleph_one
-- Case 1 of stationary-staircase/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.StationaryStaircase.mk_eq_aleph_one
-- Case 2 of stationary-staircase/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum) :=
    TopologyByExample.StationaryStaircase.mk_lt_continuum
-- stationary-staircase: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryStaircase) :=
    TopologyByExample.StationaryStaircase.not_countablyMetacompactSpace
-- stationary-staircase: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StationaryStaircase :=
    inferInstance
-- Condition nonempty of stationary-staircase
example : Nonempty TopologyByExample.StationaryStaircase :=
    by nonempty_of_literal (TopologyByExample.StationaryStaircase.not_countablyMetacompactSpace)
-- stone-cech-uncountable
noncomputable example : TopologicalSpace TopologyByExample.StoneCechUncountable.Space := inferInstance
-- stone-cech-uncountable: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC
-- stone-cech-uncountable: compact = true
example : CompactSpace TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.compactSpace
-- stone-cech-uncountable: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechUncountable.not_countableChainCondition
-- stone-cech-uncountable: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechUncountable.Space) :=
    TopologyByExample.StoneCechUncountable.not_piCharacter
-- stone-cech-uncountable: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.extremallyDisconnected
-- stone-cech-uncountable: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechUncountable.Space) :=
    TopologyByExample.HomeoGroups.ultrafilter_not_homeomorphismFixedPointProperty
-- stone-cech-uncountable: t2 = true
example : T2Space TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.t2Space
-- stone-cech-uncountable: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) :=
    TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
-- stone-cech-uncountable: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.beta_real_piWeight)
-- stone-cech-uncountable: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.StoneCechUncountable.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_real_spread))
-- stone-cech-uncountable: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_real_tightness))
-- Condition nonempty of stone-cech-uncountable
example : Nonempty TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.nonempty
-- Condition nontrivial of stone-cech-uncountable
example : Nontrivial TopologyByExample.StoneCechUncountable.Space :=
    TopologyByExample.StoneCechUncountable.nontrivial
-- sum-of-euclidean-spaces
noncomputable example : TopologicalSpace TopologyByExample.SumOfEuclideanSpaces.Space := inferInstance
-- sum-of-euclidean-spaces: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SumOfEuclideanSpaces.Space) :=
    TopologyByExample.SumOfEuclideanSpaces.not_finitelyManyOrbitsSpace
-- sum-of-euclidean-spaces: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SumOfEuclideanSpaces.Space :=
    TopologyByExample.SumOfEuclideanSpaces.stronglyLocallyHomogeneousSpace
-- Condition nonempty of sum-of-euclidean-spaces
example : Nonempty TopologyByExample.SumOfEuclideanSpaces.Space :=
    inferInstance
-- Condition nontrivial of sum-of-euclidean-spaces
example : Nontrivial TopologyByExample.SumOfEuclideanSpaces.Space :=
    inferInstance
-- suspended-projective-plane
noncomputable example : TopologicalSpace TopologyByExample.SuspendedPlane := inferInstance
-- suspended-projective-plane: compact = true
example : CompactSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.compact
-- suspended-projective-plane: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.cwComplexSpace
-- suspended-projective-plane: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.orbits
-- suspended-projective-plane: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane) :=
    TopologyByExample.SuspendedPlane.nonhomogeneous
-- suspended-projective-plane: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.rational
-- suspended-projective-plane: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.simply
-- suspended-projective-plane: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane) :=
    TopologyByExample.SuspendedPlane.torsion
-- Condition nonempty of suspended-projective-plane
example : Nonempty TopologyByExample.SuspendedPlane :=
    TopologyByExample.SuspendedPlane.nonempty
-- suspended-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WSuspendedPlane := inferInstance
-- suspended-projective-plane-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.compact
-- suspended-projective-plane-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.cw
-- suspended-projective-plane-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane) :=
    TopologyByExample.Wild.WSuspendedPlane.orbits
-- suspended-projective-plane-oscillating-wedge: rationally-acyclic = true
example : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.rational
-- suspended-projective-plane-oscillating-wedge: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.simply
-- suspended-projective-plane-oscillating-wedge: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane) :=
    TopologyByExample.Wild.WSuspendedPlane.torsion
-- Condition nonempty of suspended-projective-plane-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WSuspendedPlane :=
    TopologyByExample.Wild.WSuspendedPlane.nonempty
-- two-ended-quadrant
noncomputable example : TopologicalSpace TopologyByExample.TwoEndedQuadrant := inferInstance
-- two-ended-quadrant: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.TwoEndedQuadrant) :=
    TopologyByExample.TwoEndedQuadrant.not_closedRetracts
-- two-ended-quadrant: contractible = true
example : ContractibleSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.contractibleSpace
-- two-ended-quadrant: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.embeddedArcConnected
-- two-ended-quadrant: first-countable = true
example : FirstCountableTopology TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.firstCountableTopology
-- two-ended-quadrant: locally-hausdorff = true
example : TopologyByExample.LocallyHausdorffSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.locallyHausdorffSpace
-- two-ended-quadrant: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.semiregularSpace
-- two-ended-quadrant: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.soberSpace
-- two-ended-quadrant: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TwoEndedQuadrant) :=
    TopologyByExample.TwoEndedQuadrant.not_uniqueSequentialLimitsSpace
-- Condition nonempty of two-ended-quadrant
example : Nonempty TopologyByExample.TwoEndedQuadrant :=
    inferInstance
-- tychonoff-plank
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- tychonoff-plank: alpha-1 = true
example : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.Alpha.tychonoff
-- tychonoff-plank: completely-normal = false
example : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.TychonoffPlank.not_completelyNormalSpace
-- tychonoff-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.CompactHausdorff.tychonoffPlank_not_countablyTight
-- tychonoff-plank: pseudoradial = true
example : TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.RadialMore.tych
-- tychonoff-plank: radial = false
example : ¬(TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.CompactHausdorff.tychonoffPlank_not_radial
-- tychonoff-plank: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tychonoffPlank.trans Cardinal.aleph_one_le_continuum)
-- tychonoff-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_tychonoffPlank))
-- Result tychonoff-plank/deleted-plank-not-normal: The deleted plank is an open subspace that is not normal
noncomputable example := @TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
-- Result tychonoff-plank/ordinal-product: The plank is the product of the ordinal spaces $\omega_1 + 1$ and $\omega + 1$
noncomputable example := @TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
assert_standard_axioms TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
-- Condition nonempty of tychonoff-plank
example : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
-- Condition nontrivial of tychonoff-plank
example : Nontrivial (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    by have : Nonempty (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩⟩; infer_instance
-- uncountable-johnstone-dcpo
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
-- uncountable-johnstone-dcpo: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_injectivelyPathConnected
-- uncountable-johnstone-dcpo: baire = true
example : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
-- uncountable-johnstone-dcpo: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_cardLeTwoPowC
-- Case 1 of uncountable-johnstone-dcpo/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 2 of uncountable-johnstone-dcpo/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 1 of uncountable-johnstone-dcpo/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- Case 2 of uncountable-johnstone-dcpo/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.uncountableJohnstoneDcpo_cardinality
-- uncountable-johnstone-dcpo: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
-- uncountable-johnstone-dcpo: compact = false
example : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
-- uncountable-johnstone-dcpo: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_countablyTight
-- uncountable-johnstone-dcpo: countable = false
example : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
-- uncountable-johnstone-dcpo: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_hasCountableDispersionSet
-- uncountable-johnstone-dcpo: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.preirreducibleSpace
-- uncountable-johnstone-dcpo: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_limitPointCompact
-- uncountable-johnstone-dcpo: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_lindelof
-- uncountable-johnstone-dcpo: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_locallyInjectivelyPathConnected
-- uncountable-johnstone-dcpo: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_locallyPathConnected
-- uncountable-johnstone-dcpo: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
-- uncountable-johnstone-dcpo: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_separable
-- uncountable-johnstone-dcpo: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
-- uncountable-johnstone-dcpo: t0 = true
example : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
-- uncountable-johnstone-dcpo: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
    TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_not_wlc
-- uncountable-johnstone-dcpo: well-filtered = true
example : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
-- Condition nonempty of uncountable-johnstone-dcpo
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
    inferInstance
-- van-mill-pol-baire-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace := inferInstance
-- van-mill-pol-baire-space: baire = true
example : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_baire
-- van-mill-pol-baire-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.vanMillPolBaireSpace_cardinalityContinuum
-- van-mill-pol-baire-space: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    TopologyByExample.BasicSeparation.vanMillPol_not_completelyMetrizable
-- van-mill-pol-baire-space: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.BasicSeparation.vanMillPol_metrizable
-- van-mill-pol-baire-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    TopologyByExample.BasicSeparation.vanMillPol_not_separable
-- van-mill-pol-baire-space: subsingleton = false
example : ¬(Subsingleton TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) :=
    by intro h; apply TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire; infer_instance
-- van-mill-pol-baire-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    TopologyByExample.BasicSeparation.vanMillPol_zeroDimensional
-- Condition nonempty of van-mill-pol-baire-space
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    by have h : Nontrivial TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace := by { by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance }; exact h.to_nonempty
-- Condition nontrivial of van-mill-pol-baire-space
example : Nontrivial TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace :=
    by by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces05
