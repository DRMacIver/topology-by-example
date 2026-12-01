/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.ArithmeticProgression
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DeletedDiscs
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LeftRayOmegaPlusOne
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.MinimalHausdorffIdentification
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NestedIntervalContinuum
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Spaces.NonUrysohnMinimal
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenLongRaySigmaBasis
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.ScottArensSquare
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SimplifiedArensSquare
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Spaces.WheelDetachedSpokes
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.AlexandroffMetacompact
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.ArithmeticProgressionBiconnected
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.ChainFullNormality
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosuresMeet
public import TopologyByExample.Theorems.CocountablePointMetacompact
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollapseQuotient
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.ConnectedCardinality
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableComplementExtensionBiconnected
public import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableT1Metacompact
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedProduct
public import TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
public import TopologyByExample.Theorems.DeletedTychonoffMetacompact
public import TopologyByExample.Theorems.DensePointMetacompact
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionCriteria
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.DoubledCircleArcs
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.EarringArcs
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtremallyDisconnectedDense
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HyperconnectedMetacompact
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
public import TopologyByExample.Theorems.IrrationalSlopeBiconnected
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LexicographicSum
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NyikosPower
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.OnePointDispersion
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenFamilyMetacompact
public import TopologyByExample.Theorems.OpenLongRayMetacompact
public import TopologyByExample.Theorems.OpenPartCompactMetacompact
public import TopologyByExample.Theorems.OpenPartMetacompact
public import TopologyByExample.Theorems.OrdConnectedCofinal
public import TopologyByExample.Theorems.OrderEndpoints
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.OriginsMetacompact
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.PerfectMetacompact
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PlaneBaire
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.PointedIrrationalMetacompact
public import TopologyByExample.Theorems.PrimeIdealBiconnected
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.RadialMetricArcs
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.RealRayArcs
public import TopologyByExample.Theorems.RegularSigmaBasis
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RightOrderLeftRay
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
public import TopologyByExample.Theorems.SecondCountable
public import TopologyByExample.Theorems.SeparatedSets
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.SigmaBasisProduct
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumLocalArcs
public import TopologyByExample.Theorems.TangentDiscArcs
public import TopologyByExample.Theorems.ThomasMetacompact
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedDispersion
public import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
public import TopologyByExample.Theorems.WellOrder
public import TopologyByExample.Theorems.WithTopology
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of the canonical content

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

universe u v

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.ContentCheck

/-! ## Mathlib declarations cited by the content -/

assert_decl BaireSpace "class" Mathlib.Topology.Defs.Basic
assert_decl CompactSpace "class" Mathlib.Topology.Defs.Filter
assert_decl CompletelyNormalSpace "class" Mathlib.Topology.Separation.Regular
assert_decl CompletelyNormalSpace.toNormalSpace "instance" Mathlib.Topology.Separation.Regular
assert_decl CompletelyRegularSpace "class" Mathlib.Topology.Separation.CompletelyRegular
assert_decl CompletelyRegularSpace.instRegularSpace "instance" Mathlib.Topology.Separation.CompletelyRegular
assert_decl Countable "class" Mathlib.Basic.Countable.Defs
assert_decl Countable.LindelofSpace "instance" Mathlib.Topology.Compactness.Lindelof
assert_decl CountablyCompactSpace "class" Mathlib.Topology.Compactness.CountablyCompact
assert_decl DiscreteTopology "class" Mathlib.Topology.Order
assert_decl ExtremallyDisconnected "class" Mathlib.Topology.ExtremallyDisconnected
assert_decl FirstCountableTopology "class" Mathlib.Topology.Bases
assert_decl HereditarilyLindelofSpace "class" Mathlib.Topology.Compactness.Lindelof
assert_decl IsMeagre "def" Mathlib.Topology.GDelta.Basic
assert_decl LindelofSpace "class" Mathlib.Topology.Compactness.Lindelof
assert_decl LocallyCompactSpace "class" Mathlib.Topology.Defs.Filter
assert_decl LocallyConnectedSpace "class" Mathlib.Topology.Connected.LocallyConnected
assert_decl LocallyPathConnectedSpace "class" Mathlib.Topology.Connected.LocallyPathConnected
assert_decl NormalSpace "class" Mathlib.Topology.Separation.Regular
assert_decl NormalSpace.instCompletelyRegularSpace "instance" Mathlib.Topology.Separation.CompletelyRegular
assert_decl NormalSpace.of_compactSpace_r1Space "instance" Mathlib.Topology.Separation.Regular
assert_decl NormalSpace.of_regularSpace_lindelofSpace "instance" Mathlib.Topology.Separation.Regular
assert_decl ParacompactSpace "class" Mathlib.Topology.Compactness.Paracompact
assert_decl PerfectlyNormalSpace "class" Mathlib.Topology.Separation.GDelta
assert_decl PerfectlyNormalSpace.toCompletelyNormalSpace "instance" Mathlib.Topology.Separation.GDelta
assert_decl PreconnectedSpace "class" Mathlib.Topology.Connected.Basic
assert_decl PreirreducibleSpace "class" Mathlib.Topology.Irreducible
assert_decl R0Space "class" Mathlib.Topology.Separation.Basic
assert_decl RegularSpace "class" Mathlib.Topology.Separation.Regular
assert_decl SecondCountableTopology "class" Mathlib.Topology.Bases
assert_decl SecondCountableTopology.toHereditarilyLindelof "instance" Mathlib.Topology.Compactness.Lindelof
assert_decl SeqCompactSpace "class" Mathlib.Topology.Defs.Sequences
assert_decl SigmaCompactSpace "class" Mathlib.Topology.Compactness.SigmaCompact
assert_decl T0Space "class" Mathlib.Topology.Separation.Basic
assert_decl T1Space "class" Mathlib.Topology.Separation.Basic
assert_decl T1Space.t0Space "instance" Mathlib.Topology.Separation.Basic
assert_decl T25Space "class" Mathlib.Topology.Separation.Regular
assert_decl T25Space.t2Space "instance" Mathlib.Topology.Separation.Regular
assert_decl T2Space "class" Mathlib.Topology.Separation.Hausdorff
assert_decl T2Space.t1Space "instance" Mathlib.Topology.Separation.Hausdorff
assert_decl TopologicalSpace.Countable.to_separableSpace "instance" Mathlib.Topology.Bases
assert_decl TopologicalSpace.DiscreteTopology.metrizableSpace "instance" Mathlib.Topology.Metrizable.Basic
assert_decl TopologicalSpace.IsCompletelyMetrizableSpace "class" Mathlib.Topology.Metrizable.CompletelyMetrizable
assert_decl TopologicalSpace.MetrizableSpace "class" Mathlib.Topology.Metrizable.Basic
assert_decl TopologicalSpace.PseudoMetrizableSpace.firstCountableTopology "instance" Mathlib.Topology.Metrizable.Basic
assert_decl TopologicalSpace.SecondCountableTopology.to_firstCountableTopology "instance" Mathlib.Topology.Bases
assert_decl TopologicalSpace.SecondCountableTopology.to_separableSpace "instance" Mathlib.Topology.Bases
assert_decl TopologicalSpace.SeparableSpace "class" Mathlib.Topology.Bases
assert_decl TopologicalSpace.instSecondCountableTopologyOfLindelofSpaceOfPseudoMetrizableSpace "instance" Mathlib.Topology.Metrizable.Basic
assert_decl TopologicalSpace.t2Space_of_metrizableSpace "instance" Mathlib.Topology.Metrizable.Basic
assert_decl TotallyDisconnectedSpace "class" Mathlib.Topology.Connected.TotallyDisconnected
assert_decl TotallySeparatedSpace "class" Mathlib.Topology.Connected.TotallyDisconnected
assert_decl UniformSpace.secondCountable_of_separable "instance" Mathlib.Topology.UniformSpace.Cauchy
assert_decl WeaklyLocallyCompactSpace "class" Mathlib.Topology.Defs.Filter
assert_decl ZeroDimensionalSpace "abbrev" Mathlib.Topology.InductiveDimension.Classes

/-! ## Properties: each `lean` expression is a `Prop` about a space `X` -/

-- alexandrov
example (X : Type u) [TopologicalSpace X] : Prop :=
    AlexandrovDiscrete X
-- almost-discrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AlmostDiscreteSpace X
-- anticompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AnticompactSpace X
-- arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ArcConnectedSpace X
-- baire
example (X : Type u) [TopologicalSpace X] : Prop :=
    BaireSpace X
-- biconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BiconnectedSpace X
-- cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum
-- cardinality-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X = Cardinal.continuum
-- cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X < Cardinal.continuum
-- closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s
-- compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactSpace X
-- complete-linearly-orderable
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X
-- completely-metrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.IsCompletelyMetrizableSpace X
-- completely-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyNormalSpace X
-- completely-regular
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyRegularSpace X
-- connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    PreconnectedSpace X
-- countable-chain-condition
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable
-- countable-extent
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)
-- countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    Countable X
-- countably-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    CountablyCompactSpace X
-- countably-metacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablyMetacompactSpace X
-- countably-paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablyParacompactSpace X
-- discrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    DiscreteTopology X
-- extremally-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    ExtremallyDisconnected X
-- finite
example (X : Type u) [TopologicalSpace X] : Prop :=
    Finite X
-- first-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    FirstCountableTopology X
-- frechet-urysohn
example (X : Type u) [TopologicalSpace X] : Prop :=
    FrechetUrysohnSpace X
-- fully-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FullyT4Space X ∧ T1Space X
-- fully-t4
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FullyT4Space X
-- functionally-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FunctionallyHausdorffSpace X
-- has-dispersion-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasDispersionPoint X
-- has-isolated-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasIsolatedPoint X
-- hereditarily-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilyConnectedSpace X
-- hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    HereditarilyLindelofSpace X
-- hyperconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    PreirreducibleSpace X
-- indiscrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    IndiscreteTopology X
-- limit-point-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)
-- lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    LindelofSpace X
-- linearly-orderable
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ o : LinearOrder X, letI := o; OrderTopology X
-- locally-arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyArcConnectedSpace X
-- locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyCompactSpace X
-- locally-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyConnectedSpace X
-- locally-path-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyPathConnectedSpace X
-- locally-relatively-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyRelativelyCompactSpace X
-- metacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.MetacompactSpace X
-- metrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.MetrizableSpace X
-- normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    NormalSpace X
-- omega-bounded
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, s.Countable → IsCompact (closure s)
-- paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    ParacompactSpace X
-- path-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PathPreconnectedSpace X
-- perfectly-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    PerfectlyNormalSpace X
-- pseudocompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PseudocompactSpace X
-- r0
example (X : Type u) [TopologicalSpace X] : Prop :=
    R0Space X
-- regular
example (X : Type u) [TopologicalSpace X] : Prop :=
    RegularSpace X
-- scattered
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ScatteredSpace X
-- second-category
example (X : Type u) [TopologicalSpace X] : Prop :=
    ¬ IsMeagre (Set.univ : Set X)
-- second-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    SecondCountableTopology X
-- semiregular
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SemiregularSpace X
-- separable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.SeparableSpace X
-- sequential
example (X : Type u) [TopologicalSpace X] : Prop :=
    SequentialSpace X
-- sequentially-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    SeqCompactSpace X
-- sequentially-discrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SequentiallyDiscreteSpace X
-- sigma-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    SigmaCompactSpace X
-- sigma-locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X
-- sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SigmaLocallyFiniteBase X
-- strongly-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyConnectedSpace X
-- submetrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SubmetrizableSpace X
-- subsingleton
example (X : Type u) [TopologicalSpace X] : Prop :=
    Subsingleton X
-- t0
example (X : Type u) [TopologicalSpace X] : Prop :=
    T0Space X
-- t1
example (X : Type u) [TopologicalSpace X] : Prop :=
    T1Space X
-- t2
example (X : Type u) [TopologicalSpace X] : Prop :=
    T2Space X
-- totally-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TotallyDisconnectedSpace X
-- totally-path-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TotallyPathDisconnectedSpace X
-- totally-separated
example (X : Type u) [TopologicalSpace X] : Prop :=
    TotallySeparatedSpace X
-- ultraconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UltraconnectedSpace X
-- urysohn
example (X : Type u) [TopologicalSpace X] : Prop :=
    T25Space X
-- weakly-locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    WeaklyLocallyCompactSpace X
-- zero-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    ZeroDimensionalSpace X

/-! ## Properties invariant under homeomorphism: `X ≃ₜ Y → (P X ↔ P Y)` -/

-- alexandrov
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (AlexandrovDiscrete X) ↔ (AlexandrovDiscrete Y) :=
    TopologyByExample.Homeomorph.alexandrovDiscrete_iff e
-- almost-discrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AlmostDiscreteSpace X) ↔ (TopologyByExample.AlmostDiscreteSpace Y) :=
    TopologyByExample.Homeomorph.almostDiscreteSpace_iff e
-- anticompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AnticompactSpace X) ↔ (TopologyByExample.AnticompactSpace Y) :=
    TopologyByExample.Homeomorph.anticompactSpace_iff e
-- arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ArcConnectedSpace X) ↔ (TopologyByExample.ArcConnectedSpace Y) :=
    TopologyByExample.Homeomorph.arcConnectedSpace_iff e
-- baire
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (BaireSpace X) ↔ (BaireSpace Y) :=
    TopologyByExample.Homeomorph.baireSpace_iff e
-- biconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BiconnectedSpace X) ↔ (TopologyByExample.BiconnectedSpace Y) :=
    TopologyByExample.Homeomorph.biconnectedSpace_iff e
-- cardinality-at-most-2-to-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_iff e
-- cardinality-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X = Cardinal.continuum) ↔ (Cardinal.mk Y = Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_iff e
-- cardinality-less-than-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X < Cardinal.continuum) ↔ (Cardinal.mk Y < Cardinal.continuum) :=
    TopologyByExample.cardinalityLessThanContinuum_iff e
-- closed-discrete-continuum
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ↔ (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff e
-- compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactSpace X) ↔ (CompactSpace Y) :=
    TopologyByExample.Homeomorph.compactSpace_iff e
-- complete-linearly-orderable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) ↔ (∃ o : CompleteLinearOrder Y, letI := o; OrderTopology Y) :=
    TopologyByExample.Homeomorph.completeLinearlyOrderable_iff e
-- completely-metrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff e
-- completely-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X) ↔ (CompletelyNormalSpace Y) :=
    TopologyByExample.Homeomorph.completelyNormalSpace_iff e
-- completely-regular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X) ↔ (CompletelyRegularSpace Y) :=
    TopologyByExample.Homeomorph.completelyRegularSpace_iff e
-- connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PreconnectedSpace X) ↔ (PreconnectedSpace Y) :=
    TopologyByExample.Homeomorph.preconnectedSpace_iff e
-- countable-chain-condition
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Homeomorph.countableChainCondition_iff e
-- countable-extent
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Homeomorph.countableExtent_iff e
-- countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Countable X) ↔ (Countable Y) :=
    TopologyByExample.Homeomorph.countable_iff e
-- countably-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CountablyCompactSpace X) ↔ (CountablyCompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyCompactSpace_iff e
-- countably-metacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablyMetacompactSpace X) ↔ (TopologyByExample.CountablyMetacompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyMetacompactSpace_iff e
-- countably-paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablyParacompactSpace X) ↔ (TopologyByExample.CountablyParacompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyParacompactSpace_iff e
-- discrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (DiscreteTopology X) ↔ (DiscreteTopology Y) :=
    TopologyByExample.Homeomorph.discreteTopology_iff e
-- extremally-disconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ExtremallyDisconnected X) ↔ (ExtremallyDisconnected Y) :=
    TopologyByExample.Homeomorph.extremallyDisconnected_iff e
-- finite
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Finite X) ↔ (Finite Y) :=
    TopologyByExample.Homeomorph.finite_iff e
-- first-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (FirstCountableTopology X) ↔ (FirstCountableTopology Y) :=
    TopologyByExample.Homeomorph.firstCountableTopology_iff e
-- frechet-urysohn
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (FrechetUrysohnSpace X) ↔ (FrechetUrysohnSpace Y) :=
    TopologyByExample.Homeomorph.frechetUrysohnSpace_iff e
-- fully-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ↔ (TopologyByExample.FullyT4Space Y ∧ T1Space Y) :=
    TopologyByExample.Homeomorph.fullyNormalSpace_iff e
-- fully-t4
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FullyT4Space X) ↔ (TopologyByExample.FullyT4Space Y) :=
    TopologyByExample.Homeomorph.fullyT4Space_iff e
-- functionally-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FunctionallyHausdorffSpace X) ↔ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff e
-- has-dispersion-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasDispersionPoint X) ↔ (TopologyByExample.HasDispersionPoint Y) :=
    TopologyByExample.Homeomorph.hasDispersionPoint_iff e
-- has-isolated-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasIsolatedPoint X) ↔ (TopologyByExample.HasIsolatedPoint Y) :=
    TopologyByExample.Homeomorph.hasIsolatedPoint_iff e
-- hereditarily-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilyConnectedSpace X) ↔ (TopologyByExample.HereditarilyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff e
-- hereditarily-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (HereditarilyLindelofSpace X) ↔ (HereditarilyLindelofSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff e
-- hyperconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PreirreducibleSpace X) ↔ (PreirreducibleSpace Y) :=
    TopologyByExample.Homeomorph.preirreducibleSpace_iff e
-- indiscrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (IndiscreteTopology X) ↔ (IndiscreteTopology Y) :=
    TopologyByExample.Homeomorph.indiscreteTopology_iff e
-- limit-point-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set Y, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Homeomorph.limitPointCompact_iff e
-- lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LindelofSpace X) ↔ (LindelofSpace Y) :=
    TopologyByExample.Homeomorph.lindelofSpace_iff e
-- linearly-orderable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∃ o : LinearOrder X, letI := o; OrderTopology X) ↔ (∃ o : LinearOrder Y, letI := o; OrderTopology Y) :=
    TopologyByExample.Homeomorph.linearlyOrderable_iff e
-- locally-arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyArcConnectedSpace X) ↔ (TopologyByExample.LocallyArcConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff e
-- locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyCompactSpace X) ↔ (LocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.locallyCompactSpace_iff e
-- locally-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyConnectedSpace X) ↔ (LocallyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyConnectedSpace_iff e
-- locally-path-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyPathConnectedSpace X) ↔ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff e
-- locally-relatively-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyRelativelyCompactSpace X) ↔ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff e
-- metacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.MetacompactSpace X) ↔ (TopologyByExample.MetacompactSpace Y) :=
    TopologyByExample.Homeomorph.metacompactSpace_iff e
-- metrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.MetrizableSpace X) ↔ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.Homeomorph.metrizableSpace_iff e
-- normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (NormalSpace X) ↔ (NormalSpace Y) :=
    TopologyByExample.Homeomorph.normalSpace_iff e
-- omega-bounded
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ s : Set X, s.Countable → IsCompact (closure s)) ↔ (∀ s : Set Y, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.Homeomorph.omegaBounded_iff e
-- paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ParacompactSpace X) ↔ (ParacompactSpace Y) :=
    TopologyByExample.Homeomorph.paracompactSpace_iff e
-- path-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PathPreconnectedSpace X) ↔ (TopologyByExample.PathPreconnectedSpace Y) :=
    TopologyByExample.Homeomorph.pathPreconnectedSpace_iff e
-- perfectly-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X) ↔ (PerfectlyNormalSpace Y) :=
    TopologyByExample.Homeomorph.perfectlyNormalSpace_iff e
-- pseudocompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PseudocompactSpace X) ↔ (TopologyByExample.PseudocompactSpace Y) :=
    TopologyByExample.Homeomorph.pseudocompactSpace_iff e
-- r0
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (R0Space X) ↔ (R0Space Y) :=
    TopologyByExample.Homeomorph.r0Space_iff e
-- regular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (RegularSpace X) ↔ (RegularSpace Y) :=
    TopologyByExample.Homeomorph.regularSpace_iff e
-- scattered
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ScatteredSpace X) ↔ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.Homeomorph.scatteredSpace_iff e
-- second-category
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (¬ IsMeagre (Set.univ : Set X)) ↔ (¬ IsMeagre (Set.univ : Set Y)) :=
    TopologyByExample.Homeomorph.secondCategory_iff e
-- second-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SecondCountableTopology X) ↔ (SecondCountableTopology Y) :=
    TopologyByExample.Homeomorph.secondCountableTopology_iff e
-- semiregular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SemiregularSpace X) ↔ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.Homeomorph.semiregularSpace_iff e
-- separable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.SeparableSpace X) ↔ (TopologicalSpace.SeparableSpace Y) :=
    TopologyByExample.Homeomorph.separableSpace_iff e
-- sequential
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SequentialSpace X) ↔ (SequentialSpace Y) :=
    TopologyByExample.Homeomorph.sequentialSpace_iff e
-- sequentially-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SeqCompactSpace X) ↔ (SeqCompactSpace Y) :=
    TopologyByExample.Homeomorph.seqCompactSpace_iff e
-- sequentially-discrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SequentiallyDiscreteSpace X) ↔ (TopologyByExample.SequentiallyDiscreteSpace Y) :=
    TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff e
-- sigma-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SigmaCompactSpace X) ↔ (SigmaCompactSpace Y) :=
    TopologyByExample.Homeomorph.sigmaCompactSpace_iff e
-- sigma-locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↔ (SigmaCompactSpace Y ∧ WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.sigmaLocallyCompact_iff e
-- sigma-locally-finite-base
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SigmaLocallyFiniteBase X) ↔ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
    TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff e
-- strongly-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyConnectedSpace X) ↔ (TopologyByExample.StronglyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.stronglyConnectedSpace_iff e
-- submetrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SubmetrizableSpace X) ↔ (TopologyByExample.SubmetrizableSpace Y) :=
    TopologyByExample.Homeomorph.submetrizableSpace_iff e
-- subsingleton
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Subsingleton X) ↔ (Subsingleton Y) :=
    TopologyByExample.Homeomorph.subsingleton_iff e
-- t0
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (T0Space X) ↔ (T0Space Y) :=
    TopologyByExample.Homeomorph.t0Space_iff e
-- t1
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (T1Space X) ↔ (T1Space Y) :=
    TopologyByExample.Homeomorph.t1Space_iff e
-- t2
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (T2Space X) ↔ (T2Space Y) :=
    TopologyByExample.Homeomorph.t2Space_iff e
-- totally-disconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TotallyDisconnectedSpace X) ↔ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff e
-- totally-path-disconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TotallyPathDisconnectedSpace X) ↔ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff e
-- totally-separated
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TotallySeparatedSpace X) ↔ (TotallySeparatedSpace Y) :=
    TopologyByExample.Homeomorph.totallySeparatedSpace_iff e
-- ultraconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UltraconnectedSpace X) ↔ (TopologyByExample.UltraconnectedSpace Y) :=
    TopologyByExample.Homeomorph.ultraconnectedSpace_iff e
-- urysohn
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (T25Space X) ↔ (T25Space Y) :=
    TopologyByExample.Homeomorph.t25Space_iff e
-- weakly-locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (WeaklyLocallyCompactSpace X) ↔ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff e
-- zero-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ZeroDimensionalSpace X) ↔ (ZeroDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.zeroDimensionalSpace_iff e

/-! ## Properties defined in prose by an equivalent form: the equivalence lemmas exist -/

-- almost-discrete
example := @TopologyByExample.almostDiscreteSpace_iff
-- anticompact
example := @TopologyByExample.anticompactSpace_iff
-- compact
example := @isCompact_univ_iff
example := @isCompact_iff_finite_subcover
-- completely-normal
example := @separatedNhds_iff_disjoint
example := @completelyNormalSpace_iff_forall_normalSpace
-- countably-compact
example := @isCountablyCompact_univ_iff
example := @isCountablyCompact_iff_countable_open_cover
example := @isCountablyCompact_iff_seq_clusterPt
-- countably-metacompact
example := @TopologyByExample.countablyMetacompactSpace_iff
-- countably-paracompact
example := @TopologyByExample.countablyParacompactSpace_iff
-- functionally-hausdorff
example := @TopologyByExample.functionallyHausdorffSpace_iff
example := @TopologyByExample.functionallyHausdorffSpace_iff_real
-- hereditarily-connected
example := @TopologyByExample.hereditarilyConnectedSpace_iff
example := @TopologyByExample.hereditarilyConnectedSpace_iff_isChain_isOpen
-- hereditarily-lindelof
example := @isLindelof_iff_lindelofSpace
example := @HereditarilyLindelofSpace.of_forall_isOpen
example := @eq_open_union_countable
-- indiscrete
example := @IndiscreteTopology.isOpen_iff
-- lindelof
example := @isLindelof_univ_iff
example := @isLindelof_iff_countable_subcover
-- locally-connected
example := @locallyConnectedSpace_iff_subsets_isOpen_isConnected
example := @locallyConnectedSpace_iff_connectedComponentIn_open
example := @locallyConnectedSpace_iff_connected_basis
-- locally-path-connected
example := @locallyPathConnectedSpace_iff_isOpen_pathComponentIn
-- locally-relatively-compact
example := @TopologyByExample.locallyRelativelyCompactSpace_iff
example := @TopologyByExample.locallyRelativelyCompactSpace_iff_closed
example := @TopologyByExample.locallyRelativelyCompactSpace_iff_basis
-- metacompact
example := @TopologyByExample.metacompactSpace_iff
-- paracompact
example := @TopologyByExample.paracompactSpace_iff_sets
-- path-connected
example := @TopologyByExample.pathPreconnectedSpace_iff
example := @TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace
-- pseudocompact
example := @TopologyByExample.pseudocompactSpace_iff
-- r0
example := @specializes_iff_mem_closure
-- regular
example := @separatedNhds_iff_disjoint
example := @nhdsSet_singleton
-- scattered
example := @TopologyByExample.scatteredSpace_iff
example := @TopologyByExample.scatteredSpace_iff_exists_isolated
-- semiregular
example := @TopologyByExample.semiregularSpace_iff
example := @TopologyByExample.semiregularSpace_iff_isRegularOpen
-- sequentially-discrete
example := @TopologyByExample.sequentiallyDiscreteSpace_iff
-- strongly-connected
example := @TopologyByExample.stronglyConnectedSpace_iff
-- submetrizable
example := @TopologyByExample.submetrizableSpace_iff
-- t0
example := @t0Space_iff_exists_isOpen_xor_mem
example := @inseparable_iff_forall_isOpen
-- totally-path-disconnected
example := @TopologyByExample.totallyPathDisconnectedSpace_iff
-- totally-separated
example := @totallySeparatedSpace_iff_exists_isClopen
-- ultraconnected
example := @TopologyByExample.ultraconnectedSpace_iff
-- urysohn
example := @exists_nhds_disjoint_closure
example := @TopologyByExample.t25Space_of_exists_nhds_disjoint_closure
-- zero-dimensional
example := @zeroDimensionalSpace_iff_isTopologicalBasis_isClopen

/-! ## Axioms beyond ZFC: each statement is a `Prop` (consistency is not formalised) -/

-- ch
example : Prop :=
    Cardinal.continuum.{0} = Cardinal.aleph 1
-- continuum-above-aleph-two
example : Prop :=
    (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum
-- continuum-aleph-two
example : Prop :=
    Cardinal.continuum.{0} = Cardinal.aleph 2
-- continuum-power-aleph-one
example : Prop :=
    2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum
-- tower-number-aleph-one
example : Prop :=
    TopologyByExample.towerNumber = Cardinal.aleph 1

/-! ## Side conditions: each property literal recorded as implying a condition implies it -/

-- nonempty is implied by ~first-countable
example (X : Type u) [TopologicalSpace X] :
    (¬(FirstCountableTopology X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~second-countable
example (X : Type u) [TopologicalSpace X] :
    (¬(SecondCountableTopology X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~separable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.SeparableSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~lindelof
example (X : Type u) [TopologicalSpace X] :
    (¬(LindelofSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~metrizable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.MetrizableSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~t2
example (X : Type u) [TopologicalSpace X] :
    (¬(T2Space X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~compact
example (X : Type u) [TopologicalSpace X] :
    (¬(CompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~sigma-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SigmaCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~countably-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(CountablyCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~sequentially-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SeqCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~weakly-locally-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(WeaklyLocallyCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~t0
example (X : Type u) [TopologicalSpace X] :
    (¬(T0Space X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~t1
example (X : Type u) [TopologicalSpace X] :
    (¬(T1Space X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~urysohn
example (X : Type u) [TopologicalSpace X] :
    (¬(T25Space X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~regular
example (X : Type u) [TopologicalSpace X] :
    (¬(RegularSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~completely-regular
example (X : Type u) [TopologicalSpace X] :
    (¬(CompletelyRegularSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~normal
example (X : Type u) [TopologicalSpace X] :
    (¬(NormalSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~completely-normal
example (X : Type u) [TopologicalSpace X] :
    (¬(CompletelyNormalSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~perfectly-normal
example (X : Type u) [TopologicalSpace X] :
    (¬(PerfectlyNormalSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~connected
example (X : Type u) [TopologicalSpace X] :
    (¬(PreconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~path-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.PathPreconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~locally-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(LocallyConnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~locally-path-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(LocallyPathConnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~totally-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TotallyDisconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~totally-separated
example (X : Type u) [TopologicalSpace X] :
    (¬(TotallySeparatedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    (¬(ZeroDimensionalSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~limit-point-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~countable-chain-condition
example (X : Type u) [TopologicalSpace X] :
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~discrete
example (X : Type u) [TopologicalSpace X] :
    (¬(DiscreteTopology X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~functionally-hausdorff
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.FunctionallyHausdorffSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~semiregular
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.SemiregularSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~pseudocompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.PseudocompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~locally-relatively-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~sigma-locally-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~paracompact
example (X : Type u) [TopologicalSpace X] :
    (¬(ParacompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~countably-paracompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.CountablyParacompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~hyperconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(PreirreducibleSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~ultraconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.UltraconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~strongly-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.StronglyConnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~totally-path-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~extremally-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(ExtremallyDisconnected X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~scattered
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.ScatteredSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~completely-metrizable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by second-category
example (X : Type u) [TopologicalSpace X] :
    (¬ IsMeagre (Set.univ : Set X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~alexandrov
example (X : Type u) [TopologicalSpace X] :
    (¬(AlexandrovDiscrete X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~hereditarily-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.HereditarilyConnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by ~anticompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.AnticompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nonempty is implied by almost-discrete
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h
-- nontrivial is implied by ~first-countable
example (X : Type u) [TopologicalSpace X] :
    (¬(FirstCountableTopology X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~second-countable
example (X : Type u) [TopologicalSpace X] :
    (¬(SecondCountableTopology X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~separable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.SeparableSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~lindelof
example (X : Type u) [TopologicalSpace X] :
    (¬(LindelofSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~metrizable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.MetrizableSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~t2
example (X : Type u) [TopologicalSpace X] :
    (¬(T2Space X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~compact
example (X : Type u) [TopologicalSpace X] :
    (¬(CompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~sigma-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SigmaCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~countably-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(CountablyCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~sequentially-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SeqCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~weakly-locally-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(WeaklyLocallyCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~t0
example (X : Type u) [TopologicalSpace X] :
    (¬(T0Space X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~t1
example (X : Type u) [TopologicalSpace X] :
    (¬(T1Space X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~urysohn
example (X : Type u) [TopologicalSpace X] :
    (¬(T25Space X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~regular
example (X : Type u) [TopologicalSpace X] :
    (¬(RegularSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~completely-regular
example (X : Type u) [TopologicalSpace X] :
    (¬(CompletelyRegularSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~normal
example (X : Type u) [TopologicalSpace X] :
    (¬(NormalSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~completely-normal
example (X : Type u) [TopologicalSpace X] :
    (¬(CompletelyNormalSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~perfectly-normal
example (X : Type u) [TopologicalSpace X] :
    (¬(PerfectlyNormalSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~connected
example (X : Type u) [TopologicalSpace X] :
    (¬(PreconnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~path-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.PathPreconnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~locally-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(LocallyConnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~locally-path-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(LocallyPathConnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~totally-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TotallyDisconnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~totally-separated
example (X : Type u) [TopologicalSpace X] :
    (¬(TotallySeparatedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    (¬(ZeroDimensionalSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~limit-point-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~countable-chain-condition
example (X : Type u) [TopologicalSpace X] :
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~discrete
example (X : Type u) [TopologicalSpace X] :
    (¬(DiscreteTopology X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~functionally-hausdorff
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.FunctionallyHausdorffSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~semiregular
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.SemiregularSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~pseudocompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.PseudocompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~locally-relatively-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~sigma-locally-compact
example (X : Type u) [TopologicalSpace X] :
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~paracompact
example (X : Type u) [TopologicalSpace X] :
    (¬(ParacompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~countably-paracompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.CountablyParacompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~hyperconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(PreirreducibleSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~ultraconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.UltraconnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~strongly-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.StronglyConnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~totally-path-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~extremally-disconnected
example (X : Type u) [TopologicalSpace X] :
    (¬(ExtremallyDisconnected X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~scattered
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.ScatteredSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~completely-metrizable
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~alexandrov
example (X : Type u) [TopologicalSpace X] :
    (¬(AlexandrovDiscrete X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~hereditarily-connected
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.HereditarilyConnectedSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by ~anticompact
example (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.AnticompactSpace X)) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h
-- nontrivial is implied by almost-discrete
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (Nontrivial X) :=
    fun h ↦ by nontrivial_of_literal h

/-! ## Operators: each construction is a topological space -/

-- closed-extension
example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- countable-power
example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (ℕ → X) :=
    inferInstance
-- one-point-compactification
example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (OnePoint X) :=
    inferInstance
-- open-extension
example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- product
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (X × Y) :=
    inferInstance
-- sum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (X ⊕ Y) :=
    inferInstance

/-! ## Spaces: each Lean type carries a topology -/

-- alexandroff-plank
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffPlank := inferInstance
-- alexandroff-square
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffSquare := inferInstance
-- altered-long-ray
noncomputable example : TopologicalSpace TopologyByExample.AlteredLongRay := inferInstance
-- appert-space
noncomputable example : TopologicalSpace TopologyByExample.Appert := inferInstance
-- arens-fort-space
noncomputable example : TopologicalSpace TopologyByExample.ArensFort := inferInstance
-- arens-space
noncomputable example : TopologicalSpace TopologyByExample.ArensSpace := inferInstance
-- arens-square
noncomputable example : TopologicalSpace TopologyByExample.ArensSquare := inferInstance
-- baire-metric-c
noncomputable example : TopologicalSpace (ℕ → WithDiscreteTopology ℝ) := inferInstance
-- baire-space
noncomputable example : TopologicalSpace (ℕ → ℕ) := inferInstance
-- butterfly-space
noncomputable example : TopologicalSpace TopologyByExample.Butterfly := inferInstance
-- cantor-set
noncomputable example : TopologicalSpace (ℕ → Bool) := inferInstance
-- circle
noncomputable example : TopologicalSpace Circle := inferInstance
-- circle-two-origins
noncomputable example : TopologicalSpace TopologyByExample.CircleTwoOrigins := inferInstance
-- closed-half-plane
noncomputable example : TopologicalSpace (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
-- closed-infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.ClosedInfiniteBroom := inferInstance
-- closed-long-ray
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.LongRay) := inferInstance
-- closed-ray-bounded-rationals
noncomputable example : TopologicalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := inferInstance
-- closed-ray-omega-one
noncomputable example : TopologicalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := inferInstance
-- closed-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ClosedTopologistsSineCurve := inferInstance
-- cocountable-reals
noncomputable example : TopologicalSpace (TopologyByExample.CocountableTopology ℝ) := inferInstance
-- cofinite-left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
-- cofinite-naturals
noncomputable example : TopologicalSpace (CofiniteTopology ℕ) := inferInstance
-- cofinite-reals
noncomputable example : TopologicalSpace (CofiniteTopology ℝ) := inferInstance
-- comb-space
noncomputable example : TopologicalSpace TopologyByExample.CombSpace := inferInstance
-- compact-complement
noncomputable example : TopologicalSpace TopologyByExample.CompactComplement := inferInstance
-- concentric-circles
noncomputable example : TopologicalSpace TopologyByExample.ConcentricCircles := inferInstance
-- cone-lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.ConeLexicographicSquare := inferInstance
-- converging-sequence-non-hausdorff
noncomputable example : TopologicalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
-- countable-bouquet-of-circles
noncomputable example : TopologicalSpace TopologyByExample.CountableBouquet := inferInstance
-- countable-complement-extension
noncomputable example : TopologicalSpace TopologyByExample.CountableComplementExtension := inferInstance
-- countable-limit-ordinal
noncomputable example : TopologicalSpace (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) := inferInstance
-- countable-successor-ordinal
noncomputable example : TopologicalSpace (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := inferInstance
-- countable-sum-sierpinski
noncomputable example : TopologicalSpace (ℕ × Prop) := inferInstance
-- deleted-diameter
noncomputable example : TopologicalSpace TopologyByExample.DeletedDiameter := inferInstance
-- deleted-dieudonne-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedDieudonnePlank := inferInstance
-- deleted-integer
noncomputable example : TopologicalSpace TopologyByExample.DeletedIntegerContinuum.Space := inferInstance
-- deleted-radius
noncomputable example : TopologicalSpace TopologyByExample.DeletedRadius := inferInstance
-- deleted-sequence-of-intervals
noncomputable example : TopologicalSpace TopologyByExample.DeletedSequenceOfIntervals := inferInstance
-- deleted-tychonoff-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedTychonoffPlank := inferInstance
-- dieudonne-plank
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- dieudonne-plank-aleph-one
noncomputable example : TopologicalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank := inferInstance
-- discrete-naturals
noncomputable example : TopologicalSpace ℕ := inferInstance
-- discrete-ordinal-limit-successors
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
-- discrete-power-set-reals
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
-- discrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.DiscreteRationalExtension := inferInstance
-- discrete-reals
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
-- divisor-topology
noncomputable example : TopologicalSpace TopologyByExample.DivisorTopology := inferInstance
-- double-arrow
noncomputable example : TopologicalSpace TopologyByExample.DoubleArrow := inferInstance
-- double-origin-plane
noncomputable example : TopologicalSpace TopologyByExample.DoubleOriginPlane := inferInstance
-- double-pointed-cocountable
noncomputable example : TopologicalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
-- double-pointed-reals
noncomputable example : TopologicalSpace (ℝ × WithTopology Bool ⊤) := inferInstance
-- either-or
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
-- ellentuck-topology
noncomputable example : TopologicalSpace TopologyByExample.Ellentuck := inferInstance
-- empty-space
noncomputable example : TopologicalSpace Empty := inferInstance
-- everywhere-doubled-line
noncomputable example : TopologicalSpace TopologyByExample.EverywhereDoubledLine := inferInstance
-- excluded-point-countable
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension Bool) := inferInstance
-- excluded-point-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := inferInstance
-- extended-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
-- finite-discrete
noncomputable example : TopologicalSpace Bool := inferInstance
-- fort-uncountable
noncomputable example : TopologicalSpace (OnePoint (WithDiscreteTopology ℝ)) := inferInstance
-- fortissimo-aleph-one
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := inferInstance
-- fortissimo-aleph-two
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) := inferInstance
-- fortissimo-sierpinski
noncomputable example : TopologicalSpace TopologyByExample.FortissimoSierpinski := inferInstance
-- fortissimo-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo ℝ) := inferInstance
-- franklin-rajagopalan-initial
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanInitial := inferInstance
-- franklin-rajagopalan-initial-plus-naturals
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) := inferInstance
-- franklin-rajagopalan-plank
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
-- franklin-rajagopalan-plus-compactification
noncomputable example : TopologicalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- franklin-rajagopalan-point
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanPoint := inferInstance
-- franklin-rajagopalan-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := inferInstance
-- franklin-rajagopalan-power-plus-compactification
noncomputable example : TopologicalSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- franklin-rajagopalan-space
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalan := inferInstance
-- free-ultrafilter-topology
noncomputable example : TopologicalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
-- golomb-space
noncomputable example : TopologicalSpace TopologyByExample.GolombSpace := inferInstance
-- half-disc
noncomputable example : TopologicalSpace TopologyByExample.HalfDisc := inferInstance
-- half-open-interval
noncomputable example : TopologicalSpace (Set.Ico (0 : ℝ) 1) := inferInstance
-- hawaiian-earring
noncomputable example : TopologicalSpace TopologyByExample.HawaiianEarring := inferInstance
-- hilbert-cube
noncomputable example : TopologicalSpace (ℕ → unitInterval) := inferInstance
-- indiscrete-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteIrrationalExtension := inferInstance
-- indiscrete-naturals
noncomputable example : TopologicalSpace (WithTopology (ℕ) ⊤) := inferInstance
-- indiscrete-pair
noncomputable example : TopologicalSpace (WithTopology Bool ⊤) := inferInstance
-- indiscrete-pair-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-pair-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.IndiscreteRationalExtension := inferInstance
-- indiscrete-reals
noncomputable example : TopologicalSpace (WithTopology (ℝ) ⊤) := inferInstance
-- indiscrete-three
noncomputable example : TopologicalSpace (WithTopology (Fin 3) ⊤) := inferInstance
-- infinite-broom
noncomputable example : TopologicalSpace TopologyByExample.InfiniteBroom := inferInstance
-- infinite-cage
noncomputable example : TopologicalSpace TopologyByExample.InfiniteCage := inferInstance
-- integer-broom
noncomputable example : TopologicalSpace TopologyByExample.IntegerBroom := inferInstance
-- interlocking-interval
noncomputable example : TopologicalSpace TopologyByExample.InterlockingInterval := inferInstance
-- irrational-slope
noncomputable example : TopologicalSpace TopologyByExample.IrrationalSlope := inferInstance
-- irregular-lattice
noncomputable example : TopologicalSpace TopologyByExample.IrregularLattice := inferInstance
-- k-topology
noncomputable example : TopologicalSpace TopologyByExample.KTopology := inferInstance
-- katetov-subspace
noncomputable example : TopologicalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) := inferInstance
-- khalimsky-line
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyLine := inferInstance
-- kirch-space
noncomputable example : TopologicalSpace TopologyByExample.KirchSpace := inferInstance
-- knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
-- left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LeftRay := inferInstance
-- left-ray-omega-plus-one
noncomputable example : TopologicalSpace (Topology.WithUpper ((WithTop ℕ)ᵒᵈ)) := inferInstance
-- lexicographic-hilbert-cube
noncomputable example : TopologicalSpace TopologyByExample.LexicographicHilbertCube := inferInstance
-- lexicographic-integer-omega-one
noncomputable example : TopologicalSpace TopologyByExample.LexicographicIntegerOmegaOne := inferInstance
-- lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.LexicographicSquare := inferInstance
-- line-countably-many-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins ℕ) := inferInstance
-- line-two-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins Bool) := inferInstance
-- line-uncountably-many-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins ℝ) := inferInstance
-- long-circle
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OpenLongRay) := inferInstance
-- long-line
noncomputable example : TopologicalSpace TopologyByExample.LongLine := inferInstance
-- long-ray
noncomputable example : TopologicalSpace TopologyByExample.LongRay := inferInstance
-- metric-fan
noncomputable example : TopologicalSpace TopologyByExample.MetricFan := inferInstance
-- michael-line
noncomputable example : TopologicalSpace TopologyByExample.MichaelLine := inferInstance
-- michael-line-times-irrationals
noncomputable example : TopologicalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) := inferInstance
-- modified-fort
noncomputable example : TopologicalSpace (TopologyByExample.ModifiedFort ℝ) := inferInstance
-- modified-telophase
noncomputable example : TopologicalSpace TopologyByExample.ModifiedTelophase := inferInstance
-- mysior-plane
noncomputable example : TopologicalSpace TopologyByExample.MysiorPlane := inferInstance
-- mysior-space
noncomputable example : TopologicalSpace TopologyByExample.Mysior := inferInstance
-- nested-angles
noncomputable example : TopologicalSpace TopologyByExample.NestedAngles := inferInstance
-- nested-interval
noncomputable example : TopologicalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := inferInstance
-- nested-interval-continuum
noncomputable example : TopologicalSpace TopologyByExample.NestedIntervalContinuum.Space := inferInstance
-- nested-rectangles
noncomputable example : TopologicalSpace TopologyByExample.NestedRectangles := inferInstance
-- niemytzki-plane
noncomputable example : TopologicalSpace TopologyByExample.Niemytzki := inferInstance
-- non-urysohn-space
noncomputable example : TopologicalSpace TopologyByExample.NonUrysohn := inferInstance
-- odd-even
noncomputable example : TopologicalSpace (ℕ × WithTopology Bool ⊤) := inferInstance
-- omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOne := inferInstance
-- omega-one-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) := inferInstance
-- omega-one-plus-one
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne) := inferInstance
-- omega-one-plus-one-doubled-endpoint
noncomputable example : TopologicalSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := inferInstance
-- omega-one-plus-one-plus-reverse-omega
noncomputable example : TopologicalSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega := inferInstance
-- omega-one-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.OmegaOne) := inferInstance
-- omega-one-power-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) := inferInstance
-- omega-one-times-successor
noncomputable example : TopologicalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) := inferInstance
-- one-point-space
noncomputable example : TopologicalSpace Unit := inferInstance
-- opc-arens-fort
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.ArensFort) := inferInstance
-- opc-rationals
noncomputable example : TopologicalSpace (OnePoint ℚ) := inferInstance
-- opc-rationals-square
noncomputable example : TopologicalSpace (OnePoint ℚ × OnePoint ℚ) := inferInstance
-- opc-sequential-fan
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.SequentialFan) := inferInstance
-- open-long-ray
noncomputable example : TopologicalSpace TopologyByExample.OpenLongRay := inferInstance
-- overlapping-interval
noncomputable example : TopologicalSpace TopologyByExample.OverlappingInterval := inferInstance
-- particular-point-countable
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension ℕ) := inferInstance
-- particular-point-finite
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension Bool) := inferInstance
-- particular-point-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := inferInstance
-- plane
noncomputable example : TopologicalSpace (ℝ × ℝ) := inferInstance
-- point-plus-indiscrete-pair
noncomputable example : TopologicalSpace (Unit ⊕ WithTopology Bool ⊤) := inferInstance
-- point-plus-sierpinski
noncomputable example : TopologicalSpace (Unit ⊕ Prop) := inferInstance
-- pointed-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.PointedIrrationalExtension := inferInstance
-- pointed-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.PointedRationalExtension := inferInstance
-- poset-two-zeros
noncomputable example : TopologicalSpace TopologyByExample.PosetTwoZeros := inferInstance
-- post-office-metric
noncomputable example : TopologicalSpace TopologyByExample.PostOfficeMetric := inferInstance
-- prime-ideal-topology
noncomputable example : TopologicalSpace (PrimeSpectrum ℤ) := inferInstance
-- pseudocircle
noncomputable example : TopologicalSpace TopologyByExample.Pseudocircle := inferInstance
-- punctured-knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.PuncturedKnasterKuratowskiFan := inferInstance
-- radial-interval
noncomputable example : TopologicalSpace TopologyByExample.RadialInterval := inferInstance
-- radial-metric
noncomputable example : TopologicalSpace TopologyByExample.RadialMetric := inferInstance
-- radial-plane
noncomputable example : TopologicalSpace TopologyByExample.RadialPlane := inferInstance
-- rational-extension-plane
noncomputable example : TopologicalSpace TopologyByExample.RationalExtensionPlane := inferInstance
-- rational-sequence-compactification
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.RationalSequence) := inferInstance
-- rational-sequence-topology
noncomputable example : TopologicalSpace TopologyByExample.RationalSequence := inferInstance
-- rational-tangent-disc
noncomputable example : TopologicalSpace TopologyByExample.RationalTangentDisc := inferInstance
-- rationals
noncomputable example : TopologicalSpace ℚ := inferInstance
-- rationals-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension ℚ) := inferInstance
-- rationals-power
noncomputable example : TopologicalSpace (ℕ → ℚ) := inferInstance
-- rationals-times-discrete-reals
noncomputable example : TopologicalSpace (ℚ × WithDiscreteTopology ℝ) := inferInstance
-- real-line
noncomputable example : TopologicalSpace ℝ := inferInstance
-- real-line-plus-point
noncomputable example : TopologicalSpace (ℝ ⊕ Unit) := inferInstance
-- real-line-times-naturals
noncomputable example : TopologicalSpace (ℝ × ℕ) := inferInstance
-- real-power
noncomputable example : TopologicalSpace (ℕ → ℝ) := inferInstance
-- real-projective-plane
noncomputable example : TopologicalSpace TopologyByExample.RealProjectivePlane := inferInstance
-- reals-cocountable-point
noncomputable example : TopologicalSpace TopologyByExample.RealsCocountablePoint := inferInstance
-- right-order-bounded-real
noncomputable example : TopologicalSpace (Topology.WithUpper (WithTop ℕ)) := inferInstance
-- right-order-naturals
noncomputable example : TopologicalSpace (Topology.WithUpper ℕ) := inferInstance
-- right-order-omega-one
noncomputable example : TopologicalSpace (Topology.WithUpper TopologyByExample.OmegaOne) := inferInstance
-- right-order-omega-plus-one-plus-reverse-omega
noncomputable example : TopologicalSpace (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) := inferInstance
-- right-order-rational-unit-interval
noncomputable example : TopologicalSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := inferInstance
-- right-order-reals
noncomputable example : TopologicalSpace (Topology.WithUpper ℝ) := inferInstance
-- right-order-reals-times-discrete-reals
noncomputable example : TopologicalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) := inferInstance
-- right-order-reverse-naturals
noncomputable example : TopologicalSpace (Topology.WithUpper ℕᵒᵈ) := inferInstance
-- right-order-reverse-well-ordered
noncomputable example : TopologicalSpace (Topology.WithUpper (Fin 3)) := inferInstance
-- right-order-unit-interval
noncomputable example : TopologicalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := inferInstance
-- scott-arens-square
noncomputable example : TopologicalSpace TopologyByExample.ScottArensSquare := inferInstance
-- sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.SequentialFan := inferInstance
-- sierpinski-space
noncomputable example : TopologicalSpace Prop := inferInstance
-- sierpinski-square
noncomputable example : TopologicalSpace (Prop × Prop) := inferInstance
-- simplified-arens-square
noncomputable example : TopologicalSpace TopologyByExample.SimplifiedArensSquare := inferInstance
-- single-ultrafilter
noncomputable example : TopologicalSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) := inferInstance
-- sorgenfrey-line
noncomputable example : TopologicalSpace TopologyByExample.SorgenfreyLine := inferInstance
-- sorgenfrey-plane
noncomputable example : TopologicalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) := inferInstance
-- sphere
noncomputable example : TopologicalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := inferInstance
-- stone-cech-naturals
noncomputable example : TopologicalSpace (Ultrafilter ℕ) := inferInstance
-- strong-parallel-line
noncomputable example : TopologicalSpace TopologyByExample.StrongParallelLine := inferInstance
-- strong-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.StrongUltrafilter := inferInstance
-- telophase
noncomputable example : TopologicalSpace TopologyByExample.Telophase := inferInstance
-- thomas-plank
noncomputable example : TopologicalSpace TopologyByExample.ThomasPlank := inferInstance
-- topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.TopologistsSineCurve := inferInstance
-- torus
noncomputable example : TopologicalSpace (Circle × Circle) := inferInstance
-- two-indiscrete-pairs
noncomputable example : TopologicalSpace (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) := inferInstance
-- two-limit-lattice
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitLattice := inferInstance
-- two-limit-sequence
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitSequence := inferInstance
-- tychonoff-plank
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- unit-interval
noncomputable example : TopologicalSpace unitInterval := inferInstance
-- vaughan-space
noncomputable example : TopologicalSpace TopologyByExample.VaughanSpace := inferInstance
-- warsaw-circle
noncomputable example : TopologicalSpace TopologyByExample.WarsawCircle := inferInstance
-- wheel-detached-spokes
noncomputable example : TopologicalSpace TopologyByExample.WheelDetachedSpokes := inferInstance
-- wheel-without-hub
noncomputable example : TopologicalSpace TopologyByExample.WheelWithoutHub := inferInstance

/-! ## Families: each space is a topological space in the parameters; the implications between the conditions on the parameters; each value for every parameter satisfying its conditions; the results' declarations -/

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
-- Family value closed-ray-topologies/hereditarily-connected: hereditarily-connected = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet X) :=
    TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace
-- Family value closed-ray-topologies/nonempty: nonempty = true when nonempty
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] :
    Nonempty (Topology.WithUpperSet X) :=
    inferInstance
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
-- cocountable-topology: Cocountable topologies
noncomputable example (X : Type u) : TopologicalSpace (TopologyByExample.CocountableTopology X) := inferInstance
-- Family value cocountable-topology/anticompact: anticompact = true
example (X : Type u) :
    TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.anticompactSpace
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
-- Family value cocountable-topology/not-separable: separable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_separableSpace
-- Family value cocountable-topology/second-category: second-category = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.CocountableTopology X)) :=
    TopologyByExample.CocountableTopology.not_isMeagre_univ
-- Family value cocountable-topology/t1: t1 = true
example (X : Type u) :
    T1Space (TopologyByExample.CocountableTopology X) :=
    TopologyByExample.CocountableTopology.t1Space
-- Result cocountable-topology/countable-discrete: Countable sets give the discrete topology
noncomputable example := @TopologyByExample.CocountableTopology.discreteTopology
assert_standard_axioms TopologyByExample.CocountableTopology.discreteTopology
-- Result cocountable-topology/compact-iff-finite: The compact sets are the finite sets
noncomputable example := @TopologyByExample.CocountableTopology.isCompact_iff_finite
assert_standard_axioms TopologyByExample.CocountableTopology.isCompact_iff_finite
-- Result cocountable-topology/convergent-sequences: Convergent sequences are eventually constant
noncomputable example := @TopologyByExample.CocountableTopology.tendsto_nhds_iff
assert_standard_axioms TopologyByExample.CocountableTopology.tendsto_nhds_iff
-- cofinite-topology: Cofinite topologies
noncomputable example (X : Type u) : TopologicalSpace (CofiniteTopology X) := inferInstance
-- Implication in cofinite-topology: uncountable implies infinite
example (X : Type u) [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Implication in cofinite-topology: continuum implies uncountable
example (X : Type u) (h_continuum : 𝔠 ≤ #X) : Uncountable X :=
    TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
-- Family value cofinite-topology/arc-connected: arc-connected = true when continuum
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.ArcConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- Family value cofinite-topology/compact: compact = true
example (X : Type u) :
    CompactSpace (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/connected: connected = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    PreconnectedSpace (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/countable: countable = true when countable
example (X : Type u) [h_countable : Countable X] :
    Countable (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.countable
-- Family value cofinite-topology/hyperconnected: hyperconnected = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    PreirreducibleSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.preirreducibleSpace
-- Family value cofinite-topology/locally-arc-connected: locally-arc-connected = true when continuum
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- Family value cofinite-topology/locally-connected: locally-connected = true
example (X : Type u) :
    LocallyConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- Family value cofinite-topology/no-isolated-point: has-isolated-point = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- Family value cofinite-topology/nonempty: nonempty = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    Nonempty (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/not-biconnected: biconnected = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_biconnected
-- Family value cofinite-topology/not-first-countable: first-countable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- Family value cofinite-topology/not-hausdorff: t2 = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(T2Space (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_t2Space
-- Family value cofinite-topology/not-path-connected: path-connected = false when countable, infinite
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology X)) :=
    fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined
-- Family value cofinite-topology/second-category: second-category = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- Family value cofinite-topology/second-countable: second-countable = true when countable
example (X : Type u) [h_countable : Countable X] :
    SecondCountableTopology (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.secondCountableTopology
-- Family value cofinite-topology/separable: separable = true
example (X : Type u) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.separableSpace
-- Family value cofinite-topology/sequentially-compact: sequentially-compact = true
example (X : Type u) :
    SeqCompactSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.seqCompactSpace
-- Family value cofinite-topology/t1: t1 = true
example (X : Type u) :
    T1Space (CofiniteTopology X) :=
    inferInstance
-- Result cofinite-topology/open-sets-meet: Any two nonempty open sets meet
noncomputable example := @TopologyByExample.CofiniteTopology.nonempty_inter
assert_standard_axioms TopologyByExample.CofiniteTopology.nonempty_inter
-- Result cofinite-topology/every-subset-compact: Every subset is compact
noncomputable example := @TopologyByExample.CofiniteTopology.isCompact
assert_standard_axioms TopologyByExample.CofiniteTopology.isCompact
-- Result cofinite-topology/infinite-sets-dense: Every infinite subset is dense
noncomputable example := @TopologyByExample.CofiniteTopology.dense_of_infinite
assert_standard_axioms TopologyByExample.CofiniteTopology.dense_of_infinite
-- Result cofinite-topology/injective-maps-continuous: Injective maps from T₁ spaces are continuous
noncomputable example := @TopologyByExample.CofiniteTopology.continuous_of_injective
assert_standard_axioms TopologyByExample.CofiniteTopology.continuous_of_injective
-- Result cofinite-topology/finite-fibres-converge: A sequence taking each value finitely often converges to every point
noncomputable example := @TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton
assert_standard_axioms TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton
-- Result cofinite-topology/injective-sequences-converge-everywhere: An injective sequence converges to every point
noncomputable example := @TopologyByExample.CofiniteTopology.tendsto_of_injective
assert_standard_axioms TopologyByExample.CofiniteTopology.tendsto_of_injective
-- Result cofinite-topology/maps-to-hausdorff-constant: Continuous maps to Hausdorff spaces are constant
noncomputable example := @TopologyByExample.CofiniteTopology.eq_of_continuous
assert_standard_axioms TopologyByExample.CofiniteTopology.eq_of_continuous
-- Result cofinite-topology/path-components-points: Path components are single points
noncomputable example := @TopologyByExample.CofiniteTopology.pathComponent_eq_singleton
assert_standard_axioms TopologyByExample.CofiniteTopology.pathComponent_eq_singleton
-- Result cofinite-topology/open-sets-path-connected: Nonempty open sets are path connected
noncomputable example := @TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen
assert_standard_axioms TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen
-- countable-ordinal-spaces: Countable ordinal spaces
noncomputable example (α : Ordinal.{0}) : TopologicalSpace (Set.Iio α) := inferInstance
-- Family value countable-ordinal-spaces/compact: compact = true when successor
example (α : Ordinal.{0}) (h_successor : ¬Order.IsSuccLimit α) :
    CompactSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.compactSpace h_successor
-- Family value countable-ordinal-spaces/countable: countable = true when countable
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) :
    Countable (Set.Iio α) :=
    inferInstance
-- Family value countable-ordinal-spaces/linearly-orderable: linearly-orderable = true
example (α : Ordinal.{0}) :
    ∃ o : LinearOrder (Set.Iio α), letI := o; OrderTopology (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.linearlyOrderable
-- Family value countable-ordinal-spaces/nonempty: nonempty = true when above-omega
example (α : Ordinal.{0}) (h_above_omega : Ordinal.omega0 < α) :
    Nonempty (Set.Iio α) :=
    ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- Family value countable-ordinal-spaces/not-compact: compact = false when limit
example (α : Ordinal.{0}) (h_limit : (Order.IsSuccLimit α)) :
    ¬(CompactSpace (Set.Iio α)) :=
    TopologyByExample.OrdinalSpace.not_compactSpace h_limit
-- Family value countable-ordinal-spaces/not-discrete: discrete = false when above-omega
example (α : Ordinal.{0}) (h_above_omega : Ordinal.omega0 < α) :
    ¬(DiscreteTopology (Set.Iio α)) :=
    TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- Family value countable-ordinal-spaces/scattered: scattered = true
example (α : Ordinal.{0}) :
    TopologyByExample.ScatteredSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.scatteredSpace
-- Family value countable-ordinal-spaces/weakly-locally-compact: weakly-locally-compact = true
example (α : Ordinal.{0}) :
    WeaklyLocallyCompactSpace (Set.Iio α) :=
    TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- discrete-spaces: Discrete spaces
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (X) := inferInstance
-- Implication in discrete-spaces: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value discrete-spaces/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable X :=
    inferInstance
-- Family value discrete-spaces/discrete: discrete = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    DiscreteTopology X :=
    inferInstance
-- Family value discrete-spaces/finite: finite = true when finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] :
    Finite X :=
    inferInstance
-- Family value discrete-spaces/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite X) :=
    Infinite.not_finite
-- Family value discrete-spaces/nonempty-nontrivial: nonempty = true when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X :=
    inferInstance
-- Family value discrete-spaces/nonempty: nonempty = true when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    Nonempty X :=
    inferInstance
-- Family value discrete-spaces/nontrivial: subsingleton = false when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton X
-- Family value discrete-spaces/uncountable: countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) :=
    not_countable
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
-- Family value excluded-point-topologies/has-dispersion-point: has-dispersion-point = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr inferInstance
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
-- fort-spaces: Fort spaces
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (OnePoint X) := inferInstance
-- Implication in fort-spaces: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value fort-spaces/almost-discrete: almost-discrete = true when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    TopologyByExample.AlmostDiscreteSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.almostDiscreteSpace
-- Family value fort-spaces/compact: compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    CompactSpace (OnePoint X) :=
    inferInstance
-- Family value fort-spaces/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable (OnePoint X) :=
    TopologyByExample.FortSpaces.countable
-- Family value fort-spaces/first-countable: first-countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    FirstCountableTopology (OnePoint X) :=
    TopologyByExample.FortSpaces.firstCountableTopology
-- Family value fort-spaces/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite (OnePoint X)) :=
    TopologyByExample.FortSpaces.not_finite
-- Family value fort-spaces/nonempty: nonempty = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    Nonempty (OnePoint X) :=
    inferInstance
-- Family value fort-spaces/not-first-countable: first-countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (OnePoint X)) :=
    TopologyByExample.FortSpaces.not_firstCountableTopology
-- Family value fort-spaces/sequentially-compact: sequentially-compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    SeqCompactSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.seqCompactSpace
-- Family value fort-spaces/t2: t2 = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    T2Space (OnePoint X) :=
    TopologyByExample.FortSpaces.t2Space
-- Family value fort-spaces/zero-dimensional: zero-dimensional = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.zeroDimensionalSpace
-- Result fort-spaces/injective-sequences-converge: Injective sequences converge to $\infty$
noncomputable example := @TopologyByExample.FortSpaces.tendsto_infty_of_injective
assert_standard_axioms TopologyByExample.FortSpaces.tendsto_infty_of_injective
-- Result fort-spaces/omega-plus-one: The countably infinite Fort space is the ordinal space $\omega + 1$
noncomputable example := @TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one
assert_standard_axioms TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one
-- Result fort-spaces/convergent-sequence: The countably infinite Fort space is a convergent sequence with its limit
noncomputable example := @TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet
assert_standard_axioms TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet
-- fortissimo-spaces: Fortissimo spaces
noncomputable example (X : Type u) : TopologicalSpace (TopologyByExample.Fortissimo X) := inferInstance
-- Family value fortissimo-spaces/almost-discrete: almost-discrete = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.almostDiscreteSpace
-- Family value fortissimo-spaces/anticompact: anticompact = true
example (X : Type u) :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.anticompactSpace
-- Family value fortissimo-spaces/lindelof: lindelof = true
example (X : Type u) :
    LindelofSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.lindelofSpace
-- Family value fortissimo-spaces/nonempty: nonempty = true
example (X : Type u) :
    Nonempty (TopologyByExample.Fortissimo X) :=
    inferInstance
-- Family value fortissimo-spaces/not-countable: countable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) :=
    TopologyByExample.Fortissimo.not_countable
-- Family value fortissimo-spaces/not-extremally-disconnected: extremally-disconnected = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) :=
    TopologyByExample.Fortissimo.not_extremallyDisconnected
-- Family value fortissimo-spaces/zero-dimensional: zero-dimensional = true
example (X : Type u) :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.zeroDimensionalSpace
-- Result fortissimo-spaces/countable-closed-discrete: Countable sets are closed and discrete
noncomputable example := @TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable
assert_standard_axioms TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable
-- Result fortissimo-spaces/compact-iff-finite: Compact sets are finite
noncomputable example := @TopologyByExample.Fortissimo.isCompact_iff_finite
assert_standard_axioms TopologyByExample.Fortissimo.isCompact_iff_finite
-- Result fortissimo-spaces/convergent-sequences: Convergent sequences are eventually constant
noncomputable example := @TopologyByExample.Fortissimo.tendsto_nhds_iff
assert_standard_axioms TopologyByExample.Fortissimo.tendsto_nhds_iff
-- Result fortissimo-spaces/countable-discrete: Countable sets give the discrete space
noncomputable example := @TopologyByExample.Fortissimo.discreteTopology
assert_standard_axioms TopologyByExample.Fortissimo.discreteTopology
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
-- lines-with-origins: Lines with several origins
noncomputable example (I : Type u) : TopologicalSpace (TopologyByExample.LineWithOrigins I) := inferInstance
-- Implication in lines-with-origins: nontrivial implies nonempty
example (I : Type u) [h_nontrivial : Nontrivial I] : Nonempty I :=
    inferInstance
-- Implication in lines-with-origins: finite implies countable
example (I : Type u) [h_finite : Finite I] : Countable I :=
    inferInstance
-- Implication in lines-with-origins: infinite implies nontrivial
example (I : Type u) [h_infinite : Infinite I] : Nontrivial I :=
    inferInstance
-- Implication in lines-with-origins: uncountable implies infinite
example (I : Type u) [h_uncountable : Uncountable I] : Infinite I :=
    inferInstance
-- Family value lines-with-origins/baire: baire = true
example (I : Type u) :
    BaireSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.baireSpace
-- Family value lines-with-origins/countably-metacompact: countably-metacompact = true
example (I : Type u) :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- Family value lines-with-origins/first-countable: first-countable = true
example (I : Type u) :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.firstCountableTopology
-- Family value lines-with-origins/locally-arc-connected: locally-arc-connected = true
example (I : Type u) :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- Family value lines-with-origins/locally-compact: locally-compact = true
example (I : Type u) :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.locallyCompactSpace
-- Family value lines-with-origins/locally-relatively-compact: locally-relatively-compact = true when finite
example (I : Type u) [h_finite : Finite I] :
    TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.locallyRelativelyCompactSpace
-- Family value lines-with-origins/nonempty: nonempty = true when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    Nonempty (TopologyByExample.LineWithOrigins I) :=
    inferInstance
-- Family value lines-with-origins/not-arc-connected: arc-connected = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- Family value lines-with-origins/not-countable-extent: countable-extent = false when uncountable
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(∀ s : Set (TopologyByExample.LineWithOrigins I), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.LineWithOrigins.not_countableExtent
-- Family value lines-with-origins/not-countably-paracompact: countably-paracompact = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- Family value lines-with-origins/not-locally-relatively-compact: locally-relatively-compact = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- Family value lines-with-origins/not-pseudocompact: pseudocompact = false when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- Family value lines-with-origins/not-semiregular: semiregular = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_semiregularSpace
-- Family value lines-with-origins/paracompact: paracompact = true when finite
example (I : Type u) [h_finite : Finite I] :
    ParacompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.paracompactSpace
-- Family value lines-with-origins/path-connected: path-connected = true
example (I : Type u) :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- Family value lines-with-origins/second-countable: second-countable = true when countable
example (I : Type u) [h_countable : Countable I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.secondCountableTopology
-- Family value lines-with-origins/separable: separable = true
example (I : Type u) :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.separableSpace
-- Family value lines-with-origins/t1: t1 = true
example (I : Type u) :
    T1Space (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.t1Space
-- Result lines-with-origins/neighbourhoods-of-origins-meet: Neighbourhoods of two origins meet
noncomputable example := @TopologyByExample.LineWithOrigins.inter_nonempty_of_mem_nhds
assert_standard_axioms TopologyByExample.LineWithOrigins.inter_nonempty_of_mem_nhds
-- Result lines-with-origins/closure-contains-all-origins: The closure of a neighbourhood of an origin contains every origin
noncomputable example := @TopologyByExample.LineWithOrigins.origin_mem_closure
assert_standard_axioms TopologyByExample.LineWithOrigins.origin_mem_closure
-- Result lines-with-origins/regular-open-sets-contain-every-origin: A regular open set containing one origin contains them all
noncomputable example := @TopologyByExample.LineWithOrigins.origin_mem_of_isRegularOpen
assert_standard_axioms TopologyByExample.LineWithOrigins.origin_mem_of_isRegularOpen
-- Result lines-with-origins/locally-homeomorphic-to-the-line: Locally homeomorphic to the real line
noncomputable example := @TopologyByExample.LineWithOrigins.exists_isOpen_homeomorph_real
assert_standard_axioms TopologyByExample.LineWithOrigins.exists_isOpen_homeomorph_real
-- Result lines-with-origins/compact-sets-contain-finitely-many-origins: A compact set contains only finitely many origins
noncomputable example := @TopologyByExample.LineWithOrigins.finite_setOf_origin_mem
assert_standard_axioms TopologyByExample.LineWithOrigins.finite_setOf_origin_mem
-- Result lines-with-origins/origins-closed-discrete: The origins form a closed set without accumulation points
noncomputable example := @TopologyByExample.LineWithOrigins.isClosed_range_origin_and_not_accPt
assert_standard_axioms TopologyByExample.LineWithOrigins.isClosed_range_origin_and_not_accPt
-- Result lines-with-origins/removing-all-but-one-origin: Removing all origins but one leaves the real line
noncomputable example := @TopologyByExample.LineWithOrigins.isOpen_and_nonempty_homeomorph_real
assert_standard_axioms TopologyByExample.LineWithOrigins.isOpen_and_nonempty_homeomorph_real
-- particular-point-topologies: Particular point topologies
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (TopologyByExample.ClosedExtension X) := inferInstance
-- Implication in particular-point-topologies: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value particular-point-topologies/alexandrov: alexandrov = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/finite: finite = true when finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] :
    Finite (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/has-dispersion-point: has-dispersion-point = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- Family value particular-point-topologies/hyperconnected: hyperconnected = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) :=
    Infinite.not_finite
-- Family value particular-point-topologies/nonempty: nonempty = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    Nonempty (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/not-countably-metacompact: countably-metacompact = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- Family value particular-point-topologies/not-limit-point-compact: limit-point-compact = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- Family value particular-point-topologies/not-lindelof: lindelof = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(LindelofSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology
-- Family value particular-point-topologies/not-ultraconnected: ultraconnected = false when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology
-- Family value particular-point-topologies/scattered: scattered = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/uncountable: countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.ClosedExtension X)) :=
    not_countable
-- Result particular-point-topologies/proper-closed-sets-discrete: Every closed set other than the whole space is discrete
noncomputable example := @TopologyByExample.ClosedExtension.discreteTopology_of_isClosed
assert_standard_axioms TopologyByExample.ClosedExtension.discreteTopology_of_isClosed
-- Result particular-point-topologies/compact-iff-finite: Compact exactly when there are finitely many ordinary points
noncomputable example := @TopologyByExample.ClosedExtension.compactSpace_iff_finite
assert_standard_axioms TopologyByExample.ClosedExtension.compactSpace_iff_finite
-- right-order-topologies: Right order topologies
noncomputable example (X : Type u) [LinearOrder X] : TopologicalSpace (Topology.WithUpper X) := inferInstance
-- Implication in right-order-topologies: nontrivial implies nonempty
example (X : Type u) [LinearOrder X] [h_nontrivial : Nontrivial X] : Nonempty X :=
    inferInstance
-- Implication in right-order-topologies: countable implies countable-cofinal
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: countable implies countable-coinitial
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: countable implies countable-cofinal-below
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: has-bot implies nonempty
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) : Nonempty X :=
    ⟨h_has_bot.choose⟩
-- Implication in right-order-topologies: has-top implies nonempty
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : Nonempty X :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in right-order-topologies: has-top implies countable-bounded
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : ∀ s : Set X, s.Countable → BddAbove s :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in right-order-topologies: reverse-well-ordered implies countable-cofinal-below
example (X : Type u) [LinearOrder X] [h_reverse_well_ordered : WellFoundedGT X] : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_wellFoundedGT
-- Implication in right-order-topologies: embeds-in-reals implies countable-cofinal
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
-- Implication in right-order-topologies: embeds-in-reals implies countable-coinitial
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
-- Implication in right-order-topologies: countable-bounded implies nonempty
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) : Nonempty X :=
    TopologyByExample.RightOrderTopologies.nonempty_of_countable_bddAbove h_countable_bounded
-- Family value right-order-topologies/compact: compact = true when has-bot
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) :
    CompactSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- Family value right-order-topologies/countable: countable = true when countable
example (X : Type u) [LinearOrder X] [h_countable : Countable X] :
    Countable (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.countable
-- Family value right-order-topologies/first-countable: first-countable = true when countable-cofinal-below
example (X : Type u) [LinearOrder X] (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    FirstCountableTopology (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- Family value right-order-topologies/hereditarily-connected: hereditarily-connected = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- Family value right-order-topologies/nonempty: nonempty = true when nonempty
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] :
    Nonempty (Topology.WithUpper X) :=
    inferInstance
-- Family value right-order-topologies/not-countably-compact: countably-compact = false when nonempty, no-bot, countable-coinitial
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] [h_no_bot : NoMinOrder X] (h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- Family value right-order-topologies/not-countably-metacompact: countably-metacompact = false when nonempty, no-bot, countable-coinitial
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] [h_no_bot : NoMinOrder X] (h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- Family value right-order-topologies/not-scattered: scattered = false when not-reverse-well-ordered
example (X : Type u) [LinearOrder X] (h_not_reverse_well_ordered : ¬WellFoundedGT X) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- Family value right-order-topologies/not-second-category: second-category = false when no-top, countable-cofinal
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y) :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) :=
    TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- Family value right-order-topologies/not-separable: separable = false when no-top, countable-bounded
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_separableSpace h_countable_bounded
-- Family value right-order-topologies/not-subsingleton: subsingleton = false when nontrivial
example (X : Type u) [LinearOrder X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_subsingleton
-- Family value right-order-topologies/scattered: scattered = true when reverse-well-ordered
example (X : Type u) [LinearOrder X] [h_reverse_well_ordered : WellFoundedGT X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.scatteredSpace
-- Family value right-order-topologies/second-category: second-category = true when countable-bounded
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- Family value right-order-topologies/second-countable: second-countable = true when embeds-in-reals
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- Family value right-order-topologies/t0: t0 = true
example (X : Type u) [LinearOrder X] :
    T0Space (Topology.WithUpper X) :=
    inferInstance
-- Family value right-order-topologies/weakly-locally-compact: weakly-locally-compact = true
example (X : Type u) [LinearOrder X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- Result right-order-topologies/open-sets-chain: The open sets form a chain
noncomputable example := @Topology.IsUpper.isChain_isOpen
assert_standard_axioms Topology.IsUpper.isChain_isOpen
-- Result right-order-topologies/open-upper-sets: Which upper sets are open
noncomputable example := @Topology.IsUpper.isOpen_iff_of_isUpperSet
assert_standard_axioms Topology.IsUpper.isOpen_iff_of_isUpperSet
-- Result right-order-topologies/closure-of-point: The closure of a point $x$ is $\{y : y \le x\}$
noncomputable example := @Topology.IsUpper.specializes_iff
assert_standard_axioms Topology.IsUpper.specializes_iff
-- Result right-order-topologies/open-sets-meet: Any two nonempty open sets meet
noncomputable example := @Topology.IsUpper.inter_nonempty_of_isOpen
assert_standard_axioms Topology.IsUpper.inter_nonempty_of_isOpen
-- Result right-order-topologies/maps-to-hausdorff-constant: Continuous maps into Hausdorff spaces are constant
noncomputable example := @Topology.IsUpper.eq_of_continuous
assert_standard_axioms Topology.IsUpper.eq_of_continuous
-- Result right-order-topologies/closed-rays-compact: Closed rays are compact
noncomputable example := @Topology.IsUpper.isCompact_Ici
assert_standard_axioms Topology.IsUpper.isCompact_Ici
-- Result right-order-topologies/compact-iff: Compact if and only if empty or with a least element
noncomputable example := @Topology.IsUpper.compactSpace_iff
assert_standard_axioms Topology.IsUpper.compactSpace_iff
-- Result right-order-topologies/countably-compact-iff: When the space is countably compact
noncomputable example := @Topology.IsUpper.countablyCompactSpace_iff
assert_standard_axioms Topology.IsUpper.countablyCompactSpace_iff
-- Result right-order-topologies/lindelof-iff: Lindelöf if and only if there is a countable coinitial subset
noncomputable example := @Topology.IsUpper.lindelofSpace_iff
assert_standard_axioms Topology.IsUpper.lindelofSpace_iff
-- Result right-order-topologies/first-countable-iff: When the space is first countable
noncomputable example := @Topology.IsUpper.firstCountableTopology_iff
assert_standard_axioms Topology.IsUpper.firstCountableTopology_iff
-- Result right-order-topologies/separable-iff: Separable if and only if there is a countable cofinal subset
noncomputable example := @Topology.IsUpper.separableSpace_iff
assert_standard_axioms Topology.IsUpper.separableSpace_iff
-- Result right-order-topologies/second-category-iff: Of second category if and only if countable sets are bounded
noncomputable example := @Topology.IsUpper.not_isMeagre_univ_iff
assert_standard_axioms Topology.IsUpper.not_isMeagre_univ_iff
-- Result right-order-topologies/scattered-iff: Scattered if and only if every nonempty subset has a greatest element
noncomputable example := @Topology.IsUpper.scatteredSpace_iff
assert_standard_axioms Topology.IsUpper.scatteredSpace_iff

/-! ## Members of families: the witness satisfies the hypothesis, and each value taken from the family holds for every parameter satisfying the hypothesis -/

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
-- closed-ray-omega-one: separable = false, from closed-ray-topologies/not-separable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet X)) := by
  exact TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded
-- closed-ray-omega-one: t0 = true, from closed-ray-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    T0Space (Topology.WithUpperSet X) := by
  exact inferInstance
-- member cocountable-reals of cocountable-topology: hypothesis uncountable; witness X := ℝ
example : Uncountable ℝ :=
    TopologyByExample.CocountableReal.uncountable
-- cocountable-reals: anticompact = true, from cocountable-topology/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.anticompactSpace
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
-- cocountable-reals: separable = false, from cocountable-topology/not-separable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_separableSpace
-- cocountable-reals: second-category = true, from cocountable-topology/second-category, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.CocountableTopology X)) := by
  exact TopologyByExample.CocountableTopology.not_isMeagre_univ
-- cocountable-reals: t1 = true, from cocountable-topology/t1, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    T1Space (TopologyByExample.CocountableTopology X) := by
  exact TopologyByExample.CocountableTopology.t1Space
-- member cofinite-naturals of cofinite-topology: hypothesis countable, infinite; witness X := ℕ
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- cofinite-naturals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    PreconnectedSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: countable = true, from cofinite-topology/countable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.countable
-- cofinite-naturals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    PreirreducibleSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-naturals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-naturals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-naturals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-naturals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(T2Space (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-naturals: path-connected = false, from cofinite-topology/not-path-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology X)) := by
  exact fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined
-- cofinite-naturals: second-countable = true, from cofinite-topology/second-countable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    SecondCountableTopology (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.secondCountableTopology
-- cofinite-naturals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-naturals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-naturals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- member cofinite-reals of cofinite-topology: hypothesis continuum; witness X := ℝ
example : 𝔠 ≤ #ℝ :=
    TopologyByExample.CofiniteReal.continuum_le
-- cofinite-reals: arc-connected = true, from cofinite-topology/arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.ArcConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- cofinite-reals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-reals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreconnectedSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-reals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreirreducibleSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-reals: locally-arc-connected = true, from cofinite-topology/locally-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- cofinite-reals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-reals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-reals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nonempty (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-reals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-reals: first-countable = false, from cofinite-topology/not-first-countable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(FirstCountableTopology (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- cofinite-reals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(T2Space (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-reals: second-category = true, from cofinite-topology/second-category, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- cofinite-reals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-reals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-reals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- member countable-limit-ordinal of countable-ordinal-spaces: hypothesis countable, above-omega, limit; witness α := (Ordinal.omega0 * 2 : Ordinal.{0})
example : Countable (Set.Iio ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.countable_Iio_omega0_mul_two
example : Ordinal.omega0 < ((Ordinal.omega0 * 2 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.omega0_lt_omega0_mul_two
example : (Order.IsSuccLimit ((Ordinal.omega0 * 2 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.isSuccLimit_omega0_mul_two
-- countable-limit-ordinal: countable = true, from countable-ordinal-spaces/countable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    Countable (Set.Iio α) := by
  exact inferInstance
-- countable-limit-ordinal: linearly-orderable = true, from countable-ordinal-spaces/linearly-orderable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ∃ o : LinearOrder (Set.Iio α), letI := o; OrderTopology (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.linearlyOrderable
-- countable-limit-ordinal: nonempty = true, from countable-ordinal-spaces/nonempty, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    Nonempty (Set.Iio α) := by
  exact ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- countable-limit-ordinal: compact = false, from countable-ordinal-spaces/not-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ¬(CompactSpace (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_compactSpace h_limit
-- countable-limit-ordinal: discrete = false, from countable-ordinal-spaces/not-discrete, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    ¬(DiscreteTopology (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- countable-limit-ordinal: scattered = true, from countable-ordinal-spaces/scattered, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    TopologyByExample.ScatteredSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.scatteredSpace
-- countable-limit-ordinal: weakly-locally-compact = true, from countable-ordinal-spaces/weakly-locally-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_limit : (Order.IsSuccLimit α)) :
    WeaklyLocallyCompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- member countable-successor-ordinal of countable-ordinal-spaces: hypothesis countable, above-omega, successor; witness α := (Ordinal.omega0 + 1 : Ordinal.{0})
example : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
example : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
example : ¬Order.IsSuccLimit ((Ordinal.omega0 + 1 : Ordinal.{0})) :=
    TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
-- countable-successor-ordinal: compact = true, from countable-ordinal-spaces/compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    CompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.compactSpace h_successor
-- countable-successor-ordinal: countable = true, from countable-ordinal-spaces/countable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Countable (Set.Iio α) := by
  exact inferInstance
-- countable-successor-ordinal: linearly-orderable = true, from countable-ordinal-spaces/linearly-orderable, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ∃ o : LinearOrder (Set.Iio α), letI := o; OrderTopology (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.linearlyOrderable
-- countable-successor-ordinal: nonempty = true, from countable-ordinal-spaces/nonempty, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    Nonempty (Set.Iio α) := by
  exact ⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩
-- countable-successor-ordinal: discrete = false, from countable-ordinal-spaces/not-discrete, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    ¬(DiscreteTopology (Set.Iio α)) := by
  exact TopologyByExample.OrdinalSpace.not_discreteTopology h_above_omega
-- countable-successor-ordinal: scattered = true, from countable-ordinal-spaces/scattered, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    TopologyByExample.ScatteredSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.scatteredSpace
-- countable-successor-ordinal: weakly-locally-compact = true, from countable-ordinal-spaces/weakly-locally-compact, for every parameter of the hypothesis
example (α : Ordinal.{0}) (h_countable : Countable (Set.Iio α)) (h_above_omega : Ordinal.omega0 < α) (h_successor : ¬Order.IsSuccLimit α) :
    WeaklyLocallyCompactSpace (Set.Iio α) := by
  exact TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
-- member discrete-naturals of discrete-spaces: hypothesis countable, infinite; witness X := ℕ
noncomputable example : TopologicalSpace ℕ := inferInstance
noncomputable example : DiscreteTopology ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- discrete-naturals: countable = true, from discrete-spaces/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable X := by
  exact inferInstance
-- discrete-naturals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-naturals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(Finite X) := by
  exact Infinite.not_finite
-- discrete-naturals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty X := by
  exact inferInstance
-- member discrete-ordinal-limit-successors of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
example : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
-- discrete-ordinal-limit-successors: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-ordinal-limit-successors: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-ordinal-limit-successors: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-ordinal-limit-successors: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- member discrete-power-set-reals of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
example : Uncountable TopologyByExample.DiscreteSourceCardinalities.PowerSetReals :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_uncountable
-- discrete-power-set-reals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-power-set-reals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-power-set-reals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-power-set-reals: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- member discrete-reals of discrete-spaces: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- discrete-reals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-reals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-reals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-reals: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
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
-- member finite-discrete of discrete-spaces: hypothesis finite, nontrivial; witness X := Bool
noncomputable example : TopologicalSpace Bool := inferInstance
noncomputable example : DiscreteTopology Bool := inferInstance
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- finite-discrete: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    DiscreteTopology X := by
  exact inferInstance
-- finite-discrete: finite = true, from discrete-spaces/finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Finite X := by
  exact inferInstance
-- finite-discrete: nonempty = true, from discrete-spaces/nonempty-nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- finite-discrete: subsingleton = false, from discrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- member fort-uncountable of fort-spaces: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- fort-uncountable: almost-discrete = true, from fort-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (OnePoint X) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FortSpaces.almostDiscreteSpace
-- fort-uncountable: compact = true, from fort-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    CompactSpace (OnePoint X) := by
  exact inferInstance
-- fort-uncountable: finite = false, from fort-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite (OnePoint X)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FortSpaces.not_finite
-- fort-uncountable: nonempty = true, from fort-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty (OnePoint X) := by
  exact inferInstance
-- fort-uncountable: first-countable = false, from fort-spaces/not-first-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (OnePoint X)) := by
  exact TopologyByExample.FortSpaces.not_firstCountableTopology
-- fort-uncountable: sequentially-compact = true, from fort-spaces/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    SeqCompactSpace (OnePoint X) := by
  exact TopologyByExample.FortSpaces.seqCompactSpace
-- fort-uncountable: t2 = true, from fort-spaces/t2, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    T2Space (OnePoint X) := by
  exact TopologyByExample.FortSpaces.t2Space
-- fort-uncountable: zero-dimensional = true, from fort-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (OnePoint X) := by
  exact TopologyByExample.FortSpaces.zeroDimensionalSpace
-- member fortissimo-aleph-one of fortissimo-spaces: hypothesis uncountable; witness X := TopologyByExample.FortissimoCardinalities.AlephOne
example : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne :=
    TopologyByExample.FortissimoCardinalities.alephOne_uncountable
-- fortissimo-aleph-one: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-aleph-one: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-aleph-one: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-aleph-one: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-aleph-one: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-aleph-one: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-aleph-one: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- member fortissimo-aleph-two of fortissimo-spaces: hypothesis uncountable; witness X := TopologyByExample.FortissimoCardinalities.AlephTwo
example : Uncountable TopologyByExample.FortissimoCardinalities.AlephTwo :=
    TopologyByExample.FortissimoCardinalities.alephTwo_uncountable
-- fortissimo-aleph-two: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-aleph-two: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-aleph-two: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-aleph-two: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-aleph-two: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-aleph-two: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-aleph-two: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- member fortissimo-uncountable of fortissimo-spaces: hypothesis uncountable; witness X := ℝ
example : Uncountable ℝ :=
    inferInstance
-- fortissimo-uncountable: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-uncountable: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-uncountable: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-uncountable: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-uncountable: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-uncountable: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-uncountable: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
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
-- member left-ray-omega-plus-one of right-order-topologies: hypothesis countable, has-bot, has-top, reverse-well-ordered, nontrivial; witness X := (WithTop ℕ)ᵒᵈ
noncomputable example : LinearOrder ((WithTop ℕ)ᵒᵈ) := inferInstance
example : Countable ((WithTop ℕ)ᵒᵈ) :=
    inferInstanceAs (Countable (WithTop ℕ))
example : ∃ x : ((WithTop ℕ)ᵒᵈ), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : ((WithTop ℕ)ᵒᵈ), IsTop x :=
    ⟨⊤, isTop_top⟩
example : WellFoundedGT ((WithTop ℕ)ᵒᵈ) :=
    inferInstance
example : Nontrivial ((WithTop ℕ)ᵒᵈ) :=
    inferInstanceAs (Nontrivial (WithTop ℕ))
-- left-ray-omega-plus-one: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- left-ray-omega-plus-one: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- left-ray-omega-plus-one: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- left-ray-omega-plus-one: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- left-ray-omega-plus-one: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- left-ray-omega-plus-one: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- left-ray-omega-plus-one: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- left-ray-omega-plus-one: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- left-ray-omega-plus-one: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- left-ray-omega-plus-one: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member line-countably-many-origins of lines-with-origins: hypothesis countable, infinite; witness I := ℕ
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- line-countably-many-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-countably-many-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-countably-many-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-countably-many-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-countably-many-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-countably-many-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-countably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-countably-many-origins: countably-paracompact = false, from lines-with-origins/not-countably-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- line-countably-many-origins: locally-relatively-compact = false, from lines-with-origins/not-locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- line-countably-many-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-countably-many-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-countably-many-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-countably-many-origins: second-countable = true, from lines-with-origins/second-countable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.secondCountableTopology
-- line-countably-many-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-countably-many-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- member line-two-origins of lines-with-origins: hypothesis finite, nontrivial; witness I := Bool
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- line-two-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-two-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-two-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-two-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-two-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-two-origins: locally-relatively-compact = true, from lines-with-origins/locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyRelativelyCompactSpace
-- line-two-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-two-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-two-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-two-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-two-origins: paracompact = true, from lines-with-origins/paracompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ParacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.paracompactSpace
-- line-two-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-two-origins: second-countable = true, from lines-with-origins/second-countable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) := by
  have h_countable : Countable I := inferInstance
  exact TopologyByExample.LineWithOrigins.secondCountableTopology
-- line-two-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-two-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- member line-uncountably-many-origins of lines-with-origins: hypothesis uncountable; witness I := ℝ
example : Uncountable ℝ :=
    inferInstance
-- line-uncountably-many-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-uncountably-many-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-uncountably-many-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-uncountably-many-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-uncountably-many-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-uncountably-many-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-uncountably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-uncountably-many-origins: countable-extent = false, from lines-with-origins/not-countable-extent, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(∀ s : Set (TopologyByExample.LineWithOrigins I), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.LineWithOrigins.not_countableExtent
-- line-uncountably-many-origins: countably-paracompact = false, from lines-with-origins/not-countably-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- line-uncountably-many-origins: locally-relatively-compact = false, from lines-with-origins/not-locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- line-uncountably-many-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-uncountably-many-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-uncountably-many-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-uncountably-many-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-uncountably-many-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- member particular-point-countable of particular-point-topologies: hypothesis countable, infinite; witness X := ℕ
noncomputable example : TopologicalSpace ℕ := inferInstance
noncomputable example : DiscreteTopology ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- particular-point-countable: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: countable = true, from particular-point-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-countable: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: finite = false, from particular-point-topologies/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) := by
  exact Infinite.not_finite
-- particular-point-countable: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: countably-metacompact = false, from particular-point-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- particular-point-countable: limit-point-compact = false, from particular-point-topologies/not-limit-point-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- particular-point-countable: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- member particular-point-finite of particular-point-topologies: hypothesis finite, nontrivial; witness X := Bool
noncomputable example : TopologicalSpace Bool := inferInstance
noncomputable example : DiscreteTopology Bool := inferInstance
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- particular-point-finite: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: finite = true, from particular-point-topologies/finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Finite (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-finite: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: ultraconnected = false, from particular-point-topologies/not-ultraconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology
-- particular-point-finite: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- member particular-point-uncountable of particular-point-topologies: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- particular-point-uncountable: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-uncountable: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: finite = false, from particular-point-topologies/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- particular-point-uncountable: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: countably-metacompact = false, from particular-point-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- particular-point-uncountable: limit-point-compact = false, from particular-point-topologies/not-limit-point-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- particular-point-uncountable: lindelof = false, from particular-point-topologies/not-lindelof, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(LindelofSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology
-- particular-point-uncountable: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: countable = false, from particular-point-topologies/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.ClosedExtension X)) := by
  exact not_countable
-- member right-order-bounded-real of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := WithTop ℕ
noncomputable example : LinearOrder (WithTop ℕ) := inferInstance
example : ∃ x : (WithTop ℕ), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (WithTop ℕ), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (WithTop ℕ) :=
    TopologyByExample.RightOrderTopologies.withTopNat_not_wellFoundedGT
example : ∃ f : (WithTop ℕ) → ℝ, StrictMono f :=
    TopologyByExample.RightOrderTopologies.withTopNat_exists_strictMono
-- right-order-bounded-real: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-bounded-real: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-bounded-real: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-bounded-real: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-bounded-real: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-bounded-real: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-bounded-real: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-bounded-real: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-naturals of right-order-topologies: hypothesis countable, has-bot, no-top, nontrivial; witness X := ℕ
noncomputable example : LinearOrder ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : ∃ x : ℕ, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : NoMaxOrder ℕ :=
    inferInstance
example : Nontrivial ℕ :=
    inferInstance
-- right-order-naturals: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-naturals: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-naturals: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-naturals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-naturals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-naturals: second-category = false, from right-order-topologies/not-second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) := by
  have h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- right-order-naturals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-naturals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-naturals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-omega-one of right-order-topologies: hypothesis has-bot, no-top, countable-bounded, countable-cofinal-below; witness X := TopologyByExample.OmegaOne
noncomputable example : LinearOrder TopologyByExample.OmegaOne := inferInstance
example : ∃ x : TopologyByExample.OmegaOne, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : NoMaxOrder TopologyByExample.OmegaOne :=
    inferInstance
example : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s :=
    fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
example : ∀ x : TopologyByExample.OmegaOne, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    TopologyByExample.RightOrderTopologies.omegaOne_countableCofinalBelow
-- right-order-omega-one: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-omega-one: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    FirstCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-omega-one: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-omega-one: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-omega-one: separable = false, from right-order-topologies/not-separable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_separableSpace h_countable_bounded
-- right-order-omega-one: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-omega-one: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-omega-one: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-omega-plus-one-plus-reverse-omega of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder
noncomputable example : LinearOrder TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder := inferInstance
example : ∃ x : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder, IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_not_wellFoundedGT
example : ∃ f : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder → ℝ, StrictMono f :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_embeds_real
-- right-order-omega-plus-one-plus-reverse-omega: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-omega-plus-one-plus-reverse-omega: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-omega-plus-one-plus-reverse-omega: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-omega-plus-one-plus-reverse-omega: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-omega-plus-one-plus-reverse-omega: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-omega-plus-one-plus-reverse-omega: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-omega-plus-one-plus-reverse-omega: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-omega-plus-one-plus-reverse-omega: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-rational-unit-interval of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := Icc (0 : ℚ) 1
noncomputable example : LinearOrder (Icc (0 : ℚ) 1) := inferInstance
example : ∃ x : (Icc (0 : ℚ) 1), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (Icc (0 : ℚ) 1), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (Icc (0 : ℚ) 1) :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
example : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f :=
    TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
-- right-order-rational-unit-interval: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-rational-unit-interval: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-rational-unit-interval: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-rational-unit-interval: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-rational-unit-interval: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-rational-unit-interval: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-rational-unit-interval: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-rational-unit-interval: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-reals of right-order-topologies: hypothesis no-bot, no-top, embeds-in-reals, nontrivial; witness X := ℝ
noncomputable example : LinearOrder ℝ := inferInstance
example : NoMinOrder ℝ :=
    inferInstance
example : NoMaxOrder ℝ :=
    inferInstance
example : ∃ f : ℝ → ℝ, StrictMono f :=
    ⟨id, strictMono_id⟩
example : Nontrivial ℝ :=
    inferInstance
-- right-order-reals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- right-order-reals: countably-compact = false, from right-order-topologies/not-countably-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- right-order-reals: countably-metacompact = false, from right-order-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- right-order-reals: second-category = false, from right-order-topologies/not-second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) := by
  have h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- right-order-reals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reals: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-reals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-reverse-naturals of right-order-topologies: hypothesis countable, no-bot, reverse-well-ordered, nontrivial; witness X := ℕᵒᵈ
noncomputable example : LinearOrder ℕᵒᵈ := inferInstance
example : Countable ℕᵒᵈ :=
    inferInstanceAs (Countable ℕ)
example : NoMinOrder ℕᵒᵈ :=
    inferInstance
example : WellFoundedGT ℕᵒᵈ :=
    inferInstance
example : Nontrivial ℕᵒᵈ :=
    inferInstanceAs (Nontrivial ℕ)
-- right-order-reverse-naturals: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-reverse-naturals: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-reverse-naturals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reverse-naturals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- right-order-reverse-naturals: countably-compact = false, from right-order-topologies/not-countably-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- right-order-reverse-naturals: countably-metacompact = false, from right-order-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- right-order-reverse-naturals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reverse-naturals: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- right-order-reverse-naturals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reverse-naturals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-reverse-well-ordered of right-order-topologies: hypothesis countable, has-bot, reverse-well-ordered, nontrivial; witness X := Fin 3
noncomputable example : LinearOrder (Fin 3) := inferInstance
example : Countable (Fin 3) :=
    inferInstance
example : ∃ x : (Fin 3), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : WellFoundedGT (Fin 3) :=
    inferInstance
example : Nontrivial (Fin 3) :=
    inferInstance
-- right-order-reverse-well-ordered: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-reverse-well-ordered: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-reverse-well-ordered: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-reverse-well-ordered: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reverse-well-ordered: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-reverse-well-ordered: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reverse-well-ordered: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- right-order-reverse-well-ordered: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reverse-well-ordered: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- member right-order-unit-interval of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := Icc (0 : ℝ) 1
noncomputable example : LinearOrder (Icc (0 : ℝ) 1) := inferInstance
example : ∃ x : (Icc (0 : ℝ) 1), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (Icc (0 : ℝ) 1), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (Icc (0 : ℝ) 1) :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℝ
example : ∃ f : (Icc (0 : ℝ) 1) → ℝ, StrictMono f :=
    ⟨Subtype.val, fun _ _ h => h⟩
-- right-order-unit-interval: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-unit-interval: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-unit-interval: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-unit-interval: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-unit-interval: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-unit-interval: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-unit-interval: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-unit-interval: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace

/-! ## Theorems with status `lean` -/

-- alexandrov-implies-first-countable: Alexandrov spaces are first countable
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance
-- alexandrov-implies-locally-compact: Alexandrov spaces are locally compact
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance
-- alexandrov-implies-locally-path-connected: Alexandrov spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- alexandrov-t1-implies-discrete: Alexandrov T₁ spaces are discrete
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
-- almost-discrete-countable-chain-condition-implies-countable: Almost discrete spaces satisfying the countable chain condition are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2
-- almost-discrete-implies-completely-normal: Almost discrete spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace
-- almost-discrete-implies-scattered: Almost discrete spaces are scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.AlmostDiscreteSpace.scatteredSpace
-- almost-discrete-not-semiregular-implies-extremally-disconnected: Almost discrete spaces that are not semiregular are extremally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace h2
-- anticompact-compact-implies-finite: Anticompact compact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite
-- anticompact-sigma-compact-implies-countable: Anticompact σ-compact spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable
-- anticompact-t1-implies-sequentially-discrete: Anticompact T₁ spaces are sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace
-- arc-connected-implies-path-connected: Arc connected spaces are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- arc-connected-scattered-implies-subsingleton: Arc-connected scattered spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_scatteredSpace
-- baire-continuous-surjection: A space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire
noncomputable example := @TopologyByExample.baireSpace_of_continuous_of_surjective
assert_standard_axioms TopologyByExample.baireSpace_of_continuous_of_surjective
-- baire-dense-open-subspace: A space with a dense open Baire subspace is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_isOpen_of_dense
assert_standard_axioms TopologyByExample.baireSpace_of_isOpen_of_dense
-- baire-dense-subspace: A space with a dense Baire subspace is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_dense
assert_standard_axioms TopologyByExample.baireSpace_of_dense
-- baire-finer-topology: A finer topology whose nonempty open sets contain nonempty open sets of a Baire topology is Baire
noncomputable example := @TopologyByExample.baireSpace_of_le
assert_standard_axioms TopologyByExample.baireSpace_of_le
-- baire-nonempty-implies-second-category: A nonempty Baire space is of second category
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace
-- baire-not-second-category-implies-subsingleton: A Baire space that is not of second category has at most one point
example (X : Type u) [TopologicalSpace X] [BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)
-- biconnected-arc-connected-implies-subsingleton: Arc-connected biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_arcConnectedSpace
-- biconnected-continuous-images-real-functions: Real functions on images of locally connected spaces in biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
assert_standard_axioms TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
-- biconnected-iff-at-most-three-in-hereditarily-connected-spaces: Biconnectedness in hereditarily connected spaces
noncomputable example := @TopologyByExample.biconnectedSpace_iff_finite_card_le_three
assert_standard_axioms TopologyByExample.biconnectedSpace_iff_finite_card_le_three
-- biconnected-implies-connected: Biconnected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- biconnected-locally-arc-connected-implies-discrete: Locally arc-connected biconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyArcConnectedSpace
-- biconnected-locally-connected-implies-strongly-connected: Locally connected biconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
-- biconnected-not-t0-implies-finite: Biconnected spaces that are not T₀ are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2
-- biconnected-path-connected-implies-strongly-connected: Path-connected biconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
-- biconnected-product-has-subsingleton-factor: A biconnected product has a factor with at most one point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.BiconnectedSpace (X × Y)) → (Subsingleton X) ∨ (Subsingleton Y)) :=
    fun _ ↦ TopologyByExample.subsingleton_or_subsingleton_of_biconnected_prod
-- biconnected-t2-implies-totally-path-disconnected: Hausdorff biconnected spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace
-- biconnected-t2-locally-connected-implies-subsingleton: Locally connected Hausdorff biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
-- bounded-countable-sets-omega-bounded: A linear order whose countable sets are bounded above is ω-bounded if its closed intervals are compact
noncomputable example := @TopologyByExample.omegaBounded_of_countable_bddAbove
assert_standard_axioms TopologyByExample.omegaBounded_of_countable_bddAbove
-- bounded-countable-sets-sequentially-compact-order: A first countable space with a linear order whose closed intervals are compact and whose countable sets are bounded is sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
assert_standard_axioms TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
-- cardinality-c-implies-cardinality-at-most-2-to-c: Every space of cardinality $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_atMost h1
-- cardinality-c-implies-not-cardinality-less-than-c: A space of cardinality $\mathfrak{c}$ does not have cardinality less than $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1
-- cardinality-less-than-c-implies-cardinality-at-most-2-to-c: Every space of cardinality less than the continuum has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityLessThanContinuum_atMost h1
-- ch-implies-tower-number-aleph-one: The continuum hypothesis implies $\mathfrak{t} = \aleph_1$
noncomputable example := @TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
assert_standard_axioms TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
-- closed-discrete-continuum-implies-not-countable-extent: A space with a closed discrete subset of cardinality $\mathfrak{c}$ does not have countable extent
example (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1
-- closed-discrete-countable-complement-implies-countably-metacompact: A closed discrete remainder with countable complement gives countable metacompactness
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
-- closed-discrete-isolated-not-pseudocompact: A space with an infinite closed set of isolated points is not pseudocompact
noncomputable example := @TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
assert_standard_axioms TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
-- closed-discrete-locally-compact-complement-implies-countably-metacompact: A locally compact second countable open part with closed discrete remainder gives countable metacompactness
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
-- closed-extension-alexandrov: The closed extension of an Alexandrov space is Alexandrov
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.instAlexandrovDiscrete
-- closed-extension-cardinality-at-most-2-to-c: A closed extension of a space of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedExtension X) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_closedExtension h1
-- closed-extension-cardinality-c: A closed extension preserves continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedExtension X) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.closedExtension h1
-- closed-extension-cardinality-less-than-c: A closed extension preserves cardinality smaller than continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedExtension X) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.closedExtension_less h1
-- closed-extension-closed-subspace: A space is a closed subspace of its closed extension
noncomputable example := @TopologyByExample.ClosedExtension.isClosedEmbedding_some
assert_standard_axioms TopologyByExample.ClosedExtension.isClosedEmbedding_some
-- closed-extension-compact: A closed extension is compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CompactSpace X) :=
    TopologyByExample.ClosedExtension.compactSpace_iff
-- closed-extension-countably-compact: A closed extension is countably compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.ClosedExtension.countablyCompactSpace_iff
-- closed-extension-dispersion-point: The closed extension has a dispersion point iff the space is totally disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X)) → (TotallyDisconnectedSpace X)) :=
    ⟨TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr, TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mp⟩
-- closed-extension-first-countable: A closed extension is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.ClosedExtension.firstCountableTopology_iff
-- closed-extension-hereditarily-connected: A closed extension is hereditarily connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
    TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff
-- closed-extension-hyperconnected: A closed extension is hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((PreirreducibleSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.instPreirreducibleSpace
-- closed-extension-isolated-point: A closed extension has an isolated point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.hasIsolatedPoint
-- closed-extension-lindelof: A closed extension is Lindelöf iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (LindelofSpace X) :=
    TopologyByExample.ClosedExtension.lindelofSpace_iff
-- closed-extension-locally-path-connected: A closed extension is locally path connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-not-normal: The closed extension of a T₁ space with at least two points is not normal
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((T1Space X) → (NormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    fun _ ↦ TopologyByExample.ClosedExtension.not_normalSpace
-- closed-extension-not-perfectly-normal: The closed extension of a nonempty space is not perfectly normal
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_perfectlyNormalSpace
-- closed-extension-not-r0: The closed extension of a nonempty space is not R₀
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((R0Space (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_r0Space
-- closed-extension-not-regular: The closed extension of a nonempty space is not regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_regularSpace
-- closed-extension-not-t2: The closed extension of a nonempty space is not Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_t2Space
-- closed-extension-not-totally-disconnected: The closed extension of a nonempty space is not totally disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_totallyDisconnectedSpace
-- closed-extension-not-totally-separated: The closed extension of a nonempty space is not totally separated
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_totallySeparatedSpace
-- closed-extension-not-zero-dimensional: The closed extension of a nonempty space is not zero-dimensional
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_zeroDimensionalSpace
-- closed-extension-path-connected: A closed extension is path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-point-dense: The new point of a closed extension is dense
noncomputable example := @TopologyByExample.ClosedExtension.dense_singleton_point
assert_standard_axioms TopologyByExample.ClosedExtension.dense_singleton_point
-- closed-extension-scattered: A closed extension is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.ClosedExtension.scatteredSpace_iff
-- closed-extension-second-countable: A closed extension is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.ClosedExtension.secondCountableTopology_iff
-- closed-extension-separable: A closed extension is separable
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-sequentially-compact: A closed extension is sequentially compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.ClosedExtension.seqCompactSpace_iff
-- closed-extension-sigma-compact: A closed extension is σ-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.ClosedExtension.sigmaCompactSpace_iff
-- closed-extension-t0: The closed extension is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.ClosedExtension X)) ↔ (T0Space X) :=
    TopologyByExample.ClosedExtension.t0Space_iff
-- closed-extension-ultraconnected: A closed extension is ultraconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
    TopologyByExample.ClosedExtension.ultraconnectedSpace_iff
-- closed-extension-weakly-locally-compact: A closed extension is weakly locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (WeaklyLocallyCompactSpace X) :=
    TopologyByExample.ClosedExtension.weaklyLocallyCompactSpace_iff
-- closed-gdelta-implies-countably-metacompact: Spaces whose closed sets are G-delta are countably metacompact
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
-- closed-not-g-delta-not-perfectly-normal: A space with a closed set that is not a $G_\delta$ set is not perfectly normal
noncomputable example := @TopologyByExample.not_perfectlyNormalSpace_of_isClosed
assert_standard_axioms TopologyByExample.not_perfectlyNormalSpace_of_isClosed
-- closed-subspace-fully-t4: Closed subspaces of fully T₄ spaces are fully T₄
noncomputable example := @TopologyByExample.fullyT4Space_of_isClosedEmbedding
assert_standard_axioms TopologyByExample.fullyT4Space_of_isClosedEmbedding
-- closed-subspace-normal: Closed subspaces of normal spaces are normal
noncomputable example := @Topology.IsClosedEmbedding.normalSpace
assert_standard_axioms Topology.IsClosedEmbedding.normalSpace
-- closed-subspace-paracompact: Closed subspaces of paracompact spaces are paracompact
noncomputable example := @Topology.IsClosedEmbedding.paracompactSpace
assert_standard_axioms Topology.IsClosedEmbedding.paracompactSpace
-- closure-neighbourhood-regular-open: If the closure of every neighbourhood of $x$ is a neighbourhood of $y$, every regular open set containing $x$ contains $y$
noncomputable example := @TopologyByExample.closure_mem_nhds_consequences
assert_standard_axioms TopologyByExample.closure_mem_nhds_consequences
-- closures-of-open-sets-meet: If the closures of any two nonempty open sets meet, the space is connected and is Urysohn only if it has at most one point
noncomputable example := @TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
assert_standard_axioms TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
-- collapse-baire: Collapsing a closed set with empty interior in a Baire space gives a Baire space
noncomputable example := @TopologyByExample.Collapse.baireSpace
assert_standard_axioms TopologyByExample.Collapse.baireSpace
-- collapse-closed-metrizable: Collapsing a closed subset of a metrizable space gives a T₁, perfectly normal, paracompact space
noncomputable example := @TopologyByExample.Collapse.metrizable_collapse
assert_standard_axioms TopologyByExample.Collapse.metrizable_collapse
-- collapse-not-first-countable: Collapsing a set containing an infinite closed discrete set of non-interior points destroys first countability
noncomputable example := @TopologyByExample.Collapse.not_firstCountableTopology
assert_standard_axioms TopologyByExample.Collapse.not_firstCountableTopology
-- compact-clopen-union-separated: In a regular space, the union of a compact set and a clopen set can be separated from a disjoint closed set
noncomputable example := @TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen
assert_standard_axioms TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen
-- compact-countable-implies-sequentially-compact: Countable compact spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable
-- compact-implies-countably-compact: Compact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
-- compact-implies-locally-relatively-compact: Compact spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance
-- compact-implies-paracompact: Compact spaces are paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
-- compact-implies-sigma-compact: Compact spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
-- compact-implies-weakly-locally-compact: Compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- compact-linearly-orderable-implies-complete-linearly-orderable: Nonempty compact linearly orderable spaces are completely linearly orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, letI := o; OrderTopology X) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X :=
    TopologyByExample.exists_completeLinearOrder_of_compactSpace h2
-- compact-preimage-point-neighbourhoods: Neighbourhoods of the only preimage of a point under a map from a compact space
noncomputable example := @TopologyByExample.nhds_eq_comap_of_preimage_singleton
assert_standard_axioms TopologyByExample.nhds_eq_comap_of_preimage_singleton
-- compact-t2-component-quasi-component: In a compact Hausdorff space the component of a point is the intersection of the clopen sets containing it
noncomputable example := @connectedComponent_eq_iInter_isClopen
assert_standard_axioms connectedComponent_eq_iInter_isClopen
-- compact-t2-implies-normal: Compact Hausdorff spaces are normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
-- compact-ultraconnected-implies-sequentially-compact: Compact ultraconnected spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace
-- complete-linearly-orderable-implies-compact: Completely linearly orderable spaces are compact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_exists_completeLinearOrder h1
-- complete-linearly-orderable-implies-linearly-orderable: Completely linearly orderable spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder X, letI := o; OrderTopology X :=
    TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1
-- completely-metrizable-implies-baire: Completely metrizable spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
-- completely-metrizable-implies-metrizable: Completely metrizable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
-- completely-metrizable-subspace-g-delta: A completely metrizable subspace of a metrizable space is a $G_\delta$ set
noncomputable example := @TopologyByExample.isGδ_range_of_isEmbedding
assert_standard_axioms TopologyByExample.isGδ_range_of_isEmbedding
-- completely-metrizable-union: A metrizable space that is the union of two completely metrizable subspaces is completely metrizable
noncomputable example := @TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ
assert_standard_axioms TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ
-- completely-normal-implies-normal: Completely normal spaces are normal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
-- completely-regular-implies-regular: Completely regular spaces are regular
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
-- completely-regular-t0-implies-functionally-hausdorff: Completely regular T₀ spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
-- conditionally-complete-order-compact-intervals: Closed intervals of a conditionally complete linear order are compact
noncomputable example := @ConditionallyCompleteLinearOrder.toCompactIccSpace
assert_standard_axioms ConditionallyCompleteLinearOrder.toCompactIccSpace
-- connected-countable-implies-strongly-connected: Countable connected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable
-- connected-less-than-continuum-implies-strongly-connected: Connected spaces smaller than continuum are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2
-- connected-locally-arc-connected-hausdorff-implies-arc-connected: Connected locally arc connected Hausdorff spaces are arc connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected
-- connected-locally-path-connected-implies-path-connected: Connected, locally path connected spaces are path connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace
-- connected-totally-disconnected-implies-discrete: Connected, totally disconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace
-- connected-totally-disconnected-implies-subsingleton: Connected, totally disconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected
-- connected-zero-dimensional-implies-indiscrete: Connected, zero-dimensional spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace
-- continuous-image-compact: Continuous images of compact spaces are compact
noncomputable example := @Function.Surjective.compactSpace
assert_standard_axioms Function.Surjective.compactSpace
-- continuous-image-countable-chain-condition: Continuous images of spaces with the countable chain condition satisfy it
noncomputable example := @TopologyByExample.ccc_of_continuous_surjective
assert_standard_axioms TopologyByExample.ccc_of_continuous_surjective
-- continuous-image-countably-compact: Continuous images of countably compact sets are countably compact
noncomputable example := @IsCountablyCompact.image
assert_standard_axioms IsCountablyCompact.image
-- continuous-image-lindelof: Continuous images of Lindelöf spaces are Lindelöf
noncomputable example := @LindelofSpace.of_continuous_surjective
assert_standard_axioms LindelofSpace.of_continuous_surjective
-- continuous-image-separable: Continuous images of separable spaces are separable
noncomputable example := @DenseRange.separableSpace
assert_standard_axioms DenseRange.separableSpace
-- continuous-injection-of-reals-obstructs-biconnectedness: A continuous injection of the real line obstructs biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_continuous_injective_real
assert_standard_axioms TopologyByExample.not_biconnected_of_continuous_injective_real
-- continuous-map-normal-criterion: A space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal
noncomputable example := @Continuous.normalSpace_of_disjoint_closure_image
assert_standard_axioms Continuous.normalSpace_of_disjoint_closure_image
-- continuous-maps-into-hausdorff-biconnected-spaces: Continuous maps into Hausdorff biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.eq_of_continuous
assert_standard_axioms TopologyByExample.BiconnectedSpace.eq_of_continuous
-- continuum-above-aleph-two-implies-not-ch: If $\aleph_2<\mathfrak c$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_ch
-- continuum-above-aleph-two-implies-not-continuum-aleph-two: If $\aleph_2<\mathfrak c$, then $\mathfrak c\ne\aleph_2$.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_eq
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_eq
-- continuum-aleph-two-implies-not-ch: If $\mathfrak c=\aleph_2$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.aleph_two_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.aleph_two_implies_not_ch
-- continuum-power-aleph-one-implies-not-ch: If $2^{\aleph_1}=\mathfrak c$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
-- convex-set-path-connected: Two points of a convex set are joined by a path inside it
noncomputable example := @TopologyByExample.joinedIn_of_convex
assert_standard_axioms TopologyByExample.joinedIn_of_convex
-- countable-arc-connected-implies-subsingleton: Countable arc connected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_countable_of_arcConnectedSpace
-- countable-chain-condition-discrete-implies-countable: Discrete spaces satisfying the countable chain condition are countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
-- countable-chain-condition-sigma-locally-finite-base-implies-second-countable: A σ-locally finite base in a space with the countable chain condition is countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1
-- countable-complement-open-sets-obstruct-biconnectedness: Countable complements of open sets obstruct biconnectedness on an uncountable space
noncomputable example := @TopologyByExample.not_biconnected_of_countable_complements
assert_standard_axioms TopologyByExample.not_biconnected_of_countable_complements
-- countable-completely-regular-implies-zero-dimensional: Countable completely regular spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- countable-cover-by-half-open-intervals: Countably many half-open intervals cover a second countable linear order
noncomputable example := @TopologyByExample.exists_countable_forall_mem_Ico
assert_standard_axioms TopologyByExample.exists_countable_forall_mem_Ico
-- countable-dense-interval-arc: A closed interval with a countable order-dense subset is an arc
noncomputable example := @TopologyByExample.nonempty_homeomorph_Icc_of_countable_dense
assert_standard_axioms TopologyByExample.nonempty_homeomorph_Icc_of_countable_dense
-- countable-dense-intervals-first-countable: A linearly ordered space whose closed intervals have countable order-dense subsets is first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_dense
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_dense
-- countable-dense-intervals-path-connected: A conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected
noncomputable example := @TopologyByExample.pathPreconnectedSpace_of_countable_dense
assert_standard_axioms TopologyByExample.pathPreconnectedSpace_of_countable_dense
-- countable-first-countable-implies-second-countable: Countable first countable spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- countable-implies-cardinality-less-than-c: Every countable space has cardinality less than the continuum
example (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
-- countable-implies-lindelof: Countable spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
-- countable-implies-separable: Countable spaces are separable
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- countable-implies-sigma-compact: Countable spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_countable
-- countable-initial-segments-first-countable: Linear orders with successors and countable initial segments are first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_Iio
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_Iio
-- countable-path-images-obstruct-arcs: Countable path images obstruct arcs in nondiscrete spaces
noncomputable example := @TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
assert_standard_axioms TopologyByExample.not_arcConnectedSpace_and_not_locallyArcConnectedSpace_of_countable_ranges
-- countable-power-arc-connected-locally-arc-connected: Countable powers of arc-connected locally arc-connected spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace (ℕ → X))) :=
    fun h₁ h₂ ↦ @TopologyByExample.locallyArcConnectedSpace_pi ℕ (fun _ ↦ X) (fun _ ↦ inferInstance) (fun _ ↦ h₁) (fun _ ↦ h₂)
-- countable-power-arc-connected: Countable powers of arc connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace (ℕ → X) :=
    inferInstance
-- countable-power-cardinality-at-most-2-to-c: A countable power of a space of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (ℕ → X) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_power h1
-- countable-power-cardinality-c: Countable powers preserve continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (ℕ → X) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.power h1
-- countable-power-compact: A countable power is compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
    TopologyByExample.compactSpace_pi_nat_iff
-- countable-power-completely-metrizable: A countable power is completely metrizable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
    TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
-- countable-power-completely-normal: If a countable power is completely normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (ℕ → X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat
-- countable-power-completely-regular: A countable power is completely regular iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace (ℕ → X)) ↔ (CompletelyRegularSpace X) :=
    TopologyByExample.completelyRegularSpace_pi_nat_iff
-- countable-power-connected: A countable power is connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
    TopologyByExample.preconnectedSpace_pi_nat_iff
-- countable-power-countable-chain-condition: If a countable power satisfies the countable chain condition, so does the space
example (X : Type u) [TopologicalSpace X] :
    ((∀ S : Set (Set (ℕ → X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_pi_nat
-- countable-power-countably-compact: If a countable power is countably compact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CountablyCompactSpace (ℕ → X)) → (CountablyCompactSpace X)) :=
    fun _ ↦ TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat
-- countable-power-diagonal-embedding: A space embeds in its countable power as the constant sequences
noncomputable example := @TopologyByExample.isEmbedding_const_pi_nat
assert_standard_axioms TopologyByExample.isEmbedding_const_pi_nat
-- countable-power-discrete: A countable power is discrete iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) :=
    ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩
-- countable-power-first-countable: A countable power is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.firstCountableTopology_pi_nat_iff
-- countable-power-functionally-hausdorff: A countable power is functionally Hausdorff iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
    TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
-- countable-power-hyperconnected: A countable power is hyperconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace (ℕ → X)) ↔ (PreirreducibleSpace X) :=
    TopologyByExample.preirreducibleSpace_pi_nat_iff
-- countable-power-lindelof: If a countable power is Lindelöf, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LindelofSpace (ℕ → X)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat
-- countable-power-locally-connected: A countable power is locally connected iff the space is locally connected and connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-locally-path-connected: A countable power is locally path connected iff the space is locally path connected and path connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-metrizable: A countable power is metrizable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
    TopologyByExample.metrizableSpace_pi_nat_iff
-- countable-power-normal: If a countable power is normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (ℕ → X)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_pi_nat
-- countable-power-nyikos-example: The countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact
noncomputable example := @TopologyByExample.nyikos_pi_nat
assert_standard_axioms TopologyByExample.nyikos_pi_nat
-- countable-power-omega-bounded: A countable power of an ω-bounded space is ω-bounded
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s) :=
    TopologyByExample.omegaBounded_pi_nat h1
-- countable-power-path-connected: A countable power is path connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X) :=
    TopologyByExample.pathPreconnectedSpace_pi_nat_iff
-- countable-power-perfectly-normal: If a countable power is perfectly normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (ℕ → X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
-- countable-power-pseudocompact: If a countable power is pseudocompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (ℕ → X)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_pseudocompactSpace_pi_nat
-- countable-power-r0: A countable power is R₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (R0Space (ℕ → X)) ↔ (R0Space X) :=
    TopologyByExample.r0Space_pi_nat_iff
-- countable-power-regular: A countable power is regular iff the space is
example (X : Type u) [TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
    TopologyByExample.regularSpace_pi_nat_iff
-- countable-power-scattered: A countable power is scattered iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) :=
    ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩
-- countable-power-second-category: If a countable power is of second category, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((¬ IsMeagre (Set.univ : Set (ℕ → X))) → (¬ IsMeagre (Set.univ : Set X))) :=
    TopologyByExample.not_isMeagre_univ_of_pi_nat
-- countable-power-second-countable: A countable power is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.secondCountableTopology_pi_nat_iff
-- countable-power-semiregular: A countable power of a semiregular space is semiregular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiregularSpace (ℕ → X) :=
    TopologyByExample.semiregularSpace_pi_nat
-- countable-power-separable: A countable power is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_pi_nat_iff
-- countable-power-sequentially-compact: A countable power is sequentially compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.seqCompactSpace_pi_nat_iff
-- countable-power-sigma-compact: A countable power is σ-compact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) :=
    ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩
-- countable-power-square-and-power: A countable power is homeomorphic to its square and to its own countable power
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
-- countable-power-strongly-connected: A countable power is strongly connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) :=
    TopologyByExample.stronglyConnectedSpace_pi_nat_iff
-- countable-power-t0: A countable power is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (ℕ → X)) ↔ (T0Space X) :=
    TopologyByExample.t0Space_pi_nat_iff
-- countable-power-t1: A countable power is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
    TopologyByExample.t1Space_pi_nat_iff
-- countable-power-t2: A countable power is Hausdorff iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
    TopologyByExample.t2Space_pi_nat_iff
-- countable-power-totally-disconnected: A countable power is totally disconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) :=
    TopologyByExample.totallyDisconnectedSpace_pi_nat_iff
-- countable-power-totally-path-disconnected: A countable power is totally path disconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
    TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff
-- countable-power-totally-separated: A countable power is totally separated iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) :=
    TopologyByExample.totallySeparatedSpace_pi_nat_iff
-- countable-power-ultraconnected: A countable power is ultraconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
    TopologyByExample.ultraconnectedSpace_pi_nat_iff
-- countable-power-urysohn: A countable power is Urysohn iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T25Space (ℕ → X)) ↔ (T25Space X) :=
    TopologyByExample.t25Space_pi_nat_iff
-- countable-power-weakly-locally-compact: A countable power is weakly locally compact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) :=
    ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩
-- countable-power-zero-dimensional: A countable power is zero-dimensional iff the space is
example (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
    TopologyByExample.zeroDimensionalSpace_pi_nat_iff
-- countable-product-sequentially-compact: Countable products of sequentially compact spaces are sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_pi
assert_standard_axioms TopologyByExample.seqCompactSpace_pi
-- countable-t1-implies-metacompact: Countable T₁ spaces are metacompact
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_countable_of_t1Space
-- countable-t1-implies-totally-path-disconnected: Countable T₁ spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
-- countable-t1-normal-implies-perfectly-normal: Countable normal T₁ spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_countable
-- countable-t1-paths-constant: In a countable T₁ space only equal points are joined by a path
noncomputable example := @Joined.eq_of_countable
assert_standard_axioms Joined.eq_of_countable
-- countable-t1-second-category-implies-isolated-point: A countable T₁ space of second category has an isolated point
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3
-- countably-compact-fully-t4-implies-compact: Countably compact and fully T₄ implies compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
-- countably-compact-implies-countably-paracompact: Countably compact spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- countably-compact-implies-limit-point-compact: Countably compact spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace
-- countably-compact-implies-pseudocompact: Countably compact spaces are pseudocompact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
-- countably-compact-perfectly-normal-implies-first-countable: Countably compact perfectly normal spaces are first countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
-- countably-compact-regular-implies-baire: Countably compact regular spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace
-- countably-compact-set-plus-isolated-points-countably-paracompact: A countably compact set together with isolated points gives a countably paracompact space
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
-- countably-compact-set-point-disjoint-neighbourhoods: A countably compact set and a point with a countable neighbourhood base, separated from each point of the set, have disjoint neighbourhoods
noncomputable example := @IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint
assert_standard_axioms IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint
-- countably-compact-sigma-locally-finite-base-implies-second-countable: Countably compact spaces with a σ-locally finite base are second countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
-- countably-metacompact-decreasing-closed-sets: Open supersets of decreasing closed sets in countably metacompact spaces
noncomputable example := @TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
assert_standard_axioms TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
-- countably-paracompact-decreasing-closed-sets: Decreasing closed sets with empty intersection in a countably paracompact space
noncomputable example := @TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
assert_standard_axioms TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
-- countably-paracompact-hyperconnected-implies-countably-compact: Countably paracompact hyperconnected spaces are countably compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
-- countably-paracompact-implies-countably-metacompact: Countably paracompact implies countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
-- countably-paracompact-locally-finite-cover: A space covered by countably compact sets inside a locally finite family of open sets is countably paracompact
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_locallyFinite
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_locallyFinite
-- deleted-product-isolated-coordinates-metacompact: Deleted products of spaces with at most one nonisolated point are metacompact
noncomputable example := @TopologyByExample.metacompactSpace_deleted_prod_of_isolated
assert_standard_axioms TopologyByExample.metacompactSpace_deleted_prod_of_isolated
-- deleted-product-not-normal: A product with one point removed that is neither normal nor countably paracompact
noncomputable example := @TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
assert_standard_axioms TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
-- dense-complete-order-connected: A densely ordered conditionally complete linear order is connected
noncomputable example := @ordered_connected_space
assert_standard_axioms ordered_connected_space
-- dense-complete-order-locally-connected: A densely ordered conditionally complete linear order is locally connected
noncomputable example := @TopologyByExample.locallyConnectedSpace_of_orderTopology
assert_standard_axioms TopologyByExample.locallyConnectedSpace_of_orderTopology
-- dense-neighbourhoods-continuous-maps-constant: If every neighbourhood of a point is dense, every continuous map to a Hausdorff space is constant
noncomputable example := @TopologyByExample.apply_eq_of_forall_mem_nhds_dense
assert_standard_axioms TopologyByExample.apply_eq_of_forall_mem_nhds_dense
-- dense-neighbourhoods-not-semiregular: If every neighbourhood of a point is dense and one is not the whole space, the space is not semiregular
noncomputable example := @TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense
assert_standard_axioms TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense
-- dense-point-baire: A space with a point whose closure is the whole space is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.baireSpace_of_forall_specializes
-- dense-point-locally-path-connected: A space with a point whose closure is the whole space is locally path connected
noncomputable example := @TopologyByExample.locallyPathConnectedSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.locallyPathConnectedSpace_of_forall_specializes
-- dense-point-path-connected: A space with a point whose closure is the whole space is path connected
noncomputable example := @TopologyByExample.pathPreconnectedSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.pathPreconnectedSpace_of_forall_specializes
-- dense-subspace-extremally-disconnected: A dense subspace of an extremally disconnected space is extremally disconnected
noncomputable example := @TopologyByExample.ExtremallyDisconnected.of_dense
assert_standard_axioms TopologyByExample.ExtremallyDisconnected.of_dense
-- dense-traces-preserve-connected-open-intervals: Connected open intervals in refinements of the Euclidean topology
noncomputable example := @TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
assert_standard_axioms TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
-- diagonal-pseudo-intersection: A countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection
noncomputable example := @TopologyByExample.exists_infinite_forall_almostSubset
assert_standard_axioms TopologyByExample.exists_infinite_forall_almostSubset
-- discrete-compact-implies-finite: Compact discrete spaces are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
    finite_of_compact_of_discrete
-- discrete-connected-implies-subsingleton: Discrete connected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace
-- discrete-countable-extent-implies-countable: Discrete spaces with countable extent are countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2
-- discrete-implies-completely-metrizable: Discrete spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
-- discrete-implies-extremally-disconnected: Discrete spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance
-- discrete-implies-fully-t4: Discrete spaces are fully T₄
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
    inferInstance
-- discrete-implies-locally-arc-connected: Discrete spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    inferInstance
-- discrete-implies-locally-connected: Discrete spaces are locally connected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
    inferInstance
-- discrete-implies-metrizable: Discrete spaces are metrizable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- discrete-implies-scattered: Discrete spaces are scattered
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
-- discrete-implies-sigma-locally-finite-base: Discrete spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- discrete-implies-weakly-locally-compact: Discrete spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- discrete-implies-zero-dimensional: Discrete spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- discrete-indiscrete-implies-subsingleton: Spaces that are both discrete and indiscrete have at most one point
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩
-- disjoint-connected-subsets-of-biconnected: Disjoint connected subsets of a biconnected space
noncomputable example := @TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
assert_standard_axioms TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
-- disjoint-specialization-pairs-obstruct-biconnectedness: Disjoint pairs of comparable points obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_specialization_pairs
assert_standard_axioms TopologyByExample.not_biconnected_of_specialization_pairs
-- dispersion-point-iff-one-or-two-in-hereditarily-connected-spaces: Dispersion points in hereditarily connected spaces
noncomputable example := @TopologyByExample.hasDispersionPoint_iff_finite_card_le_two
assert_standard_axioms TopologyByExample.hasDispersionPoint_iff_finite_card_le_two
-- dispersion-point-implies-biconnected: A dispersion point implies biconnectedness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
-- dispersion-point-totally-path-disconnected: A T₁ space that is totally disconnected after removing one point is totally path disconnected
noncomputable example := @TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
assert_standard_axioms TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
-- extremally-disconnected-connected-implies-hyperconnected: Connected extremally disconnected spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
-- extremally-disconnected-semiregular-implies-zero-dimensional: Extremally disconnected semiregular spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace
-- extremally-disconnected-t2-implies-sequentially-discrete: Extremally disconnected Hausdorff spaces are sequentially discrete
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
-- extremally-disconnected-t2-implies-totally-separated: Extremally disconnected Hausdorff spaces are totally separated
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace
-- finite-complement-open-sets-obstruct-biconnectedness: Finite complements of open sets obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_finite_complements
assert_standard_axioms TopologyByExample.not_biconnected_of_finite_complements
-- finite-implies-alexandrov: Finite spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete
-- finite-implies-compact: Finite spaces are compact
example (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace
-- finite-implies-countable: Finite spaces are countable
example (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
-- finite-implies-second-countable: Finite spaces are second countable
example (X : Type u) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
    inferInstance
-- finite-t0-implies-scattered: Finite T₀ spaces are scattered
example (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
-- first-countable-criterion-regular: A regular space whose point closures are $G_\delta$ sets and whose points have countably compact neighbourhoods is first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_regularSpace_of_isGδ_closure
assert_standard_axioms TopologyByExample.firstCountableTopology_of_regularSpace_of_isGδ_closure
-- first-countable-implies-frechet-urysohn: First countable spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance
-- first-countable-linear-order-criterion: A criterion for first countability of linearly ordered spaces
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_cofinal
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_cofinal
-- first-countable-order-connected-subset: Order-connected subsets inherit the criterion for first countability
noncomputable example := @TopologyByExample.OrdConnected.firstCountableTopology
assert_standard_axioms TopologyByExample.OrdConnected.firstCountableTopology
-- first-countable-t2-countably-compact-implies-regular: First countable, countably compact Hausdorff spaces are regular
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace
-- first-factor-embeds-in-product: A space embeds in its product with a space as a horizontal slice
noncomputable example := @isEmbedding_prodMkLeft
assert_standard_axioms isEmbedding_prodMkLeft
-- frechet-urysohn-implies-sequential: Fréchet–Urysohn spaces are sequential
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
-- fully-normal-implies-fully-t4: Fully normal spaces are fully T₄
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
-- fully-normal-implies-t1: Fully normal spaces are T₁
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1
-- fully-t4-implies-normal: Fully T₄ spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
-- fully-t4-t1-implies-fully-normal: Fully T₄ T₁ spaces are fully normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
-- functionally-hausdorff-implies-urysohn: Functionally Hausdorff spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
-- g-delta-completely-metrizable: A G-delta subset of a completely metrizable space is completely metrizable
noncomputable example := @IsGδ.isCompletelyMetrizableSpace
assert_standard_axioms IsGδ.isCompletelyMetrizableSpace
-- graph-plank-not-normal: A product is not normal when a map's graph cannot be separated from a horizontal line
noncomputable example := @TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto
assert_standard_axioms TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto
-- hereditarily-connected-biconnected-implies-finite: Hereditarily connected biconnected spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
-- hereditarily-connected-fully-t4-implies-compact: Hereditarily connected and fully T₄ implies compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
-- hereditarily-connected-implies-completely-normal: Hereditarily connected spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace
-- hereditarily-connected-implies-hyperconnected: Hereditarily connected spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace
-- hereditarily-connected-implies-locally-path-connected: Hereditarily connected spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace
-- hereditarily-connected-implies-ultraconnected: Hereditarily connected spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace
-- hereditarily-lindelof-implies-countable-chain-condition: Hereditarily Lindelöf spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace
-- hereditarily-lindelof-implies-lindelof: Hereditarily Lindelöf spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
-- hereditarily-lindelof-scattered-implies-countable: Hereditarily Lindelöf scattered spaces are countable
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable
-- hereditarily-metacompact-topology-plus-one-open-subset: Making one subset of a hereditarily metacompact space open
noncomputable example := @TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
assert_standard_axioms TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
-- hyperconnected-completely-normal-implies-hereditarily-connected: Completely normal hyperconnected spaces are hereditarily connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
-- hyperconnected-implies-countable-chain-condition: Hyperconnected spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace
-- hyperconnected-implies-extremally-disconnected: Hyperconnected spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
-- hyperconnected-implies-strongly-connected: Hyperconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
-- hyperconnected-isolated-point-implies-locally-path-connected: A hyperconnected space with an isolated point is locally path connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-isolated-point-implies-path-connected: A hyperconnected space with an isolated point is path connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-isolated-point-implies-separable: A hyperconnected space with an isolated point is separable
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separableSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-locally-relatively-compact-implies-compact: Hyperconnected locally relatively compact spaces are compact
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace
-- hyperconnected-regular-implies-indiscrete: Hyperconnected regular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [RegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace
-- hyperconnected-semiregular-implies-indiscrete: Hyperconnected semiregular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.SemiregularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
-- hyperconnected-t2-implies-subsingleton: A hyperconnected Hausdorff space has at most one point
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space
-- indiscrete-arc-connected-implies-locally-arc-connected: Indiscrete arc-connected spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local_general
-- indiscrete-connected: Indiscrete spaces are connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
    TopologyByExample.IndiscreteTopology.preconnectedSpace
-- indiscrete-implies-compact: Indiscrete spaces are compact
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance
-- indiscrete-implies-hyperconnected: Indiscrete spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology
-- indiscrete-implies-locally-path-connected: Indiscrete spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- indiscrete-implies-path-connected: Indiscrete spaces are path connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- indiscrete-implies-second-countable: Indiscrete spaces are second countable
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- indiscrete-implies-sequentially-compact: Indiscrete spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SeqCompactSpace X :=
    inferInstance
-- indiscrete-implies-ultraconnected: Indiscrete spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance
-- indiscrete-implies-zero-dimensional: Indiscrete spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- indiscrete-locally-arc-connected-implies-arc-connected: Indiscrete locally arc-connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_indiscrete_of_locallyArcConnectedSpace
-- indiscrete-not-t0: An indiscrete space with two points is not T₀
noncomputable example := @TopologyByExample.IndiscreteTopology.not_t0Space
assert_standard_axioms TopologyByExample.IndiscreteTopology.not_t0Space
-- indiscrete-perfectly-normal: Indiscrete spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace
-- indiscrete-t0-implies-subsingleton: Indiscrete T₀ spaces have at most one point
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance
-- injective-continuous-scattered: A space mapping injectively and continuously into a scattered space is scattered
noncomputable example := @TopologyByExample.ScatteredSpace.of_injective
assert_standard_axioms TopologyByExample.ScatteredSpace.of_injective
-- interval-endpoints-countable: Only countably many points outside a set end an interval inside it
noncomputable example := @TopologyByExample.countable_setOf_notMem_Ioo_subset_left
assert_standard_axioms TopologyByExample.countable_setOf_notMem_Ioo_subset_left
-- isolated-point-implies-second-category: A space with an isolated point is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint
-- joining-arcs-in-hausdorff-spaces: Joining arcs in Hausdorff spaces
noncomputable example := @TopologyByExample.ArcJoined.trans
assert_standard_axioms TopologyByExample.ArcJoined.trans
-- jones-lemma-completely-normal-separable: In a separable completely normal space every discrete subspace has at most continuum many subsets
noncomputable example := @TopologyByExample.two_pow_mk_le_continuum_of_completelyNormalSpace
assert_standard_axioms TopologyByExample.two_pow_mk_le_continuum_of_completelyNormalSpace
-- jones-lemma-completely-normal: Jones's lemma for completely normal spaces
noncomputable example := @TopologyByExample.two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace
assert_standard_axioms TopologyByExample.two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace
-- jones-lemma-countably-paracompact: A separable space with a closed discrete subspace of size continuum is not countably paracompact
noncomputable example := @IsClosed.not_countablyParacompactSpace_of_continuum_le_mk
assert_standard_axioms IsClosed.not_countablyParacompactSpace_of_continuum_le_mk
-- jones-lemma-implies-not-countably-paracompact: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2
-- jones-lemma-implies-not-normal: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
    TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2
-- jones-lemma: A separable space with a closed discrete set of cardinality at least the continuum is not normal
noncomputable example := @IsClosed.not_normal_of_continuum_le_mk
assert_standard_axioms IsClosed.not_normal_of_continuum_le_mk
-- jump-gives-clopen-sets: A jump in a linear order gives a clopen set
noncomputable example := @TopologyByExample.isClopen_Iic_of_covBy
assert_standard_axioms TopologyByExample.isClopen_Iic_of_covBy
-- jumps-totally-separated: A linear order with a jump between any two points is totally separated
noncomputable example := @TopologyByExample.totallySeparatedSpace_of_exists_covBy
assert_standard_axioms TopologyByExample.totallySeparatedSpace_of_exists_covBy
-- katetov-product-not-completely-normal: The product of a space that is not perfectly normal with a space with a nontrivial convergent sequence is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_prod
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_prod
-- katetov-theorem: Katětov's theorem on completely normal products
noncomputable example := @TopologyByExample.isGδ_of_completelyNormalSpace_prod
assert_standard_axioms TopologyByExample.isGδ_of_completelyNormalSpace_prod
-- kolmogorov-quotient-normal: A space is normal if and only if its Kolmogorov quotient is
noncomputable example := @SeparationQuotient.normalSpace_iff
assert_standard_axioms SeparationQuotient.normalSpace_iff
-- lexicographic-product-complete: A lexicographic product of two complete linear orders is complete
noncomputable example := @TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
assert_standard_axioms TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
-- lexicographic-product-first-countable: A lexicographic product of densely ordered first countable linear orders, the second with least and greatest elements, is first countable
noncomputable example := @TopologyByExample.ProdLex.firstCountableTopology
assert_standard_axioms TopologyByExample.ProdLex.firstCountableTopology
-- lexicographic-sum-conditionally-complete: Least upper bounds in a lexicographic sum
noncomputable example := @TopologyByExample.SumLex.exists_isLUB
assert_standard_axioms TopologyByExample.SumLex.exists_isLUB
-- lexicographic-sum-countable-dense: Countable order-dense sets in a lexicographic sum
noncomputable example := @TopologyByExample.SumLex.exists_countable_dense
assert_standard_axioms TopologyByExample.SumLex.exists_countable_dense
-- limit-point-compact-implies-countable-extent: Limit point compact spaces have countable extent
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1
-- lindelof-countably-compact-implies-compact: Countably compact Lindelöf spaces are compact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace
-- lindelof-countably-metacompact-implies-metacompact: Lindelöf and Countably metacompact implies metacompact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace
-- lindelof-countably-paracompact-implies-paracompact: Countably paracompact Lindelöf spaces are paracompact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
-- lindelof-implies-countable-extent: Lindelöf spaces have countable extent
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace
-- lindelof-metrizable-implies-separable: Lindelöf metrizable spaces are separable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- lindelof-perfectly-normal-implies-hereditarily-lindelof: Lindelöf perfectly normal spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
-- lindelof-weakly-locally-compact-implies-sigma-compact: Weakly locally compact Lindelöf spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
-- linearly-orderable-connected-implies-locally-connected: Connected linearly orderable spaces are locally connected
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, letI := o; OrderTopology X) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1
-- linearly-orderable-countably-compact-implies-sequentially-compact: Countably compact linearly orderable spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, letI := o; OrderTopology X) [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_exists_linearOrder h1
-- linearly-orderable-implies-completely-normal: Linearly orderable spaces are completely normal
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace
-- linearly-orderable-implies-t2: Linearly orderable spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1
-- linearly-orderable-path-connected-implies-locally-path-connected: Path connected linearly orderable spaces are locally path connected
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, letI := o; OrderTopology X) [TopologyByExample.PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder h1
-- locally-arc-connected-implies-locally-path-connected: Locally arc connected spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- locally-arc-connected-less-than-continuum-implies-discrete: Locally arc-connected spaces smaller than continuum are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2
-- locally-arc-connected-scattered-implies-discrete: Locally arc-connected scattered spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_scatteredSpace
-- locally-compact-implies-weakly-locally-compact: Locally compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
-- locally-connected-totally-disconnected-implies-discrete: Locally connected, totally disconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyConnectedSpace
-- locally-connected-zero-dimensional-implies-locally-path-connected: Locally connected, zero-dimensional spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
-- locally-injective-final-locally-arc-connected: Local arc connectedness for final topologies given by locally injective maps
noncomputable example := @TopologyByExample.locallyArcConnectedSpace_of_final
assert_standard_axioms TopologyByExample.locallyArcConnectedSpace_of_final
-- locally-path-connected-implies-locally-connected: Locally path connected spaces are locally connected
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
-- locally-relatively-compact-implies-weakly-locally-compact: Locally relatively compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- lower-set-compact-iff: A lower set topology is compact iff the preorder has a finite cofinal subset
noncomputable example := @Topology.IsLowerSet.compactSpace_iff
assert_standard_axioms Topology.IsLowerSet.compactSpace_iff
-- lower-set-completely-normal: A lower set topology on a linear order is completely normal
noncomputable example := @Topology.IsLowerSet.completelyNormalSpace
assert_standard_axioms Topology.IsLowerSet.completelyNormalSpace
-- lower-set-irreducible: In a lower set topology on a downward directed preorder, any two nonempty open sets meet
noncomputable example := @Topology.IsLowerSet.irreducibleSpace
assert_standard_axioms Topology.IsLowerSet.irreducibleSpace
-- lower-set-lindelof-iff: A lower set topology is Lindelöf iff the preorder has a countable cofinal subset
noncomputable example := @Topology.IsLowerSet.lindelofSpace_iff
assert_standard_axioms Topology.IsLowerSet.lindelofSpace_iff
-- lower-set-normal: A lower set topology on an upward directed preorder is normal
noncomputable example := @Topology.IsLowerSet.normalSpace
assert_standard_axioms Topology.IsLowerSet.normalSpace
-- lower-set-sequentially-compact: A lower set topology in which every sequence is bounded above is sequentially compact
noncomputable example := @Topology.IsLowerSet.seqCompactSpace_of_bddAbove
assert_standard_axioms Topology.IsLowerSet.seqCompactSpace_of_bddAbove
-- metacompact-countably-compact-implies-compact: Metacompact countably compact spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
-- metacompact-implies-countably-metacompact: Metacompact implies countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
-- metric-topology-plus-one-open-subset-metacompact: Making one subset of a metrizable space open preserves metacompactness
noncomputable example := @TopologyByExample.metacompactSpace_inf_generateFrom_singleton
assert_standard_axioms TopologyByExample.metacompactSpace_inf_generateFrom_singleton
-- metrizable-implies-first-countable: Metrizable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
-- metrizable-implies-paracompact: Metrizable spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
-- metrizable-implies-perfectly-normal: Metrizable spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
    inferInstance
-- metrizable-implies-regular: Metrizable spaces are regular
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
-- metrizable-implies-sigma-locally-finite-base: Metrizable spaces have sigma-locally finite bases
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
-- metrizable-implies-submetrizable: Metrizable spaces are submetrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace
-- metrizable-implies-t2: Metrizable spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance
-- metrizable-sequentially-compact-implies-compact: Sequentially compact metrizable spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [SeqCompactSpace X] :
    CompactSpace X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; compactSpace_iff_seqCompactSpace.mpr inferInstance
-- metrizable-weakly-locally-compact-implies-completely-metrizable: Weakly locally compact metrizable spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
-- multiplying-a-point-in-a-subspace-of-the-line-obstructs-arcs: Multiplying a point in a space with a continuous injection into the line obstructs arc connectedness
noncomputable example := @TopologyByExample.WithOrigins.not_arcConnectedSpace
assert_standard_axioms TopologyByExample.WithOrigins.not_arcConnectedSpace
-- multiplying-a-point-preserves-local-arc-connectedness: Multiplying a point preserves local arc connectedness
noncomputable example := @TopologyByExample.WithOrigins.locallyArcConnectedSpace
assert_standard_axioms TopologyByExample.WithOrigins.locallyArcConnectedSpace
-- no-greatest-element-not-compact: A linearly ordered space without a greatest element is not compact
noncomputable example := @TopologyByExample.not_compactSpace_of_noMaxOrder
assert_standard_axioms TopologyByExample.not_compactSpace_of_noMaxOrder
-- non-normal-subspace-not-completely-normal: A space with a subspace that is not normal is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_of_isInducing
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_of_isInducing
-- nonempty-subsingleton-implies-dispersion-point: The unique point of a one-point space is a dispersion point
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
    inferInstance
-- nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact: Nonmeagre hyperconnected countably metacompact spaces are countably compact
example (X : Type u) [TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) [PreirreducibleSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyMetacompact_of_nonmeagre h1
-- normal-paracompact-implies-fully-t4: Normal paracompact spaces are fully T₄
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
-- normal-pseudocompact-implies-limit-point-compact: Normal pseudocompact spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace
-- normal-r0-implies-completely-regular: Normal R₀ spaces are completely regular
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
-- normal-strongly-connected-implies-ultraconnected: Normal strongly connected spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
-- omega-bounded-implies-countably-compact: ω-bounded spaces are countably compact
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
-- one-non-isolated-point-scattered: A space in which every point but one is isolated is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_forall_ne_isOpen_singleton
assert_standard_axioms TopologyByExample.scatteredSpace_of_forall_ne_isOpen_singleton
-- one-point-compactification-cardinality-at-most-2-to-c: A one-point compactification of a space of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (OnePoint X) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_onePoint h1
-- one-point-compactification-cardinality-c: A one-point compactification preserves continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (OnePoint X) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.onePoint h1
-- one-point-compactification-cardinality-less-than-c: A one-point compactification preserves cardinality smaller than continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk (OnePoint X) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.onePoint_less h1
-- one-point-compactification-compact: A one-point compactification is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
    inferInstance
-- one-point-compactification-completely-normal-of-t2: The one-point compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace X) → (T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyNormalSpace (OnePoint X))) :=
    fun _ _ _ ↦ TopologyByExample.completelyNormalSpace_onePoint
-- one-point-compactification-completely-normal: If a one-point compactification is completely normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_onePoint
-- one-point-compactification-completely-regular-iff: The one-point compactification of a T₁ space is completely regular iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyRegularSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-completely-regular: If a one-point compactification is completely regular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyRegularSpace (OnePoint X)) → (CompletelyRegularSpace X)) :=
    fun _ ↦ TopologyByExample.completelyRegularSpace_of_onePoint
-- one-point-compactification-conditionally-complete-order: The one-point compactification of a conditionally complete linear order with a least element is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
-- one-point-compactification-connected-criterion: A one-point compactification is connected iff the space has no nonempty compact clopen subset
noncomputable example := @TopologyByExample.preconnectedSpace_onePoint_iff
assert_standard_axioms TopologyByExample.preconnectedSpace_onePoint_iff
-- one-point-compactification-connected: The one-point compactification of a connected space that is not compact is connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (CompactSpace X) ∨ (PreconnectedSpace (OnePoint X))) :=
    fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint
-- one-point-compactification-countable-chain-condition: A one-point compactification satisfies the countable chain condition iff the space does
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ccc_onePoint_iff
-- one-point-compactification-countable: A one-point compactification is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (OnePoint X)) ↔ (Countable X) :=
    TopologyByExample.countable_onePoint_iff
-- one-point-compactification-dispersion-point: A connected one-point compactification of a totally disconnected space has a dispersion point
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (OnePoint X))) :=
    fun _ _ ↦ TopologyByExample.hasDispersionPoint_onePoint
-- one-point-compactification-extremally-disconnected: If a one-point compactification is extremally disconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (OnePoint X)) → (ExtremallyDisconnected X)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_onePoint
-- one-point-compactification-first-countable-sequentially-compact: The one-point compactification of a first countable space is sequentially compact
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (SeqCompactSpace (OnePoint X))) :=
    fun _ ↦ TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology
-- one-point-compactification-first-countable: If a one-point compactification is first countable, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (OnePoint X)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_onePoint
-- one-point-compactification-locally-connected-criterion: The one-point compactification of a locally connected space is locally connected if the new point has connected neighbourhoods
noncomputable example := @TopologyByExample.locallyConnectedSpace_onePoint
assert_standard_axioms TopologyByExample.locallyConnectedSpace_onePoint
-- one-point-compactification-locally-connected: If a one-point compactification is locally connected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint
-- one-point-compactification-locally-path-connected: If a one-point compactification is locally path connected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (OnePoint X)) → (LocallyPathConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint
-- one-point-compactification-normal: The one-point compactification of a T₁ space is normal iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (NormalSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (NormalSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (NormalSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.normalSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-not-completely-normal: The one-point compactification of a space that is not normal is not completely normal
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (NormalSpace X)) :=
    fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h
-- one-point-compactification-perfectly-normal: If a one-point compactification is perfectly normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint
-- one-point-compactification-regular-iff: The one-point compactification of a T₁ space is regular iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (RegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (RegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (RegularSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.regularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-regular: If a one-point compactification is regular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace (OnePoint X)) → (RegularSpace X)) :=
    fun _ ↦ TopologyByExample.regularSpace_of_onePoint
-- one-point-compactification-scattered: A one-point compactification is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.scatteredSpace_onePoint_iff
-- one-point-compactification-second-countable: If a one-point compactification is second countable, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint
-- one-point-compactification-separable: A one-point compactification is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_onePoint_iff
-- one-point-compactification-sequentially-compact: The one-point compactification of a sequentially compact space is sequentially compact
example (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    SeqCompactSpace (OnePoint X) :=
    TopologyByExample.seqCompactSpace_onePoint
-- one-point-compactification-sigma-compact-criterion: A T₁ space is σ-compact if the new point of its one-point compactification has a countable neighbourhood base
noncomputable example := @TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
assert_standard_axioms TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
-- one-point-compactification-t0: A one-point compactification is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
    TopologyByExample.t0Space_onePoint_iff
-- one-point-compactification-t1: A one-point compactification is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
    TopologyByExample.t1Space_onePoint_iff
-- one-point-compactification-t2: A one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
    ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-totally-disconnected: If a one-point compactification is totally disconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X)) :=
    fun _ ↦ TopologyByExample.totallyDisconnectedSpace_of_onePoint
-- one-point-compactification-totally-path-disconnected: If a one-point compactification is totally path disconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun _ ↦ TopologyByExample.totallyPathDisconnectedSpace_of_onePoint
-- one-point-compactification-totally-separated: If a one-point compactification is totally separated, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
    fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint
-- one-point-compactification-urysohn: A one-point compactification is Urysohn iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T25Space (OnePoint X)) → (T2Space X)) ∧ ((T25Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T25Space (OnePoint X))) :=
    ⟨fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t25Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-well-order: The one-point compactification of a well-ordered space is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
-- one-point-compactification-zero-dimensional-weakly-locally-compact: The one-point compactification of a zero-dimensional, weakly locally compact space is zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
    fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint
-- one-point-compactification-zero-dimensional: If a one-point compactification is zero-dimensional, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((ZeroDimensionalSpace (OnePoint X)) → (ZeroDimensionalSpace X)) :=
    fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint
-- open-countably-metacompact-countably-compact-complement: An open countably metacompact part with countably compact complement
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
-- open-embedding-locally-arc-connected: Local arc connectedness is inherited along open embeddings
noncomputable example := @TopologyByExample.locallyArcConnectedSpace_of_isOpenEmbedding
assert_standard_axioms TopologyByExample.locallyArcConnectedSpace_of_isOpenEmbedding
-- open-extension-alexandrov: An open extension is Alexandrov iff the space is
example (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete (TopologyByExample.OpenExtension X)) ↔ (AlexandrovDiscrete X) :=
    TopologyByExample.OpenExtension.alexandrovDiscrete_iff
-- open-extension-cardinality-at-most-2-to-c: An open extension of a space of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.OpenExtension X) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_openExtension h1
-- open-extension-cardinality-c: An open extension preserves continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.OpenExtension X) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.openExtension h1
-- open-extension-cardinality-less-than-c: An open extension preserves cardinality smaller than continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.OpenExtension X) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.openExtension_less h1
-- open-extension-compact: An open extension is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.instCompactSpace
-- open-extension-completely-normal: An open extension is completely normal iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.OpenExtension X)) ↔ (CompletelyNormalSpace X) :=
    TopologyByExample.OpenExtension.completelyNormalSpace_iff
-- open-extension-connected: An open extension is connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.preconnectedSpace
-- open-extension-countable-chain-condition: An open extension satisfies the countable chain condition iff the space does
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.OpenExtension X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenExtension.countableChainCondition_iff
-- open-extension-countable: An open extension is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.OpenExtension X)) ↔ (Countable X) :=
    TopologyByExample.OpenExtension.countable_iff
-- open-extension-countably-compact: An open extension is countably compact
example (X : Type u) [TopologicalSpace X] :
    ((CountablyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.countablyCompactSpace
-- open-extension-countably-paracompact: An open extension is countably paracompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.countablyParacompactSpace
-- open-extension-dispersion-point: The open extension has a dispersion point iff the space is totally disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X)) → (TotallyDisconnectedSpace X)) :=
    ⟨TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr, TopologyByExample.OpenExtension.hasDispersionPoint_iff.mp⟩
-- open-extension-extremally-disconnected: An open extension is extremally disconnected iff the space is hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.OpenExtension X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.extremallyDisconnected_iff.1, TopologyByExample.OpenExtension.extremallyDisconnected_iff.2⟩
-- open-extension-first-countable: An open extension is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.OpenExtension X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.OpenExtension.firstCountableTopology_iff
-- open-extension-hereditarily-connected: An open extension is hereditarily connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
    TopologyByExample.OpenExtension.hereditarilyConnectedSpace_iff
-- open-extension-hyperconnected: An open extension is hyperconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace (TopologyByExample.OpenExtension X)) ↔ (PreirreducibleSpace X) :=
    TopologyByExample.OpenExtension.preirreducibleSpace_iff
-- open-extension-limit-point-compact: An open extension is limit point compact
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.OpenExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.OpenExtension.limitPointCompact
-- open-extension-lindelof: An open extension is Lindelöf
example (X : Type u) [TopologicalSpace X] :
    ((LindelofSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.lindelofSpace
-- open-extension-locally-connected: An open extension is locally connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyConnectedSpace X) :=
    TopologyByExample.OpenExtension.locallyConnectedSpace_iff
-- open-extension-locally-path-connected: An open extension is locally path connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyPathConnectedSpace X) :=
    TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff
-- open-extension-locally-relatively-compact: An open extension is locally relatively compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.locallyRelativelyCompactSpace
-- open-extension-normal: An open extension is normal
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.normalSpace
-- open-extension-not-completely-metrizable: The open extension of a nonempty space is not completely metrizable
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_isCompletelyMetrizableSpace
-- open-extension-not-completely-regular: The open extension of a nonempty space is not completely regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_completelyRegularSpace
-- open-extension-not-discrete: The open extension of a nonempty space is not discrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((DiscreteTopology (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_discreteTopology
-- open-extension-not-functionally-hausdorff: The open extension of a nonempty space is not functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_functionallyHausdorffSpace
-- open-extension-not-indiscrete: The open extension of a nonempty space is not indiscrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((IndiscreteTopology (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_indiscreteTopology
-- open-extension-not-metrizable: The open extension of a nonempty space is not metrizable
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_metrizableSpace
-- open-extension-not-perfectly-normal: The open extension of a nonempty space is not perfectly normal
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_perfectlyNormalSpace
-- open-extension-not-r0: The open extension of a nonempty space is not R₀
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((R0Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_r0Space
-- open-extension-not-regular: The open extension of a nonempty space is not regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_regularSpace
-- open-extension-not-semiregular: The open extension of a nonempty hyperconnected space is not semiregular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PreirreducibleSpace X) → (TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun _ ↦ TopologyByExample.OpenExtension.not_semiregularSpace
-- open-extension-not-t1: The open extension of a nonempty space is not T₁
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t1Space
-- open-extension-not-t2: The open extension of a nonempty space is not Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t2Space
-- open-extension-not-totally-disconnected: The open extension of a nonempty space is not totally disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallyDisconnectedSpace
-- open-extension-not-totally-path-disconnected: The open extension of a nonempty space is not totally path disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallyPathDisconnectedSpace
-- open-extension-not-totally-separated: The open extension of a nonempty space is not totally separated
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallySeparatedSpace
-- open-extension-not-urysohn: The open extension of a nonempty space is not Urysohn
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T25Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t25Space
-- open-extension-not-zero-dimensional: The open extension of a nonempty space is not zero-dimensional
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_zeroDimensionalSpace
-- open-extension-open-subspace: A space is an open subspace of its open extension
noncomputable example := @TopologyByExample.OpenExtension.isOpenEmbedding_some
assert_standard_axioms TopologyByExample.OpenExtension.isOpenEmbedding_some
-- open-extension-paracompact: An open extension is paracompact
example (X : Type u) [TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.paracompactSpace
-- open-extension-path-connected: An open extension is path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.pathPreconnectedSpace
-- open-extension-pseudocompact: An open extension is pseudocompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.pseudocompactSpace
-- open-extension-scattered: An open extension is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.OpenExtension.scatteredSpace_iff
-- open-extension-second-category: The open extension of a nonempty space is of second category iff the space is
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    (¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X))) ↔ (¬ IsMeagre (Set.univ : Set X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ_iff

example (X : Type u) [TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ h1
-- open-extension-second-countable: An open extension is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.OpenExtension X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.OpenExtension.secondCountableTopology_iff
-- open-extension-semiregular-subspace: If an open extension is semiregular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.SemiregularSpace X)) :=
    fun _ ↦ TopologyByExample.OpenExtension.semiregularSpace_of_semiregularSpace
-- open-extension-semiregular: The open extension of a regular space that is not hyperconnected is semiregular
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X) → (PreirreducibleSpace X) ∨ (TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ or_iff_not_imp_left.2 TopologyByExample.OpenExtension.semiregularSpace_of_not_preirreducibleSpace
-- open-extension-separable: An open extension is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.OpenExtension.separableSpace_iff
-- open-extension-sequentially-compact: An open extension is sequentially compact
example (X : Type u) [TopologicalSpace X] :
    ((SeqCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.seqCompactSpace
-- open-extension-sigma-compact: An open extension is σ-compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace
-- open-extension-sigma-locally-compact: An open extension is σ-locally compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X) ∧ WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace_and_weaklyLocallyCompactSpace
-- open-extension-strongly-connected: An open extension is strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.stronglyConnectedSpace
-- open-extension-t0: An open extension is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.OpenExtension X)) ↔ (T0Space X) :=
    TopologyByExample.OpenExtension.t0Space_iff
-- open-extension-ultraconnected: An open extension is ultraconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.instUltraconnectedSpace
-- open-extension-weakly-locally-compact: An open extension is weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.weaklyLocallyCompactSpace
-- open-image-weakly-locally-compact: Weak local compactness passes to open continuous images
noncomputable example := @IsOpenQuotientMap.weaklyLocallyCompactSpace
assert_standard_axioms IsOpenQuotientMap.weaklyLocallyCompactSpace
-- open-metacompact-compact-complement: An open metacompact part with compact complement
noncomputable example := @TopologyByExample.metacompactSpace_of_open_of_compact_compl
assert_standard_axioms TopologyByExample.metacompactSpace_of_open_of_compact_compl
-- open-sequentially-closed-set-traps-paths: A path cannot leave an open sequentially closed set
noncomputable example := @TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
assert_standard_axioms TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
-- open-sets-meet-locally-connected: Hyperconnected spaces are locally connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace
-- open-subspace-countable-chain-condition: Open subspaces of spaces with the countable chain condition satisfy it
noncomputable example := @TopologyByExample.ccc_of_isOpenEmbedding
assert_standard_axioms TopologyByExample.ccc_of_isOpenEmbedding
-- paracompact-countable-chain-condition-implies-lindelof: Paracompact spaces satisfying the countable chain condition are Lindelöf
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2
-- paracompact-countably-compact-implies-compact: Countably compact paracompact spaces are compact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace
-- paracompact-implies-countably-paracompact: Paracompact spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- paracompact-implies-metacompact: Paracompact implies metacompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
-- paracompact-regular-implies-normal: Paracompact regular spaces are normal
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
-- paracompact-t2-implies-normal: Paracompact Hausdorff spaces are normal
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
-- path-connected-implies-connected: Path connected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- perfectly-normal-iff-normal-closed-g-delta: A space is perfectly normal iff it is normal and its closed sets are $G_\delta$ sets
noncomputable example := @TopologyByExample.perfectlyNormalSpace_iff
assert_standard_axioms TopologyByExample.perfectlyNormalSpace_iff
-- perfectly-normal-implies-completely-normal: Perfectly normal spaces are completely normal
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
-- perfectly-normal-implies-countably-paracompact: Perfectly normal spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace
-- perfectly-normal-implies-r0: Perfectly normal spaces are R₀
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
-- plane-horizontal-vertical-baire: A topology on the plane finer than the Euclidean one, in which horizontal and vertical lines are continuous, is Baire
noncomputable example := @TopologyByExample.baireSpace_of_continuous_horizontal_vertical
assert_standard_axioms TopologyByExample.baireSpace_of_continuous_horizontal_vertical
-- point-finite-generated-topology-alexandrov: A topology generated by a point-finite family is Alexandrov
noncomputable example := @TopologyByExample.alexandrovDiscrete_generateFrom
assert_standard_axioms TopologyByExample.alexandrovDiscrete_generateFrom
-- point-in-every-closure-hyperconnected: A space with a point whose closure is the whole space is hyperconnected
noncomputable example := @TopologyByExample.preirreducibleSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.preirreducibleSpace_of_forall_specializes
-- preconnected-between-closure: A set between a preconnected set and its closure is preconnected
noncomputable example := @IsPreconnected.subset_closure
assert_standard_axioms IsPreconnected.subset_closure
-- preconnected-subset-clopen: A preconnected set meeting a clopen set lies in it
noncomputable example := @IsPreconnected.subset_isClopen
assert_standard_axioms IsPreconnected.subset_isClopen
-- product-arc-connected: The product of two arc connected spaces is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.ArcConnectedSpace Y] :
    TopologyByExample.ArcConnectedSpace (X × Y) :=
    inferInstance
-- product-cardinality-at-most-2-to-c: A product of two spaces each of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_prod h1 h2
-- product-cardinality-c-left-smaller-other: A smaller nonempty factor preserves continuum cardinality in the product (left)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.prod_left_less
-- product-cardinality-c-right-smaller-other: A smaller nonempty factor preserves continuum cardinality in the product (right)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk Y = Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.prod_right_less
-- product-cardinality-c: Finite products preserve continuum cardinality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) :
    Cardinal.mk (X × Y) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.prod h1 h2
-- product-cardinality-less-than-c: Finite products preserve cardinality smaller than continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (X × Y) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2
-- product-compact: A product of two nonempty spaces is compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
    TopologyByExample.compactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
    inferInstance
-- product-completely-metrizable: A product of two nonempty spaces is completely metrizable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X × Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.isCompletelyMetrizableSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace Y] :
    TopologicalSpace.IsCompletelyMetrizableSpace (X × Y) :=
    inferInstance
-- product-completely-normal-first-factor: If a product is completely normal and its second factor is nonempty, its first factor is completely normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y)
-- product-completely-normal-second-factor: If a product is completely normal and its first factor is nonempty, its second factor is completely normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_right (X := X)
-- product-completely-regular: A product of two nonempty spaces is completely regular iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [CompletelyRegularSpace X] [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X × Y) :=
    inferInstance
-- product-connected: A product of two nonempty spaces is connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) :=
    TopologyByExample.preconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (X × Y) :=
    inferInstance
-- product-countable-chain-condition-first-factor: If a product satisfies the countable chain condition and its second factor is nonempty, its first factor satisfies it
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_prod_left
-- product-countable-chain-condition-second-factor: If a product satisfies the countable chain condition and its first factor is nonempty, its second factor satisfies it
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_prod_right
-- product-countably-metacompact-first-factor: A countably metacompact product has a countably metacompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_left
-- product-countably-metacompact-second-factor: A countably metacompact product has a countably metacompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_right
-- product-discrete-first-factor: If a product is discrete and its second factor is nonempty, its first factor is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology X)) :=
    fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)
-- product-discrete-second-factor: If a product is discrete and its first factor is nonempty, its second factor is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology Y)) :=
    fun _ ↦ TopologyByExample.discreteTopology_of_prod_right (X := X)
-- product-discrete: A product of two discrete spaces is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X] [DiscreteTopology Y] :
    DiscreteTopology (X × Y) :=
    inferInstance
-- product-extremally-disconnected-first-factor: If a product is extremally disconnected and its second factor is nonempty, its first factor is extremally disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_left (Y := Y)
-- product-extremally-disconnected-second-factor: If a product is extremally disconnected and its first factor is nonempty, its second factor is extremally disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected Y)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_right (X := X)
-- product-first-countable-first-factor: If a product is first countable and its second factor is nonempty, its first factor is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)
-- product-first-countable-second-factor: If a product is first countable and its first factor is nonempty, its second factor is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology Y)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)
-- product-first-countable: A product of two first countable spaces is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
    inferInstance
-- product-fully-t4-first-factor: A fully T₄ product with nonempty second factor has fully T₄ first factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.FullyT4Space (X × Y)) → (TopologyByExample.FullyT4Space X)) :=
    fun _ ↦ TopologyByExample.fullyT4Space_of_prod_left (Y := Y)
-- product-fully-t4-second-factor: A fully T₄ product with nonempty first factor has fully T₄ second factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.FullyT4Space (X × Y)) → (TopologyByExample.FullyT4Space Y)) :=
    fun _ ↦ TopologyByExample.fullyT4Space_of_prod_right (X := X)
-- product-functionally-hausdorff: A product of two nonempty spaces is functionally Hausdorff iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FunctionallyHausdorffSpace Y] :
    TopologyByExample.FunctionallyHausdorffSpace (X × Y) :=
    inferInstance
-- product-hyperconnected: A product of two nonempty spaces is hyperconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreirreducibleSpace (X × Y)) ↔ (PreirreducibleSpace X) ∧ (PreirreducibleSpace Y) :=
    TopologyByExample.preirreducibleSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [PreirreducibleSpace X] [PreirreducibleSpace Y] :
    PreirreducibleSpace (X × Y) :=
    inferInstance
-- product-indiscrete-completely-normal: A product with a nonempty indiscrete second factor is completely normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-countably-paracompact: A product with a nonempty indiscrete second factor is countably paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-extremally-disconnected: A product with a nonempty indiscrete second factor is extremally disconnected iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (ExtremallyDisconnected X) → (ExtremallyDisconnected (X × Y))) ∧ ((IndiscreteTopology Y) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-factor-open-sets: The open sets of a product with an indiscrete second factor
noncomputable example := @TopologyByExample.isOpen_prod_iff_of_indiscreteTopology
assert_standard_axioms TopologyByExample.isOpen_prod_iff_of_indiscreteTopology
-- product-indiscrete-limit-point-compact: A product with an indiscrete second factor of at least two points is limit point compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (Subsingleton Y) ∨ (∀ s : Set (X × Y), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    fun _ ↦ TopologyByExample.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology
-- product-indiscrete-lindelof: A product with a nonempty indiscrete second factor is Lindelöf iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (LindelofSpace X) → (LindelofSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (LindelofSpace (X × Y)) → (LindelofSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-normal: A product with a nonempty indiscrete second factor is normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-perfectly-normal: A product with a nonempty indiscrete second factor is perfectly normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-second-category: A product of a space of second category with a nonempty indiscrete space is of second category
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X × Y)))) :=
    fun _ ↦ TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology.2
-- product-lindelof-compact-factor: The product of a Lindelöf space and a compact space is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩
-- product-lindelof-first-factor: If a product is Lindelöf and its second factor is nonempty, its first factor is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((LindelofSpace (X × Y)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_prod_left (Y := Y)
-- product-lindelof-second-factor: If a product is Lindelöf and its first factor is nonempty, its second factor is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((LindelofSpace (X × Y)) → (LindelofSpace Y)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_prod_right (X := X)
-- product-locally-arc-connected: The product of two locally arc connected spaces is locally arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace Y] :
    TopologyByExample.LocallyArcConnectedSpace (X × Y) :=
    inferInstance
-- product-locally-connected: A product of two nonempty spaces is locally connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
    TopologyByExample.locallyConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X × Y) :=
    inferInstance
-- product-locally-path-connected: A product of two nonempty spaces is locally path connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.locallyPathConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace (X × Y) :=
    inferInstance
-- product-locally-relatively-compact: A product of two nonempty spaces is locally relatively compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyRelativelyCompactSpace (X × Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.locallyRelativelyCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyRelativelyCompactSpace X] [TopologyByExample.LocallyRelativelyCompactSpace Y] :
    TopologyByExample.LocallyRelativelyCompactSpace (X × Y) :=
    inferInstance
-- product-metacompact-first-factor: A metacompact product has a metacompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace X)) :=
    TopologyByExample.metacompactSpace_of_prod_left
-- product-metacompact-second-factor: A metacompact product has a metacompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace Y)) :=
    TopologyByExample.metacompactSpace_of_prod_right
-- product-metrizable: A product of two nonempty spaces is metrizable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
    inferInstance
-- product-normal-first-factor: If a product is normal and its second factor is nonempty, its first factor is normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((NormalSpace (X × Y)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_left (Y := Y)
-- product-normal-second-factor: If a product is normal and its first factor is nonempty, its second factor is normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((NormalSpace (X × Y)) → (NormalSpace Y)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_right (X := X)
-- product-omega-bounded: Products of ω-bounded spaces are ω-bounded
noncomputable example := @TopologyByExample.omegaBounded_pi
assert_standard_axioms TopologyByExample.omegaBounded_pi
-- product-paracompact-compact: The product of a paracompact space and a compact space is paracompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ParacompactSpace X) → (CompactSpace Y) → (ParacompactSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace
-- product-path-connected: A product of two nonempty spaces is path connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) :=
    TopologyByExample.pathPreconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.PathPreconnectedSpace Y] :
    TopologyByExample.PathPreconnectedSpace (X × Y) :=
    inferInstance
-- product-perfectly-normal-first-factor: If a product is perfectly normal and its second factor is nonempty, its first factor is perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y)
-- product-perfectly-normal-second-factor: If a product is perfectly normal and its first factor is nonempty, its second factor is perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right (X := X)
-- product-pseudocompact-first-factor: If a product is pseudocompact and its second factor is nonempty, its first factor is pseudocompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_left (Y := Y)
-- product-pseudocompact-second-factor: If a product is pseudocompact and its first factor is nonempty, its second factor is pseudocompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace Y)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_right (X := X)
-- product-r0: A product of two nonempty spaces is R₀ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (R0Space (X × Y)) ↔ (R0Space X) ∧ (R0Space Y) :=
    TopologyByExample.r0Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [R0Space X] [R0Space Y] :
    R0Space (X × Y) :=
    inferInstance
-- product-regular: A product of two nonempty spaces is regular iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
    TopologyByExample.regularSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
    inferInstance
-- product-scattered: A product of two nonempty spaces is scattered iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.ScatteredSpace (X × Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.scatteredSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ScatteredSpace X] [TopologyByExample.ScatteredSpace Y] :
    TopologyByExample.ScatteredSpace (X × Y) :=
    inferInstance
-- product-second-category-factors: If a product is of second category, so are both factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set X))) ∧ ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set Y))) :=
    ⟨TopologyByExample.not_isMeagre_univ_of_prod_left, TopologyByExample.not_isMeagre_univ_of_prod_right⟩
-- product-second-countable-first-factor: If a product is second countable and its second factor is nonempty, its first factor is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_left (Y := Y)
-- product-second-countable-second-factor: If a product is second countable and its first factor is nonempty, its second factor is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology Y)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_right (X := X)
-- product-second-countable: A product of two second countable spaces is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
    inferInstance
-- product-semiregular: A product of two semiregular spaces is semiregular
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SemiregularSpace X] [TopologyByExample.SemiregularSpace Y] :
    TopologyByExample.SemiregularSpace (X × Y) :=
    inferInstance
-- product-separable-first-factor: If a product is separable and its second factor is nonempty, its first factor is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
    fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)
-- product-separable-second-factor: If a product is separable and its first factor is nonempty, its second factor is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y)) :=
    fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)
-- product-separable: A product of two separable spaces is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
    inferInstance
-- product-sequentially-compact: A product of two sequentially compact spaces is sequentially compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
    TopologyByExample.instSeqCompactSpaceProd
-- product-sigma-compact: A product of two nonempty spaces is σ-compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SigmaCompactSpace (X × Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
    TopologyByExample.sigmaCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X × Y) :=
    inferInstance
-- product-sigma-locally-finite-base: A product of two nonempty spaces has a σ-locally finite base iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SigmaLocallyFiniteBase (X × Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
    TopologyByExample.sigmaLocallyFiniteBase_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.SigmaLocallyFiniteBase Y] :
    TopologyByExample.SigmaLocallyFiniteBase (X × Y) :=
    TopologyByExample.sigmaLocallyFiniteBase_prod
-- product-strongly-connected: A product of two nonempty spaces is strongly connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y) :=
    TopologyByExample.stronglyConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.StronglyConnectedSpace Y] :
    TopologyByExample.StronglyConnectedSpace (X × Y) :=
    inferInstance
-- product-t0: A product of two nonempty spaces is T₀ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
    TopologyByExample.t0Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] :
    T0Space (X × Y) :=
    inferInstance
-- product-t1: A product of two nonempty spaces is T₁ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
    inferInstance
-- product-t2: A product of two nonempty spaces is Hausdorff iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
    inferInstance
-- product-totally-disconnected: A product of two nonempty spaces is totally disconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.totallyDisconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X × Y) :=
    inferInstance
-- product-totally-path-disconnected: A product of two nonempty spaces is totally path disconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace Y] :
    TopologyByExample.TotallyPathDisconnectedSpace (X × Y) :=
    inferInstance
-- product-totally-separated: A product of two nonempty spaces is totally separated iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
    inferInstance
-- product-ultraconnected: A product of two nonempty spaces is ultraconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.UltraconnectedSpace (X × Y)) ↔ (TopologyByExample.UltraconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace Y) :=
    TopologyByExample.ultraconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.UltraconnectedSpace Y] :
    TopologyByExample.UltraconnectedSpace (X × Y) :=
    inferInstance
-- product-urysohn: A product of two nonempty spaces is Urysohn iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T25Space (X × Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
    TopologyByExample.t25Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T25Space X] [T25Space Y] :
    T25Space (X × Y) :=
    inferInstance
-- product-weakly-locally-compact: A product of two nonempty spaces is weakly locally compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (WeaklyLocallyCompactSpace (X × Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.weaklyLocallyCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y] :
    WeaklyLocallyCompactSpace (X × Y) :=
    inferInstance
-- product-with-discrete-first-factor-completely-normal: A product with a nonempty discrete first factor is completely normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-countably-paracompact: A product with a nonempty discrete first factor is countably paracompact iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace Y) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-extremally-disconnected: A product with a nonempty discrete first factor is extremally disconnected iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (ExtremallyDisconnected Y) → (ExtremallyDisconnected (X × Y))) ∧ ((DiscreteTopology X) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected Y)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-normal: A product with a nonempty discrete first factor is normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-paracompact: A product with a nonempty discrete first factor is paracompact iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (ParacompactSpace (X × Y)) → (ParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-perfectly-normal: A product with a nonempty discrete first factor is perfectly normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-semiregular: A product with a nonempty discrete first factor is semiregular iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.SemiregularSpace Y) → (TopologyByExample.SemiregularSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-second-factor-completely-normal: A product with a nonempty discrete second factor is completely normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-countably-paracompact: A product with a nonempty discrete second factor is countably paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-extremally-disconnected: A product with a nonempty discrete second factor is extremally disconnected iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (ExtremallyDisconnected X) → (ExtremallyDisconnected (X × Y))) ∧ ((DiscreteTopology Y) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-normal: A product with a nonempty discrete second factor is normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-paracompact: A product with a nonempty discrete second factor is paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (ParacompactSpace X) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-perfectly-normal: A product with a nonempty discrete second factor is perfectly normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-semiregular: A product with a nonempty discrete second factor is semiregular iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiregularSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-zero-dimensional: A product of two nonempty spaces is zero-dimensional iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
    TopologyByExample.zeroDimensionalSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
    inferInstance
-- r0-t0-implies-t1: R₀ T₀ spaces are T₁
example (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
-- real-intervals-imply-local-arc-connectedness: Real intervals give local arc connectedness in the order topology
noncomputable example := @TopologyByExample.locallyArcConnectedSpace_of_intervals
assert_standard_axioms TopologyByExample.locallyArcConnectedSpace_of_intervals
-- real-refinement-dense-codense-open-set: A refinement of the real line with an open set that is dense and codense is not σ-compact and has only constant paths
noncomputable example := @TopologyByExample.not_sigmaCompactSpace_and_totallyPathDisconnectedSpace
assert_standard_axioms TopologyByExample.not_sigmaCompactSpace_and_totallyPathDisconnectedSpace
-- regular-hereditarily-lindelof-implies-perfectly-normal: Regular hereditarily Lindelöf spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
-- regular-implies-r0: Regular spaces are R₀
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace
-- regular-implies-semiregular: Regular spaces are semiregular
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
-- regular-lindelof-implies-normal: Regular Lindelöf spaces are normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance
-- regular-lindelof-implies-paracompact: Regular Lindelöf spaces are paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
-- regular-normal-sigma-locally-finite-base-implies-perfectly-normal: Regular normal spaces with a σ-locally finite base are perfectly normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
-- regular-sigma-locally-finite-base-implies-countably-paracompact: Regular spaces with a σ-locally finite base are countably paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
-- regular-t2-second-countable-implies-metrizable: Regular Hausdorff second countable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- regular-weakly-locally-compact-implies-baire: Weakly locally compact regular spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- regular-weakly-locally-compact-implies-completely-regular: Regular weakly locally compact spaces are completely regular
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- regular-weakly-locally-compact-implies-locally-compact: Weakly locally compact regular spaces are locally compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- regular-weakly-locally-compact-implies-locally-relatively-compact: Weakly locally compact regular spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace
-- retract-countably-metacompact: Retracts of countably metacompact spaces are countably metacompact
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_retract
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_retract
-- retract-fully-t4: Continuous retracts of fully T₄ spaces are fully T₄
noncomputable example := @TopologyByExample.fullyT4Space_of_retract
assert_standard_axioms TopologyByExample.fullyT4Space_of_retract
-- retract-metacompact: Retracts of metacompact spaces are metacompact
noncomputable example := @TopologyByExample.metacompactSpace_of_retract
assert_standard_axioms TopologyByExample.metacompactSpace_of_retract
-- retract-normal: A retract of a normal space is normal
noncomputable example := @TopologyByExample.normalSpace_of_leftInverse
assert_standard_axioms TopologyByExample.normalSpace_of_leftInverse
-- same-closures-connected: A topology in which open sets have the same closures as in a connected topology is connected
noncomputable example := @TopologyByExample.preconnectedSpace_of_closure_eq
assert_standard_axioms TopologyByExample.preconnectedSpace_of_closure_eq
-- scattered-implies-t0: Scattered spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
-- scattered-no-isolated-point-implies-subsingleton: A scattered space with no isolated point has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2
-- scattered-t1-implies-totally-disconnected: Scattered T₁ spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- second-countable-generated-topology: The topology generated by two second countable topologies is second countable
noncomputable example := @TopologyByExample.secondCountableTopology_inf
assert_standard_axioms TopologyByExample.secondCountableTopology_inf
-- second-countable-implies-first-countable: Second countable spaces are first countable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance
-- second-countable-implies-hereditarily-lindelof: Second countable spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
    inferInstance
-- second-countable-implies-lindelof: Second countable spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
-- second-countable-implies-separable: Second countable spaces are separable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- second-countable-implies-sigma-locally-finite-base: Second countable spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- second-countable-t0-implies-cardinality-at-most-2-to-c: Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
-- second-countable-t0-not-smaller-than-continuum-implies-cardinality-c: Every second countable T₀ space whose cardinality is not less than the continuum has cardinality equal to the continuum
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3
-- second-factor-embeds-in-product: A space embeds in its product with a space as a vertical slice
noncomputable example := @isEmbedding_prodMkRight
assert_standard_axioms isEmbedding_prodMkRight
-- separable-implies-countable-chain-condition: Separable spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
-- separable-large-discrete-subspace-not-completely-normal: A separable space with a discrete subspace of cardinality at least the continuum is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
-- separable-metacompact-implies-lindelof: Separable and Metacompact implies lindelof
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
-- separable-metrizable-implies-second-countable: Separable metrizable spaces are second countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
-- separable-omega-bounded-implies-compact: Separable ω-bounded spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded h2
-- separable-t2-implies-cardinality-at-most-2-to-c: Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
-- sequential-countably-compact-implies-sequentially-compact: Sequential countably compact spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    inferInstance
-- sequentially-compact-implies-countably-compact: Sequentially compact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
-- sequentially-discrete-frechet-urysohn-implies-discrete: Sequentially discrete Fréchet–Urysohn spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
-- sequentially-discrete-implies-totally-path-disconnected: Sequentially discrete spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
-- sequentially-discrete-sequentially-compact-implies-finite: Sequentially discrete, sequentially compact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite
-- sierpinski-theorem: Sierpiński's theorem on countable partitions of continua
noncomputable example := @IsPreconnected.subsingleton_setOf_inter_nonempty
assert_standard_axioms IsPreconnected.subsingleton_setOf_inter_nonempty
-- sigma-compact-implies-lindelof: σ-compact spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
-- sigma-compact-product-cofinitely-compact: A σ-compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
-- sigma-compact-t2-implies-metacompact: Hausdorff sigma-compact spaces are metacompact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
-- sigma-compact-weakly-locally-compact-implies-sigma-locally-compact: σ-compact weakly locally compact spaces are σ-locally compact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
-- sigma-locally-compact-implies-sigma-compact: σ-locally compact spaces are σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
-- sigma-locally-compact-implies-weakly-locally-compact: σ-locally compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
-- sigma-locally-finite-base-implies-first-countable: A σ-locally finite base implies first countability
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
    inferInstance
-- star-convex-implies-arc-connected: Star-convex sets are arc connected
noncomputable example := @TopologyByExample.arcConnectedSpace_of_starConvex
assert_standard_axioms TopologyByExample.arcConnectedSpace_of_starConvex
-- strictly-increasing-continuous-embedding: A continuous strictly increasing map between linearly ordered spaces is an embedding
noncomputable example := @TopologyByExample.isInducing_of_strictMono_of_continuous
assert_standard_axioms TopologyByExample.isInducing_of_strictMono_of_continuous
-- strongly-connected-completely-regular-implies-indiscrete: Strongly connected completely regular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace
-- strongly-connected-functionally-hausdorff-implies-subsingleton: A strongly connected, functionally Hausdorff space has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
-- strongly-connected-implies-connected: Strongly connected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- strongly-connected-implies-pseudocompact: Strongly connected spaces are pseudocompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
-- submetrizable-implies-functionally-hausdorff: Submetrizable spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
-- subsingleton-characterisation: A space with at most one point is the empty space or the one-point space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Nonempty (X ≃ₜ Empty) ∨ Nonempty (X ≃ₜ Unit) :=
    TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X)
assert_standard_axioms TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton
-- subsingleton-implies-arc-connected: Spaces with at most one point are arc connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X :=
    inferInstance
-- subsingleton-implies-biconnected: Spaces with at most one point are biconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
-- subsingleton-implies-discrete: Spaces with at most one point are discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
-- subsingleton-implies-finite: Spaces with at most one point are finite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
    inferInstance
-- subsingleton-implies-indiscrete: Spaces with at most one point are indiscrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance
-- subspace-completely-normal: Subspaces of completely normal spaces are completely normal
noncomputable example := @Topology.IsInducing.completelyNormalSpace
assert_standard_axioms Topology.IsInducing.completelyNormalSpace
-- subspace-completely-regular: Subspaces of completely regular spaces are completely regular
noncomputable example := @Topology.IsInducing.completelyRegularSpace
assert_standard_axioms Topology.IsInducing.completelyRegularSpace
-- subspace-first-countable: Subspaces of first countable spaces are first countable
noncomputable example := @TopologicalSpace.Subtype.firstCountableTopology
assert_standard_axioms TopologicalSpace.Subtype.firstCountableTopology
-- subspace-metrizable: Subspaces of metrizable spaces are metrizable
noncomputable example := @Topology.IsEmbedding.metrizableSpace
assert_standard_axioms Topology.IsEmbedding.metrizableSpace
-- subspace-perfectly-normal: Subspaces of perfectly normal spaces are perfectly normal
noncomputable example := @Topology.IsInducing.perfectlyNormalSpace
assert_standard_axioms Topology.IsInducing.perfectlyNormalSpace
-- subspace-r0: Subspaces of R₀ spaces are R₀
noncomputable example := @Topology.IsInducing.r0Space
assert_standard_axioms Topology.IsInducing.r0Space
-- subspace-regular: Subspaces of regular spaces are regular
noncomputable example := @Topology.IsInducing.regularSpace
assert_standard_axioms Topology.IsInducing.regularSpace
-- subspace-second-countable: Subspaces of second countable spaces are second countable
noncomputable example := @TopologicalSpace.Subtype.secondCountableTopology
assert_standard_axioms TopologicalSpace.Subtype.secondCountableTopology
-- subspace-t0: Subspaces of T₀ spaces are T₀
noncomputable example := @Topology.IsEmbedding.t0Space
assert_standard_axioms Topology.IsEmbedding.t0Space
-- subspace-t1: Subspaces of T₁ spaces are T₁
noncomputable example := @Topology.IsEmbedding.t1Space
assert_standard_axioms Topology.IsEmbedding.t1Space
-- subspace-t2: Subspaces of Hausdorff spaces are Hausdorff
noncomputable example := @Topology.IsEmbedding.t2Space
assert_standard_axioms Topology.IsEmbedding.t2Space
-- subspace-urysohn: Subspaces of Urysohn spaces are Urysohn
noncomputable example := @Topology.IsEmbedding.t25Space
assert_standard_axioms Topology.IsEmbedding.t25Space
-- successor-isolated: In a linear order without a greatest element, successors are isolated
noncomputable example := @TopologyByExample.isOpen_singleton_succ
assert_standard_axioms TopologyByExample.isOpen_singleton_succ
-- sum-cardinality-at-most-2-to-c: A disjoint sum of two spaces each of cardinality at most $2^{\mathfrak{c}}$ also has cardinality at most $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (X ⊕ Y) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_sum h1 h2
-- sum-cardinality-c-left-smaller-other: A smaller summand preserves continuum cardinality in the sum (left)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_left_less
-- sum-cardinality-c-right-smaller-other: A smaller summand preserves continuum cardinality in the sum (right)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk Y = Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_right_less
-- sum-cardinality-c: Finite sums preserve continuum cardinality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) :
    Cardinal.mk (X ⊕ Y) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.sum h1 h2
-- sum-cardinality-less-than-c: Finite sums preserve cardinality smaller than continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (X ⊕ Y) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.sum_less h1 h2
-- sum-compact: A disjoint sum is compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
    TopologyByExample.compactSpace_sum_iff
-- sum-completely-metrizable: A disjoint sum is completely metrizable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.isCompletelyMetrizableSpace_sum_iff
-- sum-completely-normal: A disjoint sum is completely normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyNormalSpace (X ⊕ Y)) ↔ (CompletelyNormalSpace X) ∧ (CompletelyNormalSpace Y) :=
    TopologyByExample.completelyNormalSpace_sum_iff
-- sum-completely-regular: A disjoint sum is completely regular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_sum_iff
-- sum-countable-chain-condition: A disjoint sum satisfies the countable chain condition iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ S : Set (Set (X ⊕ Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ccc_sum_iff
-- sum-countably-compact: A disjoint sum is countably compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CountablyCompactSpace (X ⊕ Y)) ↔ (CountablyCompactSpace X) ∧ (CountablyCompactSpace Y) :=
    TopologyByExample.countablyCompactSpace_sum_iff
-- sum-countably-paracompact: A disjoint sum is countably paracompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyParacompactSpace X) ∧ (TopologyByExample.CountablyParacompactSpace Y) :=
    TopologyByExample.countablyParacompactSpace_sum_iff
-- sum-discrete: A disjoint sum is discrete iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology (X ⊕ Y)) ↔ (DiscreteTopology X) ∧ (DiscreteTopology Y) :=
    TopologyByExample.discreteTopology_sum_iff
-- sum-extremally-disconnected: A disjoint sum is extremally disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
    TopologyByExample.extremallyDisconnected_sum_iff
-- sum-first-countable: A disjoint sum is first countable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
    TopologyByExample.firstCountableTopology_sum_iff
-- sum-fully-t4-summands: Both summands of a fully T₄ sum are fully T₄
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FullyT4Space (X ⊕ Y)) → (TopologyByExample.FullyT4Space X)) ∧ ((TopologyByExample.FullyT4Space (X ⊕ Y)) → (TopologyByExample.FullyT4Space Y)) :=
    ⟨fun _ ↦ (TopologyByExample.fullyT4Space_of_sum (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.fullyT4Space_of_sum (X := X) (Y := Y)).2⟩
-- sum-functionally-hausdorff: A disjoint sum is functionally Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_sum_iff
-- sum-hyperconnected-summands: If a disjoint sum is hyperconnected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩
-- sum-limit-point-compact: A disjoint sum is limit point compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧ (∀ s : Set Y, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.limitPointCompact_sum_iff
-- sum-lindelof: A disjoint sum is Lindelöf iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LindelofSpace (X ⊕ Y)) ↔ (LindelofSpace X) ∧ (LindelofSpace Y) :=
    TopologyByExample.lindelofSpace_sum_iff
-- sum-locally-arc-connected: A disjoint sum is locally arc connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocallyArcConnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.LocallyArcConnectedSpace X) ∧ (TopologyByExample.LocallyArcConnectedSpace Y) :=
    TopologyByExample.locallyArcConnectedSpace_sum_iff
-- sum-locally-connected: A disjoint sum is locally connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
    TopologyByExample.locallyConnectedSpace_sum_iff
-- sum-locally-path-connected: A disjoint sum is locally path connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyPathConnectedSpace (X ⊕ Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.locallyPathConnectedSpace_sum_iff
-- sum-locally-relatively-compact: A disjoint sum is locally relatively compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocallyRelativelyCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.locallyRelativelyCompactSpace_sum_iff
-- sum-metrizable: A disjoint sum is metrizable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_sum_iff
-- sum-normal: A disjoint sum is normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (NormalSpace (X ⊕ Y)) ↔ (NormalSpace X) ∧ (NormalSpace Y) :=
    TopologyByExample.normalSpace_sum_iff
-- sum-not-connected: A disjoint sum of two nonempty spaces is not connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_preconnectedSpace_sum
-- sum-not-hyperconnected: A disjoint sum of two nonempty spaces is not hyperconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_preirreducibleSpace_sum
-- sum-not-path-connected: A disjoint sum of two nonempty spaces is not path connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PathPreconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_pathPreconnectedSpace_sum
-- sum-not-strongly-connected: A disjoint sum of two nonempty spaces is not strongly connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_stronglyConnectedSpace_sum
-- sum-not-ultraconnected: A disjoint sum of two nonempty spaces is not ultraconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_ultraconnectedSpace_sum
-- sum-paracompact: A disjoint sum is paracompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ParacompactSpace (X ⊕ Y)) ↔ (ParacompactSpace X) ∧ (ParacompactSpace Y) :=
    TopologyByExample.paracompactSpace_sum_iff
-- sum-perfectly-normal: A disjoint sum is perfectly normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (PerfectlyNormalSpace (X ⊕ Y)) ↔ (PerfectlyNormalSpace X) ∧ (PerfectlyNormalSpace Y) :=
    TopologyByExample.perfectlyNormalSpace_sum_iff
-- sum-pseudocompact: A disjoint sum is pseudocompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.PseudocompactSpace (X ⊕ Y)) ↔ (TopologyByExample.PseudocompactSpace X) ∧ (TopologyByExample.PseudocompactSpace Y) :=
    TopologyByExample.pseudocompactSpace_sum_iff
-- sum-r0: A disjoint sum is R₀ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (R0Space (X ⊕ Y)) ↔ (R0Space X) ∧ (R0Space Y) :=
    TopologyByExample.r0Space_sum_iff
-- sum-regular: A disjoint sum is regular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (RegularSpace (X ⊕ Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
    TopologyByExample.regularSpace_sum_iff
-- sum-scattered: A disjoint sum is scattered iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.scatteredSpace_sum_iff
-- sum-second-category: A disjoint sum is of second category iff some summand is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X ⊕ Y))) → (¬ IsMeagre (Set.univ : Set X)) ∨ (¬ IsMeagre (Set.univ : Set Y))) ∧ ((¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) ∧ ((¬ IsMeagre (Set.univ : Set Y)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) :=
    ⟨fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.1 h, fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inr h)⟩
-- sum-second-countable: A disjoint sum is second countable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
    TopologyByExample.secondCountableTopology_sum_iff
-- sum-semiregular: A disjoint sum is semiregular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SemiregularSpace (X ⊕ Y)) ↔ (TopologyByExample.SemiregularSpace X) ∧ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.semiregularSpace_sum_iff
-- sum-separable: A disjoint sum is separable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y) :=
    TopologicalSpace.separableSpace_sum_iff
-- sum-sequentially-compact: A disjoint sum is sequentially compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SeqCompactSpace (X ⊕ Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
    TopologyByExample.seqCompactSpace_sum_iff
-- sum-sigma-compact: A disjoint sum is σ-compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SigmaCompactSpace (X ⊕ Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
    TopologyByExample.sigmaCompactSpace_sum_iff
-- sum-strongly-connected-summands: If a disjoint sum is strongly connected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩
-- sum-t0: A disjoint sum is T₀ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
    TopologyByExample.t0Space_sum_iff
-- sum-t1: A disjoint sum is T₁ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_sum_iff
-- sum-t2: A disjoint sum is Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_sum_iff
-- sum-totally-disconnected: A disjoint sum is totally disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallyDisconnectedSpace (X ⊕ Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.totallyDisconnectedSpace_sum_iff
-- sum-totally-path-disconnected: A disjoint sum is totally path disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_sum_iff
-- sum-totally-separated: A disjoint sum is totally separated iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallySeparatedSpace (X ⊕ Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_sum_iff
-- sum-ultraconnected-summands: If a disjoint sum is ultraconnected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → (TopologyByExample.UltraconnectedSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_right (X := X)⟩
-- sum-urysohn: A disjoint sum is Urysohn iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T25Space (X ⊕ Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
    TopologyByExample.t25Space_sum_iff
-- sum-weakly-locally-compact: A disjoint sum is weakly locally compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (WeaklyLocallyCompactSpace (X ⊕ Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.weaklyLocallyCompactSpace_sum_iff
-- sum-zero-dimensional: A disjoint sum is zero-dimensional iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ZeroDimensionalSpace (X ⊕ Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
    TopologyByExample.zeroDimensionalSpace_sum_iff
-- t0-alexandrov-second-countable-implies-countable: Second countable Alexandrov T₀ spaces are countable
example (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology
-- t0-regular-implies-urysohn: Regular T₀ spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace
-- t1-dispersion-point-implies-totally-path-disconnected: T₁ spaces with a dispersion point are totally path disconnected
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
-- t1-first-countable-almost-discrete-implies-completely-metrizable: First countable almost discrete T₁ spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace
-- t1-implies-r0: T₁ spaces are R₀
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space
-- t1-implies-t0: T₁ spaces are T₀
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
-- t1-limit-point-compact-implies-countably-compact: Limit point compact T₁ spaces are countably compact
example (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2
-- t2-implies-t1: Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
-- t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional: Weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- t2-weakly-locally-compact-implies-regular: Weakly locally compact Hausdorff spaces are regular
example (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
-- totally-disconnected-implies-t1: Totally disconnected spaces are T₁
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
    inferInstance
-- totally-disconnected-implies-totally-path-disconnected: Totally disconnected spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
-- totally-path-disconnected-implies-t1: Totally path disconnected spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance
-- totally-path-disconnected-locally-path-connected-implies-discrete: Totally path disconnected, locally path connected spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology
-- totally-path-disconnected-path-connected-implies-subsingleton: A totally path disconnected, path connected space has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton
-- totally-separated-implies-functionally-hausdorff: Totally separated spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
-- totally-separated-implies-t2: Totally separated spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
-- totally-separated-implies-totally-disconnected: Totally separated spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- totally-separated-implies-urysohn: Totally separated spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
-- tower-countable-sets-bounded: Every countable set of indices of a tower is bounded
noncomputable example := @TopologyByExample.IsTower.exists_forall_lt_of_countable
assert_standard_axioms TopologyByExample.IsTower.exists_forall_lt_of_countable
-- tower-length-initial-ordinal: The least ordinal that indexes a tower is the initial ordinal of the tower number
noncomputable example := @TopologyByExample.ord_towerNumber
assert_standard_axioms TopologyByExample.ord_towerNumber
-- tower-number-at-most-continuum: The tower number is at most the continuum
noncomputable example := @TopologyByExample.towerNumber_le_continuum
assert_standard_axioms TopologyByExample.towerNumber_le_continuum
-- tower-number-regular: The tower number is a regular cardinal
noncomputable example := @TopologyByExample.isRegular_towerNumber
assert_standard_axioms TopologyByExample.isRegular_towerNumber
-- tower-number-uncountable: The tower number is uncountable
noncomputable example := @TopologyByExample.aleph_one_le_towerNumber
assert_standard_axioms TopologyByExample.aleph_one_le_towerNumber
-- towers-exist: Towers exist
noncomputable example := @TopologyByExample.exists_isTower_toType
assert_standard_axioms TopologyByExample.exists_isTower_toType
-- twin-points: Points with the same punctured neighbourhoods
noncomputable example := @TopologyByExample.closure_mem_nhds_of_nhdsNE_eq
assert_standard_axioms TopologyByExample.closure_mem_nhds_of_nhdsNE_eq
-- tychonoff: Tychonoff's theorem
noncomputable example := @isCompact_univ_pi
assert_standard_axioms isCompact_univ_pi
-- ultraconnected-dispersion-implies-compact: Ultraconnected spaces with dispersion points are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
-- ultraconnected-implies-limit-point-compact: Ultraconnected spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_ultraconnectedSpace
-- ultraconnected-implies-normal: Ultraconnected spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance
-- ultraconnected-implies-path-connected: Ultraconnected spaces are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- ultraconnected-implies-strongly-connected: Ultraconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
-- ultraconnected-r0-implies-indiscrete: Ultraconnected R₀ spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space
-- ultrafilter-space-extremally-disconnected: The space of ultrafilters on a set is extremally disconnected
noncomputable example := @TopologyByExample.extremallyDisconnected_ultrafilter
assert_standard_axioms TopologyByExample.extremallyDisconnected_ultrafilter
-- ultrafilter-space-not-scattered: The space of ultrafilters on an infinite set is not scattered
noncomputable example := @TopologyByExample.not_scatteredSpace_ultrafilter
assert_standard_axioms TopologyByExample.not_scatteredSpace_ultrafilter
-- union-sequentially-compact: A union of two sequentially compact sets is sequentially compact
noncomputable example := @IsSeqCompact.union
assert_standard_axioms IsSeqCompact.union
-- urysohn-implies-t2: Urysohn spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
-- urysohns-lemma: Urysohn's lemma
noncomputable example := @exists_continuous_zero_one_of_isClosed
assert_standard_axioms exists_continuous_zero_one_of_isClosed
-- weakly-locally-compact-perfectly-normal-implies-first-countable: Weakly locally compact perfectly normal spaces are first countable
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
-- weakly-locally-compact-product-cofinitely-compact: A weakly locally compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
-- well-founded-order-closed-rays-open-scattered: A space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic
assert_standard_axioms TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic
-- well-order-closed-rays-open-scattered: A well-ordered space whose closed initial rays are open is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_isOpen_Iic
assert_standard_axioms TopologyByExample.scatteredSpace_of_isOpen_Iic
-- well-order-conditionally-complete: Every bounded subset of a well-ordered set has a least upper bound
noncomputable example := @TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
-- well-order-not-perfectly-normal: A well order in which countable sets are bounded is not perfectly normal
noncomputable example := @TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
assert_standard_axioms TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
-- well-order-plank-not-normal: The product of a well order in which countable sets are bounded with its one-point extension is not normal
noncomputable example := @TopologyByExample.not_normalSpace_prod_withTop
assert_standard_axioms TopologyByExample.not_normalSpace_prod_withTop
-- well-order-totally-separated: A well-ordered set with its order topology is totally separated
noncomputable example := @TopologyByExample.totallySeparatedSpace_of_wellFoundedLT
assert_standard_axioms TopologyByExample.totallySeparatedSpace_of_wellFoundedLT
-- zero-dimensional-implies-completely-regular: Zero-dimensional spaces are completely regular
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
-- zero-dimensional-t0-implies-totally-separated: Zero-dimensional T₀ spaces are totally separated
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

/-! ## Clauses induced by characterisations with status `lean`: each follows from the characterisation, the property's invariance and the listed spaces' values -/

-- subsingleton-characterisation ⇒ alexandrov
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    AlexandrovDiscrete X := by
  have s1 : AlexandrovDiscrete Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → AlexandrovDiscrete Empty := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_2 v_finite)
    exact v_alexandrov
  have s2 : AlexandrovDiscrete Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    exact v_alexandrov
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.alexandrovDiscrete_iff h.some).2 s2
-- subsingleton-characterisation ⇒ arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X := by
  have s1 : TopologyByExample.ArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.ArcConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ArcConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.ArcConnectedSpace Empty := (i_1 v_subsingleton)
    exact v_arc_connected
  have s2 : TopologyByExample.ArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.ArcConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ArcConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.ArcConnectedSpace Unit := (i_1 v_subsingleton)
    exact v_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.arcConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ baire
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    BaireSpace X := by
  have s1 : BaireSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Empty) → BaireSpace Empty := by
      intro h1
      exact (TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace : BaireSpace Empty)
    have v_baire : BaireSpace Empty := (i_3 v_completely_metrizable)
    exact v_baire
  have s2 : BaireSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.IsCompletelyMetrizableSpace Unit) → BaireSpace Unit := by
      intro h1
      exact (TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace : BaireSpace Unit)
    have v_baire : BaireSpace Unit := (i_3 v_completely_metrizable)
    exact v_baire
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ biconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X := by
  have s1 : TopologyByExample.BiconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    exact v_biconnected
  have s2 : TopologyByExample.BiconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    exact v_biconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.biconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_4 v_discrete)
    have i_5 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_5 v_scattered)
    have i_6 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := (i_6 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  have s2 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_3 v_subsingleton)
    have i_4 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_4 v_discrete)
    have i_5 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_5 v_scattered)
    have i_6 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := (i_6 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~cardinality-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.continuum) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → Cardinal.mk Empty < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Empty < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Empty < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Empty = Cardinal.continuum) → ¬(Cardinal.mk Empty < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Empty < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Empty = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  have s2 : ¬(Cardinal.mk Unit = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → Cardinal.mk Unit < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Unit < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Unit < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Unit = Cardinal.continuum) → ¬(Cardinal.mk Unit < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Unit < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Unit = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X < Cardinal.continuum := by
  have s1 : Cardinal.mk Empty < Cardinal.continuum := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → Cardinal.mk Empty < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Empty < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Empty < Cardinal.continuum := (i_3 v_countable)
    exact v_cardinality_less_than_c
  have s2 : Cardinal.mk Unit < Cardinal.continuum := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → Cardinal.mk Unit < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Unit < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Unit < Cardinal.continuum := (i_3 v_countable)
    exact v_cardinality_less_than_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityLessThanContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityLessThanContinuum_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ~closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have s1 : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_3 v_second_countable)
    have i_4 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_5 v_indiscrete)
    have i_6 : (TopologyByExample.UltraconnectedSpace Empty) → NormalSpace Empty := by
      intro h1
      exact (inferInstance : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_6 v_ultraconnected)
    have i_7 : (TopologicalSpace.SeparableSpace Empty) → (∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Empty) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Empty))
    have v_closed_discrete_continuum : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_7 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  have s2 : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_3 v_second_countable)
    have i_4 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_4 v_subsingleton)
    have i_5 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_5 v_indiscrete)
    have i_6 : (TopologyByExample.UltraconnectedSpace Unit) → NormalSpace Unit := by
      intro h1
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_6 v_ultraconnected)
    have i_7 : (TopologicalSpace.SeparableSpace Unit) → (∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Unit))
    have v_closed_discrete_continuum : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_7 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
-- subsingleton-characterisation ⇒ compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X := by
  have s1 : CompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    exact v_compact
  have s2 : CompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    exact v_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-metrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X := by
  have s1 : TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.IsCompletelyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Empty)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Empty := (i_2 v_discrete)
    exact v_completely_metrizable
  have s2 : TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.IsCompletelyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology : TopologicalSpace.IsCompletelyMetrizableSpace Unit)
    have v_completely_metrizable : TopologicalSpace.IsCompletelyMetrizableSpace Unit := (i_2 v_discrete)
    exact v_completely_metrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyNormalSpace X := by
  have s1 : CompletelyNormalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_3 v_perfectly_normal)
    exact v_completely_normal
  have s2 : CompletelyNormalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_3 v_perfectly_normal)
    exact v_completely_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.completelyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ completely-regular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyRegularSpace X := by
  have s1 : CompletelyRegularSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ZeroDimensionalSpace Empty := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_discrete)
    have i_3 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_3 v_zero_dimensional)
    exact v_completely_regular
  have s2 : CompletelyRegularSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have i_3 : (ZeroDimensionalSpace Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_3 v_zero_dimensional)
    exact v_completely_regular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.completelyRegularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PreconnectedSpace X := by
  have s1 : PreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → PreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : PreconnectedSpace Empty)
    have v_connected : PreconnectedSpace Empty := (i_2 v_biconnected)
    exact v_connected
  have s2 : PreconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.BiconnectedSpace Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (inferInstance : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_2 v_biconnected)
    exact v_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.preconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-chain-condition
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have s1 : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PreirreducibleSpace Empty) → ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1
      exact (TopologyByExample.countableChainCondition_of_preirreducibleSpace : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_3 v_hyperconnected)
    exact v_countable_chain_condition
  have s2 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PreirreducibleSpace Unit) → ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1
      exact (TopologyByExample.countableChainCondition_of_preirreducibleSpace : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_3 v_hyperconnected)
    exact v_countable_chain_condition
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable-extent
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_3 v_second_countable)
    have i_4 : (LindelofSpace Empty) → ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_4 v_lindelof)
    exact v_countable_extent
  have s2 : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_3 v_second_countable)
    have i_4 : (LindelofSpace Unit) → ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_4 v_lindelof)
    exact v_countable_extent
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Countable X := by
  have s1 : Countable Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    exact v_countable
  have s2 : Countable Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    exact v_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countably-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CountablyCompactSpace X := by
  have s1 : CountablyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → CountablyCompactSpace Empty := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Empty)
    have v_countably_compact : CountablyCompactSpace Empty := (i_3 v_compact)
    exact v_countably_compact
  have s2 : CountablyCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    have i_3 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_3 v_compact)
    exact v_countably_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countably-metacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyMetacompactSpace X := by
  have s1 : TopologyByExample.CountablyMetacompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_3 v_perfectly_normal)
    have i_4 : (TopologyByExample.CountablyParacompactSpace Empty) → TopologyByExample.CountablyMetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Empty)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Empty := (i_4 v_countably_paracompact)
    exact v_countably_metacompact
  have s2 : TopologyByExample.CountablyMetacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_3 v_perfectly_normal)
    have i_4 : (TopologyByExample.CountablyParacompactSpace Unit) → TopologyByExample.CountablyMetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Unit)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Unit := (i_4 v_countably_paracompact)
    exact v_countably_metacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ countably-paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyParacompactSpace X := by
  have s1 : TopologyByExample.CountablyParacompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_3 v_perfectly_normal)
    exact v_countably_paracompact
  have s2 : TopologyByExample.CountablyParacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_3 v_perfectly_normal)
    exact v_countably_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X := by
  have s1 : DiscreteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    exact v_discrete
  have s2 : DiscreteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    exact v_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.discreteTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.discreteTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ extremally-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ExtremallyDisconnected X := by
  have s1 : ExtremallyDisconnected Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ExtremallyDisconnected Empty := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Empty)
    have v_extremally_disconnected : ExtremallyDisconnected Empty := (i_2 v_discrete)
    exact v_extremally_disconnected
  have s2 : ExtremallyDisconnected Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ExtremallyDisconnected Unit := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Unit)
    have v_extremally_disconnected : ExtremallyDisconnected Unit := (i_2 v_discrete)
    exact v_extremally_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.extremallyDisconnected_iff h.some).2 s2
-- subsingleton-characterisation ⇒ finite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X := by
  have s1 : Finite Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    exact v_finite
  have s2 : Finite Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    exact v_finite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finite_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finite_iff h.some).2 s2
-- subsingleton-characterisation ⇒ first-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    FirstCountableTopology X := by
  have s1 : FirstCountableTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_3 v_second_countable)
    exact v_first_countable
  have s2 : FirstCountableTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_3 v_second_countable)
    exact v_first_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.firstCountableTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ frechet-urysohn
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    FrechetUrysohnSpace X := by
  have s1 : FrechetUrysohnSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_3 v_second_countable)
    have i_4 : (FirstCountableTopology Empty) → FrechetUrysohnSpace Empty := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Empty)
    have v_frechet_urysohn : FrechetUrysohnSpace Empty := (i_4 v_first_countable)
    exact v_frechet_urysohn
  have s2 : FrechetUrysohnSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_3 v_second_countable)
    have i_4 : (FirstCountableTopology Unit) → FrechetUrysohnSpace Unit := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Unit)
    have v_frechet_urysohn : FrechetUrysohnSpace Unit := (i_4 v_first_countable)
    exact v_frechet_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.frechetUrysohnSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ fully-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X := by
  have s1 : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FullyT4Space Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Empty)
    have v_fully_t4 : TopologyByExample.FullyT4Space Empty := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Empty) → T2Space Empty := by
      intro h1
      exact (inferInstance : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_metrizable)
    have i_5 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_5 v_t2)
    have i_6 : (TopologyByExample.FullyT4Space Empty) → (T1Space Empty) → TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty)
    have v_fully_normal : TopologyByExample.FullyT4Space Empty ∧ T1Space Empty := (i_6 v_fully_t4 v_t1)
    exact v_fully_normal
  have s2 : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FullyT4Space Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Unit)
    have v_fully_t4 : TopologyByExample.FullyT4Space Unit := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Unit) → T2Space Unit := by
      intro h1
      exact (inferInstance : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_metrizable)
    have i_5 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_5 v_t2)
    have i_6 : (TopologyByExample.FullyT4Space Unit) → (T1Space Unit) → TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := by
      intro h1 h2
      exact (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit)
    have v_fully_normal : TopologyByExample.FullyT4Space Unit ∧ T1Space Unit := (i_6 v_fully_t4 v_t1)
    exact v_fully_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fullyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ fully-t4
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FullyT4Space X := by
  have s1 : TopologyByExample.FullyT4Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.FullyT4Space Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Empty)
    have v_fully_t4 : TopologyByExample.FullyT4Space Empty := (i_2 v_discrete)
    exact v_fully_t4
  have s2 : TopologyByExample.FullyT4Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.FullyT4Space Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.FullyT4Space Unit)
    have v_fully_t4 : TopologyByExample.FullyT4Space Unit := (i_2 v_discrete)
    exact v_fully_t4
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.fullyT4Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ functionally-hausdorff
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FunctionallyHausdorffSpace X := by
  have s1 : TopologyByExample.FunctionallyHausdorffSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ZeroDimensionalSpace Empty := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_discrete)
    have i_3 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_3 v_zero_dimensional)
    have i_4 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_4 v_discrete)
    have i_5 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_5 v_scattered)
    have i_6 : (CompletelyRegularSpace Empty) → (T0Space Empty) → TopologyByExample.FunctionallyHausdorffSpace Empty := by
      intro h1 h2
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Empty)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Empty := (i_6 v_completely_regular v_t0)
    exact v_functionally_hausdorff
  have s2 : TopologyByExample.FunctionallyHausdorffSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have i_3 : (ZeroDimensionalSpace Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_3 v_zero_dimensional)
    have i_4 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_4 v_discrete)
    have i_5 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_5 v_scattered)
    have i_6 : (CompletelyRegularSpace Unit) → (T0Space Unit) → TopologyByExample.FunctionallyHausdorffSpace Unit := by
      intro h1 h2
      exact (inferInstance : TopologyByExample.FunctionallyHausdorffSpace Unit)
    have v_functionally_hausdorff : TopologyByExample.FunctionallyHausdorffSpace Unit := (i_6 v_completely_regular v_t0)
    exact v_functionally_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyConnectedSpace X := by
  have s1 : TopologyByExample.HereditarilyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    have i_3 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_3 v_indiscrete)
    have i_4 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Empty) → (CompletelyNormalSpace Empty) → TopologyByExample.HereditarilyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Empty)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Empty := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  have s2 : TopologyByExample.HereditarilyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    have i_3 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_3 v_indiscrete)
    have i_4 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Unit) → (CompletelyNormalSpace Unit) → TopologyByExample.HereditarilyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Unit)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Unit := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    HereditarilyLindelofSpace X := by
  have s1 : HereditarilyLindelofSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_3 v_second_countable)
    exact v_hereditarily_lindelof
  have s2 : HereditarilyLindelofSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_3 v_second_countable)
    exact v_hereditarily_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ hyperconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PreirreducibleSpace X := by
  have s1 : PreirreducibleSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    exact v_hyperconnected
  have s2 : PreirreducibleSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    exact v_hyperconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.preirreducibleSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ indiscrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X := by
  have s1 : IndiscreteTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    exact v_indiscrete
  have s2 : IndiscreteTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    exact v_indiscrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.indiscreteTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ limit-point-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Empty) → ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_ultraconnectedSpace : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_ultraconnected)
    exact v_limit_point_compact
  have s2 : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Unit) → ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_ultraconnectedSpace : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_ultraconnected)
    exact v_limit_point_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s2
-- subsingleton-characterisation ⇒ lindelof
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LindelofSpace X := by
  have s1 : LindelofSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_3 v_second_countable)
    exact v_lindelof
  have s2 : LindelofSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_3 v_second_countable)
    exact v_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.lindelofSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-arc-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyArcConnectedSpace X := by
  have s1 : TopologyByExample.LocallyArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyArcConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyArcConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyArcConnectedSpace Empty := (i_2 v_discrete)
    exact v_locally_arc_connected
  have s2 : TopologyByExample.LocallyArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyArcConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyArcConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyArcConnectedSpace Unit := (i_2 v_discrete)
    exact v_locally_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyCompactSpace X := by
  have s1 : LocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → AlexandrovDiscrete Empty := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Empty)
    have v_alexandrov : AlexandrovDiscrete Empty := (i_2 v_finite)
    have i_3 : (AlexandrovDiscrete Empty) → LocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : LocallyCompactSpace Empty)
    have v_locally_compact : LocallyCompactSpace Empty := (i_3 v_alexandrov)
    exact v_locally_compact
  have s2 : LocallyCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → AlexandrovDiscrete Unit := by
      intro h1
      exact (Finite.toAlexandrovDiscrete : AlexandrovDiscrete Unit)
    have v_alexandrov : AlexandrovDiscrete Unit := (i_2 v_finite)
    have i_3 : (AlexandrovDiscrete Unit) → LocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : LocallyCompactSpace Unit)
    have v_locally_compact : LocallyCompactSpace Unit := (i_3 v_alexandrov)
    exact v_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyConnectedSpace X := by
  have s1 : LocallyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (inferInstance : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_discrete)
    exact v_locally_connected
  have s2 : LocallyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → LocallyConnectedSpace Unit := by
      intro h1
      exact (inferInstance : LocallyConnectedSpace Unit)
    have v_locally_connected : LocallyConnectedSpace Unit := (i_2 v_discrete)
    exact v_locally_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-path-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyPathConnectedSpace X := by
  have s1 : LocallyPathConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_2 v_indiscrete)
    exact v_locally_path_connected
  have s2 : LocallyPathConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → LocallyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : LocallyPathConnectedSpace Unit)
    have v_locally_path_connected : LocallyPathConnectedSpace Unit := (i_2 v_indiscrete)
    exact v_locally_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ locally-relatively-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyRelativelyCompactSpace X := by
  have s1 : TopologyByExample.LocallyRelativelyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.LocallyRelativelyCompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace Empty)
    have v_locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace Empty := (i_3 v_compact)
    exact v_locally_relatively_compact
  have s2 : TopologyByExample.LocallyRelativelyCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    have i_3 : (CompactSpace Unit) → TopologyByExample.LocallyRelativelyCompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyRelativelyCompactSpace Unit)
    have v_locally_relatively_compact : TopologyByExample.LocallyRelativelyCompactSpace Unit := (i_3 v_compact)
    exact v_locally_relatively_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ metacompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.MetacompactSpace X := by
  have s1 : TopologyByExample.MetacompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_3 v_metrizable)
    have i_4 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_4 v_paracompact)
    exact v_metacompact
  have s2 : TopologyByExample.MetacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_3 v_metrizable)
    have i_4 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_4 v_paracompact)
    exact v_metacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metacompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ metrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.MetrizableSpace X := by
  have s1 : TopologicalSpace.MetrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    exact v_metrizable
  have s2 : TopologicalSpace.MetrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    exact v_metrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    NormalSpace X := by
  have s1 : NormalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Empty) → NormalSpace Empty := by
      intro h1
      exact (inferInstance : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_ultraconnected)
    exact v_normal
  have s2 : NormalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Unit) → NormalSpace Unit := by
      intro h1
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_ultraconnected)
    exact v_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.normalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ paracompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ParacompactSpace X := by
  have s1 : ParacompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_3 v_metrizable)
    exact v_paracompact
  have s2 : ParacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_3 v_metrizable)
    exact v_paracompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.paracompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ path-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PathPreconnectedSpace X := by
  have s1 : TopologyByExample.PathPreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.ArcConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ArcConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.ArcConnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.ArcConnectedSpace Empty) → TopologyByExample.PathPreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PathPreconnectedSpace Empty)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Empty := (i_2 v_arc_connected)
    exact v_path_connected
  have s2 : TopologyByExample.PathPreconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.ArcConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ArcConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.ArcConnectedSpace Unit := (i_1 v_subsingleton)
    have i_2 : (TopologyByExample.ArcConnectedSpace Unit) → TopologyByExample.PathPreconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.PathPreconnectedSpace Unit)
    have v_path_connected : TopologyByExample.PathPreconnectedSpace Unit := (i_2 v_arc_connected)
    exact v_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pathPreconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ perfectly-normal
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    PerfectlyNormalSpace X := by
  have s1 : PerfectlyNormalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_2 v_indiscrete)
    exact v_perfectly_normal
  have s2 : PerfectlyNormalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_2 v_indiscrete)
    exact v_perfectly_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.perfectlyNormalSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ pseudocompact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PseudocompactSpace X := by
  have s1 : TopologyByExample.PseudocompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → CountablyCompactSpace Empty := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Empty)
    have v_countably_compact : CountablyCompactSpace Empty := (i_3 v_compact)
    have i_4 : (CountablyCompactSpace Empty) → TopologyByExample.PseudocompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Empty)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Empty := (i_4 v_countably_compact)
    exact v_pseudocompact
  have s2 : TopologyByExample.PseudocompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    have i_3 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_3 v_compact)
    have i_4 : (CountablyCompactSpace Unit) → TopologyByExample.PseudocompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Unit)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Unit := (i_4 v_countably_compact)
    exact v_pseudocompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ r0
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    R0Space X := by
  have s1 : R0Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Empty) → R0Space Empty := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Empty)
    have v_r0 : R0Space Empty := (i_3 v_perfectly_normal)
    exact v_r0
  have s2 : R0Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PerfectlyNormalSpace Unit) → R0Space Unit := by
      intro h1
      exact (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space Unit)
    have v_r0 : R0Space Unit := (i_3 v_perfectly_normal)
    exact v_r0
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.r0Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ regular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    RegularSpace X := by
  have s1 : RegularSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_3 v_metrizable)
    exact v_regular
  have s2 : RegularSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_3 v_metrizable)
    exact v_regular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.regularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ scattered
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ScatteredSpace X := by
  have s1 : TopologyByExample.ScatteredSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_2 v_discrete)
    exact v_scattered
  have s2 : TopologyByExample.ScatteredSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_2 v_discrete)
    exact v_scattered
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ second-countable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SecondCountableTopology X := by
  have s1 : SecondCountableTopology Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    exact v_second_countable
  have s2 : SecondCountableTopology Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    exact v_second_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s2
-- subsingleton-characterisation ⇒ semiregular
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SemiregularSpace X := by
  have s1 : TopologyByExample.SemiregularSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_3 v_metrizable)
    have i_4 : (RegularSpace Empty) → TopologyByExample.SemiregularSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Empty)
    have v_semiregular : TopologyByExample.SemiregularSpace Empty := (i_4 v_regular)
    exact v_semiregular
  have s2 : TopologyByExample.SemiregularSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_3 v_metrizable)
    have i_4 : (RegularSpace Unit) → TopologyByExample.SemiregularSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Unit)
    have v_semiregular : TopologyByExample.SemiregularSpace Unit := (i_4 v_regular)
    exact v_semiregular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ separable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologicalSpace.SeparableSpace X := by
  have s1 : TopologicalSpace.SeparableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_3 v_second_countable)
    exact v_separable
  have s2 : TopologicalSpace.SeparableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_3 v_second_countable)
    exact v_separable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.separableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequential
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SequentialSpace X := by
  have s1 : SequentialSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (inferInstance : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_3 v_second_countable)
    have i_4 : (FirstCountableTopology Empty) → FrechetUrysohnSpace Empty := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Empty)
    have v_frechet_urysohn : FrechetUrysohnSpace Empty := (i_4 v_first_countable)
    have i_5 : (FrechetUrysohnSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (inferInstance : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_5 v_frechet_urysohn)
    exact v_sequential
  have s2 : SequentialSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (inferInstance : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_2 v_finite)
    have i_3 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_3 v_second_countable)
    have i_4 : (FirstCountableTopology Unit) → FrechetUrysohnSpace Unit := by
      intro h1
      exact (inferInstance : FrechetUrysohnSpace Unit)
    have v_frechet_urysohn : FrechetUrysohnSpace Unit := (i_4 v_first_countable)
    have i_5 : (FrechetUrysohnSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (inferInstance : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_5 v_frechet_urysohn)
    exact v_sequential
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentialSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequentially-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SeqCompactSpace X := by
  have s1 : SeqCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → SeqCompactSpace Empty := by
      intro h1
      exact (inferInstance : SeqCompactSpace Empty)
    have v_sequentially_compact : SeqCompactSpace Empty := (i_2 v_indiscrete)
    exact v_sequentially_compact
  have s2 : SeqCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → SeqCompactSpace Unit := by
      intro h1
      exact (inferInstance : SeqCompactSpace Unit)
    have v_sequentially_compact : SeqCompactSpace Unit := (i_2 v_indiscrete)
    exact v_sequentially_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.seqCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sequentially-discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SequentiallyDiscreteSpace X := by
  have s1 : TopologyByExample.SequentiallyDiscreteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ExtremallyDisconnected Empty := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Empty)
    have v_extremally_disconnected : ExtremallyDisconnected Empty := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Empty) → T2Space Empty := by
      intro h1
      exact (inferInstance : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_metrizable)
    have i_5 : (ExtremallyDisconnected Empty) → (T2Space Empty) → TopologyByExample.SequentiallyDiscreteSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected : TopologyByExample.SequentiallyDiscreteSpace Empty)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Empty := (i_5 v_extremally_disconnected v_t2)
    exact v_sequentially_discrete
  have s2 : TopologyByExample.SequentiallyDiscreteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ExtremallyDisconnected Unit := by
      intro h1
      exact (inferInstance : ExtremallyDisconnected Unit)
    have v_extremally_disconnected : ExtremallyDisconnected Unit := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Unit) → T2Space Unit := by
      intro h1
      exact (inferInstance : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_metrizable)
    have i_5 : (ExtremallyDisconnected Unit) → (T2Space Unit) → TopologyByExample.SequentiallyDiscreteSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected : TopologyByExample.SequentiallyDiscreteSpace Unit)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Unit := (i_5 v_extremally_disconnected v_t2)
    exact v_sequentially_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X := by
  have s1 : SigmaCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    exact v_sigma_compact
  have s2 : SigmaCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    have i_3 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_3 v_compact)
    exact v_sigma_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  have s1 : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    have i_4 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_5 v_discrete)
    have i_6 : (SigmaCompactSpace Empty) → (WeaklyLocallyCompactSpace Empty) → SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty)
    have v_sigma_locally_compact : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := (i_6 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  have s2 : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → CompactSpace Unit := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_2 v_finite)
    have i_3 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_3 v_compact)
    have i_4 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_5 v_discrete)
    have i_6 : (SigmaCompactSpace Unit) → (WeaklyLocallyCompactSpace Unit) → SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit)
    have v_sigma_locally_compact : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := (i_6 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s2
-- subsingleton-characterisation ⇒ sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SigmaLocallyFiniteBase X := by
  have s1 : TopologyByExample.SigmaLocallyFiniteBase Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.SigmaLocallyFiniteBase Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Empty)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Empty := (i_2 v_discrete)
    exact v_sigma_locally_finite_base
  have s2 : TopologyByExample.SigmaLocallyFiniteBase Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.SigmaLocallyFiniteBase Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Unit)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Unit := (i_2 v_discrete)
    exact v_sigma_locally_finite_base
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff h.some).2 s2
-- subsingleton-characterisation ⇒ strongly-connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyConnectedSpace X := by
  have s1 : TopologyByExample.StronglyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    have i_3 : (PreirreducibleSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_hyperconnected)
    exact v_strongly_connected
  have s2 : TopologyByExample.StronglyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    have i_3 : (PreirreducibleSpace Unit) → TopologyByExample.StronglyConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.StronglyConnectedSpace Unit)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Unit := (i_3 v_hyperconnected)
    exact v_strongly_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyConnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ submetrizable
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubmetrizableSpace X := by
  have s1 : TopologyByExample.SubmetrizableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_3 v_metrizable)
    exact v_submetrizable
  have s2 : TopologyByExample.SubmetrizableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_3 v_metrizable)
    exact v_submetrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.submetrizableSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t0
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T0Space X := by
  have s1 : T0Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_3 v_scattered)
    exact v_t0
  have s2 : T0Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_3 v_scattered)
    exact v_t0
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t0Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t1
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T1Space X := by
  have s1 : T1Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → T2Space Empty := by
      intro h1
      exact (inferInstance : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_metrizable)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    exact v_t1
  have s2 : T1Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → T2Space Unit := by
      intro h1
      exact (inferInstance : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_metrizable)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    exact v_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ t2
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T2Space X := by
  have s1 : T2Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Empty) → T2Space Empty := by
      intro h1
      exact (inferInstance : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_metrizable)
    exact v_t2
  have s2 : T2Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologicalSpace.MetrizableSpace Unit) → T2Space Unit := by
      intro h1
      exact (inferInstance : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_metrizable)
    exact v_t2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TotallyDisconnectedSpace X := by
  have s1 : TotallyDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ZeroDimensionalSpace Empty := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_3 v_discrete)
    have i_4 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_4 v_scattered)
    have i_5 : (ZeroDimensionalSpace Empty) → (T0Space Empty) → TotallySeparatedSpace Empty := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Empty)
    have v_totally_separated : TotallySeparatedSpace Empty := (i_5 v_zero_dimensional v_t0)
    have i_6 : (TotallySeparatedSpace Empty) → TotallyDisconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TotallyDisconnectedSpace Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := (i_6 v_totally_separated)
    exact v_totally_disconnected
  have s2 : TotallyDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_3 v_discrete)
    have i_4 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_4 v_scattered)
    have i_5 : (ZeroDimensionalSpace Unit) → (T0Space Unit) → TotallySeparatedSpace Unit := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Unit)
    have v_totally_separated : TotallySeparatedSpace Unit := (i_5 v_zero_dimensional v_t0)
    have i_6 : (TotallySeparatedSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_6 v_totally_separated)
    exact v_totally_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-path-disconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TotallyPathDisconnectedSpace X := by
  have s1 : TopologyByExample.TotallyPathDisconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Empty) → T2Space Empty := by
      intro h1
      exact (inferInstance : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_metrizable)
    have i_5 : (TopologyByExample.BiconnectedSpace Empty) → (T2Space Empty) → TopologyByExample.TotallyPathDisconnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace Empty)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Empty := (i_5 v_biconnected v_t2)
    exact v_totally_path_disconnected
  have s2 : TopologyByExample.TotallyPathDisconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.BiconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Unit)
    have v_biconnected : TopologyByExample.BiconnectedSpace Unit := (i_1 v_subsingleton)
    have i_2 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_2 v_subsingleton)
    have i_3 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_3 v_discrete)
    have i_4 : (TopologicalSpace.MetrizableSpace Unit) → T2Space Unit := by
      intro h1
      exact (inferInstance : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_metrizable)
    have i_5 : (TopologyByExample.BiconnectedSpace Unit) → (T2Space Unit) → TopologyByExample.TotallyPathDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace Unit)
    have v_totally_path_disconnected : TopologyByExample.TotallyPathDisconnectedSpace Unit := (i_5 v_biconnected v_t2)
    exact v_totally_path_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyPathDisconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ totally-separated
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TotallySeparatedSpace X := by
  have s1 : TotallySeparatedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ZeroDimensionalSpace Empty := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_3 v_discrete)
    have i_4 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_4 v_scattered)
    have i_5 : (ZeroDimensionalSpace Empty) → (T0Space Empty) → TotallySeparatedSpace Empty := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Empty)
    have v_totally_separated : TotallySeparatedSpace Empty := (i_5 v_zero_dimensional v_t0)
    exact v_totally_separated
  have s2 : TotallySeparatedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have i_3 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_3 v_discrete)
    have i_4 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_4 v_scattered)
    have i_5 : (ZeroDimensionalSpace Unit) → (T0Space Unit) → TotallySeparatedSpace Unit := by
      intro h1 h2
      exact (inferInstance : TotallySeparatedSpace Unit)
    have v_totally_separated : TotallySeparatedSpace Unit := (i_5 v_zero_dimensional v_t0)
    exact v_totally_separated
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallySeparatedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ ultraconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltraconnectedSpace X := by
  have s1 : TopologyByExample.UltraconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    exact v_ultraconnected
  have s2 : TopologyByExample.UltraconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    exact v_ultraconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ urysohn
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T25Space X := by
  have s1 : T25Space Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.ScatteredSpace Empty) → T0Space Empty := by
      intro h1
      exact (inferInstance : T0Space Empty)
    have v_t0 : T0Space Empty := (i_3 v_scattered)
    have i_4 : (DiscreteTopology Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_4 v_discrete)
    have i_5 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_5 v_metrizable)
    have i_6 : (T0Space Empty) → (RegularSpace Empty) → T25Space Empty := by
      intro h1 h2
      exact (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space Empty)
    have v_urysohn : T25Space Empty := (i_6 v_t0 v_regular)
    exact v_urysohn
  have s2 : T25Space Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.ScatteredSpace Unit) → T0Space Unit := by
      intro h1
      exact (inferInstance : T0Space Unit)
    have v_t0 : T0Space Unit := (i_3 v_scattered)
    have i_4 : (DiscreteTopology Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_4 v_discrete)
    have i_5 : (TopologicalSpace.MetrizableSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_5 v_metrizable)
    have i_6 : (T0Space Unit) → (RegularSpace Unit) → T25Space Unit := by
      intro h1 h2
      exact (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space Unit)
    have v_urysohn : T25Space Unit := (i_6 v_t0 v_regular)
    exact v_urysohn
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t25Space_iff h.some).2 s2
-- subsingleton-characterisation ⇒ weakly-locally-compact
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    WeaklyLocallyCompactSpace X := by
  have s1 : WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    exact v_weakly_locally_compact
  have s2 : WeaklyLocallyCompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_discrete)
    exact v_weakly_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s2
-- subsingleton-characterisation ⇒ zero-dimensional
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ZeroDimensionalSpace X := by
  have s1 : ZeroDimensionalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ZeroDimensionalSpace Empty := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_2 v_discrete)
    exact v_zero_dimensional
  have s2 : ZeroDimensionalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    exact v_zero_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.zeroDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.zeroDimensionalSpace_iff h.some).2 s2

/-! ## Asserted values with status `lean` -/

-- alexandroff-plank: baire = true
example : BaireSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.baireSpace
-- alexandroff-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.AlexandroffPlank = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.alexandroffPlank
-- alexandroff-plank: connected = false
example : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_preconnectedSpace
-- alexandroff-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffPlank.not_countableChainCondition
-- alexandroff-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
-- alexandroff-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_firstCountableTopology
-- alexandroff-plank: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
-- alexandroff-plank: lindelof = false
example : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_lindelofSpace
-- alexandroff-plank: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
-- alexandroff-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_metacompactSpace
-- alexandroff-plank: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.pseudocompactSpace
-- alexandroff-plank: regular = false
example : ¬(RegularSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_regularSpace
-- alexandroff-plank: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.semiregularSpace
-- alexandroff-plank: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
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
-- alexandroff-square: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_firstCountableTopology
-- alexandroff-square: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) :=
    TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
-- alexandroff-square: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.pathPreconnectedSpace
-- alexandroff-square: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.seqCompactSpace
-- alexandroff-square: t2 = true
example : T2Space TopologyByExample.AlexandroffSquare :=
    TopologyByExample.AlexandroffSquare.t2Space
-- altered-long-ray: baire = true
example : BaireSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.baireSpace
-- altered-long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.AlteredLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.alteredLongRay
-- altered-long-ray: connected = true
example : PreconnectedSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.preconnectedSpace
-- altered-long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AlteredLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlteredLongRay.not_countableChainCondition
-- altered-long-ray: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.functionallyHausdorffSpace
-- altered-long-ray: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_locallyConnectedSpace
-- altered-long-ray: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_pathPreconnectedSpace
-- altered-long-ray: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_semiregularSpace
-- altered-long-ray: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.seqCompactSpace
-- altered-long-ray: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_totallyPathDisconnectedSpace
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
-- arens-fort-space: countable = true
example : Countable TopologyByExample.ArensFort :=
    inferInstance
-- arens-fort-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) :=
    TopologyByExample.ArensFort.not_extremallyDisconnected
-- arens-fort-space: regular = true
example : RegularSpace TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.instRegularSpace
-- arens-fort-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.scatteredSpace
-- arens-fort-space: sequential = false
example : ¬(SequentialSpace TopologyByExample.ArensFort) :=
    TopologyByExample.ArensFort.not_sequentialSpace
-- arens-fort-space: t2 = true
example : T2Space TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.instT2Space
-- arens-space: countable = true
example : Countable TopologyByExample.ArensSpace :=
    inferInstance
-- arens-space: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_frechetUrysohnSpace
-- arens-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.scatteredSpace
-- arens-space: sequential = true
example : SequentialSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instSequentialSpace
-- arens-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
-- arens-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instZeroDimensionalSpace
-- arens-square: countable = true
example : Countable TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_hasIsolatedPoint
-- arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_pseudocompactSpace
-- arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.ArensSquare :=
    TopologyByExample.ArensSquare.instSemiregularSpace
-- arens-square: t2 = true
example : T2Space TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: urysohn = false
example : ¬(T25Space TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_t25Space
-- baire-space: cardinality-c = true
example : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.baire
-- butterfly-space: baire = true
example : BaireSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.baireSpace
-- butterfly-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Butterfly = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.butterfly
-- butterfly-space: first-countable = true
example : FirstCountableTopology TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.firstCountableTopology
-- butterfly-space: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.hereditarilyLindelofSpace
-- butterfly-space: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.locallyArcConnectedSpace
-- butterfly-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.pathPreconnectedSpace
-- butterfly-space: regular = true
example : RegularSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.regularSpace
-- butterfly-space: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_secondCountableTopology
-- butterfly-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.separableSpace
-- butterfly-space: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.sigmaCompactSpace
-- butterfly-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly :=
    TopologyByExample.Butterfly.submetrizableSpace
-- butterfly-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) :=
    TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
-- cantor-set: cardinality-c = true
example : Cardinal.mk (ℕ → Bool) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.cantor
-- cantor-set: countable = false
example : ¬(Countable (ℕ → Bool)) :=
    TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
-- circle: arc-connected = true
example : TopologyByExample.ArcConnectedSpace Circle :=
    TopologyByExample.arcConnectedSpace_circle
-- circle: compact = true
example : CompactSpace Circle :=
    TopologyByExample.Circle.compactSpace
-- circle: finite = false
example : ¬(Finite Circle) :=
    TopologyByExample.Circle.not_finite
-- circle: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace Circle :=
    TopologyByExample.locallyArcConnectedSpace_circle
-- circle: metrizable = true
example : TopologicalSpace.MetrizableSpace Circle :=
    TopologyByExample.Circle.metrizableSpace
-- circle-two-origins: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.WithOrigins.arcConnectedSpace_circle
-- circle-two-origins: baire = true
example : BaireSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.baireSpace
-- circle-two-origins: compact = true
example : CompactSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.compactSpace
-- circle-two-origins: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.WithOrigins.locallyArcConnectedSpace
-- circle-two-origins: second-countable = true
example : SecondCountableTopology TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.secondCountableTopology
-- circle-two-origins: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_semiregularSpace
-- circle-two-origins: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_stronglyConnectedSpace
-- circle-two-origins: t1 = true
example : T1Space TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.t1Space
-- closed-infinite-broom: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
-- closed-infinite-broom: compact = true
example : CompactSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.instCompactSpace
-- closed-infinite-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
    TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
-- closed-infinite-broom: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
    TopologyByExample.ClosedInfiniteBroom.metrizableSpace
-- closed-long-ray: linearly-orderable = true
example : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), letI := o; OrderTopology (OnePoint TopologyByExample.LongRay) :=
    TopologyByExample.ClosedLongRay.linearlyOrderable
-- closed-long-ray: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
-- closed-long-ray: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.LongRay)) :=
    TopologyByExample.ClosedLongRay.not_sequentialSpace
-- closed-ray-omega-one: arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.1
-- closed-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OmegaOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.closedRayOmegaOne
-- closed-ray-omega-one: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.closedRay.2
-- closed-topologists-sine-curve: compact = true
example : CompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
-- closed-topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
-- closed-topologists-sine-curve: connected = true
example : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve :=
    TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
-- closed-topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
-- closed-topologists-sine-curve: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
-- closed-topologists-sine-curve: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
    TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
-- cocountable-reals: cardinality-c = true
example : Cardinal.mk (TopologyByExample.CocountableTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- cofinite-left-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.cofiniteLeftRay
-- cofinite-left-ray-omega-one: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
-- cofinite-left-ray-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
-- cofinite-left-ray-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
-- cofinite-left-ray-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
-- cofinite-left-ray-omega-one: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
-- cofinite-left-ray-omega-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
-- cofinite-left-ray-omega-one: t1 = true
example : T1Space TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
-- cofinite-reals: cardinality-c = true
example : Cardinal.mk (CofiniteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- comb-space: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.arcConnectedSpace
-- comb-space: compact = true
example : CompactSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.instCompactSpace
-- comb-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) :=
    TopologyByExample.CombSpace.not_locallyConnectedSpace
-- comb-space: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace :=
    TopologyByExample.CombSpace.metrizableSpace
-- compact-complement: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.ArcExampleCoverage.compactComplement_arc
-- compact-complement: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompactComplement = Cardinal.continuum :=
    Cardinal.mk_real
-- compact-complement: compact = true
example : CompactSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instCompactSpace
-- compact-complement: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instPreirreducibleSpace
-- compact-complement: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instLocallyPathConnectedSpace
-- compact-complement: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CompactComplement)) :=
    TopologyByExample.CompactComplement.not_not_isMeagre_univ
-- compact-complement: second-countable = true
example : SecondCountableTopology TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instSecondCountableTopology
-- compact-complement: t1 = true
example : T1Space TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instT1Space
-- compact-complement: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_ultraconnectedSpace
-- concentric-circles: cardinality-c = true
example : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.concentricCircles
-- concentric-circles: compact = true
example : CompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.compactSpace
-- concentric-circles: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.completelyNormalSpace
-- concentric-circles: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_preconnectedSpace
-- concentric-circles: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConcentricCircles.not_countableChainCondition
-- concentric-circles: first-countable = true
example : FirstCountableTopology TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.firstCountableTopology
-- concentric-circles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
-- concentric-circles: t2 = true
example : T2Space TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.t2Space
-- concentric-circles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
-- cone-lexicographic-square: cardinality-c = true
example : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
-- cone-lexicographic-square: compact = true
example : CompactSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instCompactSpace
-- cone-lexicographic-square: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
-- cone-lexicographic-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
-- cone-lexicographic-square: first-countable = true
example : FirstCountableTopology TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
-- cone-lexicographic-square: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
-- cone-lexicographic-square: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
-- cone-lexicographic-square: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instPathPreconnectedSpace
-- cone-lexicographic-square: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) :=
    TopologyByExample.ConeLexicographicSquare.not_separableSpace
-- cone-lexicographic-square: t2 = true
example : T2Space TopologyByExample.ConeLexicographicSquare :=
    TopologyByExample.ConeLexicographicSquare.instT2Space
-- converging-sequence-non-hausdorff: compact = true
example : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- converging-sequence-non-hausdorff: countable = true
example : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.countable
-- converging-sequence-non-hausdorff: first-countable = false
example : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
-- converging-sequence-non-hausdorff: scattered = true
example : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
-- converging-sequence-non-hausdorff: semiregular = true
example : TopologyByExample.SemiregularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace
-- converging-sequence-non-hausdorff: t1 = true
example : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
-- countable-bouquet-of-circles: baire = true
example : BaireSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableBouquet = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.countableBouquet
-- countable-bouquet-of-circles: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_firstCountableTopology
-- countable-bouquet-of-circles: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.locallyArcConnectedSpace
-- countable-bouquet-of-circles: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: t1 = true
example : T1Space TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-complement-extension: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.anticompactSpace
-- countable-complement-extension: baire = true
example : BaireSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.baireSpace
-- countable-complement-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_biconnected
-- countable-complement-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableComplementExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- countable-complement-extension: connected = true
example : PreconnectedSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.preconnectedSpace
-- countable-complement-extension: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.CountableComplementExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CountableComplementExtension.countableChainCondition
-- countable-complement-extension: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_countablyMetacompactSpace
-- countable-complement-extension: lindelof = true
example : LindelofSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.lindelofSpace
-- countable-complement-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_locallyConnectedSpace
-- countable-complement-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_pseudocompactSpace
-- countable-complement-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_semiregularSpace
-- countable-complement-extension: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_separableSpace
-- countable-complement-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.submetrizableSpace
-- countable-sum-sierpinski: limit-point-compact = false
example : ¬(∀ s : Set (ℕ × Prop), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CountableSumSierpinski.not_limitPointCompact
-- deleted-diameter: baire = true
example : BaireSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.baireSpace
-- deleted-diameter: cardinality-c = true
example : Cardinal.mk TopologyByExample.DeletedDiameter = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.deletedDiameter
-- deleted-diameter: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
-- deleted-diameter: first-countable = true
example : FirstCountableTopology TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.firstCountableTopology
-- deleted-diameter: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
-- deleted-diameter: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.pathPreconnectedSpace
-- deleted-diameter: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_pseudocompactSpace
-- deleted-diameter: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_semiregularSpace
-- deleted-diameter: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.separableSpace
-- deleted-diameter: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.submetrizableSpace
-- deleted-dieudonne-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedDieudonnePlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedDieudonnePlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedDieudonnePlank.not_countableChainCondition
-- deleted-dieudonne-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_countablyParacompactSpace
-- deleted-dieudonne-plank: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.metacompactSpace
-- deleted-dieudonne-plank: normal = false
example : ¬(NormalSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_normalSpace
-- deleted-dieudonne-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_pseudocompactSpace
-- deleted-dieudonne-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.scatteredSpace
-- deleted-dieudonne-plank: sequential = false
example : ¬(SequentialSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentialSpace
-- deleted-dieudonne-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentiallyDiscreteSpace
-- deleted-dieudonne-plank: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_weaklyLocallyCompactSpace
-- deleted-dieudonne-plank: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.zeroDimensionalSpace
-- deleted-radius: baire = true
example : BaireSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.baireSpace
-- deleted-radius: cardinality-c = true
example : Cardinal.mk TopologyByExample.DeletedRadius = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.deletedRadius
-- deleted-radius: first-countable = true
example : FirstCountableTopology TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.firstCountableTopology
-- deleted-radius: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.hereditarilyLindelofSpace
-- deleted-radius: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.locallyArcConnectedSpace
-- deleted-radius: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.pathPreconnectedSpace
-- deleted-radius: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_pseudocompactSpace
-- deleted-radius: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_secondCountableTopology
-- deleted-radius: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_semiregularSpace
-- deleted-radius: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.separableSpace
-- deleted-radius: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_sigmaCompactSpace
-- deleted-radius: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.submetrizableSpace
-- deleted-sequence-of-intervals: baire = true
example : BaireSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.baireSpace
-- deleted-sequence-of-intervals: connected = true
example : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
-- deleted-sequence-of-intervals: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
-- deleted-sequence-of-intervals: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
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
-- deleted-sequence-of-intervals: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals :=
    TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
-- deleted-sequence-of-intervals: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
    TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
-- deleted-tychonoff-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedTychonoffPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedTychonoff
-- deleted-tychonoff-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedTychonoffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedTychonoffPlank.not_countableChainCondition
-- deleted-tychonoff-plank: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.countablyMetacompactSpace
-- deleted-tychonoff-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace
-- deleted-tychonoff-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_metacompactSpace
-- deleted-tychonoff-plank: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.pseudocompactSpace
-- deleted-tychonoff-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.scatteredSpace
-- deleted-tychonoff-plank: sequential = false
example : ¬(SequentialSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace
-- deleted-tychonoff-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffPlank) :=
    TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
-- deleted-tychonoff-plank: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
-- deleted-tychonoff-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.DeletedTychonoffPlank :=
    TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace
-- dieudonne-plank: completely-normal = false
example : ¬(CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.DieudonnePlank.not_completelyNormalSpace
-- dieudonne-plank-aleph-one: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.DieudonnePlankCardinality.AlephOnePlank) :=
    TopologyByExample.DieudonnePlankCardinality.alephOne_not_completelyNormal
-- discrete-ordinal-limit-successors: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_atMost
-- discrete-power-set-reals: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_atMost
-- discrete-power-set-reals: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_continuum
-- discrete-power-set-reals: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_less
-- discrete-rational-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.DiscreteRationalExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- discrete-rational-extension: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
-- discrete-rational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.secondCountableTopology
-- discrete-rational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
-- discrete-rational-extension: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
-- discrete-reals: cardinality-c = true
example : Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.discreteReals_cardinalityContinuum
-- divisor-topology: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.DivisorTopology :=
    TopologyByExample.DivisorTopology.anticompactSpace
-- divisor-topology: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_biconnected
-- divisor-topology: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_completelyNormalSpace
-- divisor-topology: countable = true
example : Countable TopologyByExample.DivisorTopology :=
    inferInstance
-- divisor-topology: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
-- divisor-topology: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_fullyT4Space
-- divisor-topology: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.DivisorTopology) :=
    TopologyByExample.DivisorTopology.not_preirreducibleSpace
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
-- double-arrow: cardinality-c = true
example : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.doubleArrow
-- double-arrow: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
-- double-arrow: countable = false
example : ¬(Countable TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_countable
-- double-arrow: first-countable = true
example : FirstCountableTopology TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instFirstCountableTopology
-- double-arrow: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
-- double-arrow: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) :=
    TopologyByExample.DoubleArrow.not_secondCountableTopology
-- double-arrow: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instSeparableSpace
-- double-arrow: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DoubleArrow :=
    TopologyByExample.DoubleArrow.instTotallySeparatedSpace
-- double-origin-plane: baire = true
example : BaireSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.baireSpace
-- double-origin-plane: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.locallyArcConnectedSpace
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
-- double-origin-plane: t2 = true
example : T2Space TopologyByExample.DoubleOriginPlane :=
    TopologyByExample.DoubleOriginPlane.t2Space
-- double-origin-plane: urysohn = false
example : ¬(T25Space TopologyByExample.DoubleOriginPlane) :=
    TopologyByExample.DoubleOriginPlane.not_t25Space
-- double-pointed-reals: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.arcConnectedSpace_real_prod_indiscrete
-- double-pointed-reals: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
-- ellentuck-topology: baire = true
example : BaireSpace TopologyByExample.Ellentuck :=
    TopologyByExample.Ellentuck.instBaireSpace
-- ellentuck-topology: cardinality-c = true
example : Cardinal.mk TopologyByExample.Ellentuck = Cardinal.continuum :=
    TopologyByExample.Ellentuck.cardinality_continuum
-- ellentuck-topology: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Ellentuck.not_countableChainCondition
-- ellentuck-topology: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_countablyParacompactSpace
-- ellentuck-topology: first-countable = true
example : FirstCountableTopology TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_hasIsolatedPoint
-- ellentuck-topology: normal = false
example : ¬(NormalSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_normalSpace
-- ellentuck-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_pseudocompactSpace
-- ellentuck-topology: t1 = true
example : T1Space TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
-- ellentuck-topology: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Ellentuck :=
    inferInstance
-- empty-space: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint Empty) :=
    TopologyByExample.not_hasDispersionPoint_of_isEmpty
-- empty-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set Empty)) :=
    TopologyByExample.EmptySpace.not_not_isMeagre_univ
-- empty-space: subsingleton = true
example : Subsingleton Empty :=
    inferInstance
-- everywhere-doubled-line: arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
-- everywhere-doubled-line: baire = true
example : BaireSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.baireSpace
-- everywhere-doubled-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.EverywhereDoubledLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.everywhereDoubled
-- everywhere-doubled-line: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
-- everywhere-doubled-line: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
-- everywhere-doubled-line: first-countable = true
example : FirstCountableTopology TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.firstCountableTopology
-- everywhere-doubled-line: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
-- everywhere-doubled-line: locally-compact = true
example : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
-- everywhere-doubled-line: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
-- everywhere-doubled-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
-- everywhere-doubled-line: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
-- everywhere-doubled-line: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) :=
    TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
-- everywhere-doubled-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.separableSpace
-- everywhere-doubled-line: t1 = true
example : T1Space TopologyByExample.EverywhereDoubledLine :=
    TopologyByExample.EverywhereDoubledLine.t1Space
-- excluded-point-uncountable: cardinality-c = true
example : Cardinal.mk (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- extended-topologists-sine-curve: compact = true
example : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
-- extended-topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
-- extended-topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
-- extended-topologists-sine-curve: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.pathPreconnectedSpace
-- fort-uncountable: cardinality-c = true
example : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- fortissimo-aleph-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoCardinalities.alephOne_atMost
-- fortissimo-aleph-two: cardinality-at-most-2-to-c = true
example : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoCardinalities.alephTwo_atMost
-- fortissimo-sierpinski: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
-- fortissimo-sierpinski: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.anticompactSpace
-- fortissimo-sierpinski: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.FortissimoSierpinski ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- fortissimo-sierpinski: connected = false
example : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
-- fortissimo-sierpinski: countable = false
example : ¬(Countable TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_countable
-- fortissimo-sierpinski: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FortissimoSierpinski.not_limitPointCompact
-- fortissimo-sierpinski: lindelof = true
example : LindelofSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.lindelofSpace
-- fortissimo-sierpinski: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
-- fortissimo-sierpinski: paracompact = true
example : ParacompactSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.paracompactSpace
-- fortissimo-sierpinski: r0 = false
example : ¬(R0Space TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_r0Space
-- fortissimo-sierpinski: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.FortissimoSierpinski :=
    TopologyByExample.FortissimoSierpinski.semiregularSpace
-- fortissimo-sierpinski: sequential = false
example : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) :=
    TopologyByExample.FortissimoSierpinski.not_sequentialSpace
-- fortissimo-uncountable: cardinality-c = true
example : Cardinal.mk (TopologyByExample.Fortissimo ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option Cardinal.mk_real
-- franklin-rajagopalan-initial: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instCountablyParacompactSpace
-- franklin-rajagopalan-initial: first-countable = true
example : FirstCountableTopology TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instFirstCountableTopology
-- franklin-rajagopalan-initial: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_fullyT4Space
-- franklin-rajagopalan-initial: lindelof = false
example : ¬(LindelofSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace
-- franklin-rajagopalan-initial: normal = true
example : NormalSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
-- franklin-rajagopalan-initial: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_perfectlyNormalSpace
-- franklin-rajagopalan-initial: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instScatteredSpace
-- franklin-rajagopalan-initial: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instSeparableSpace
-- franklin-rajagopalan-initial: t2 = true
example : T2Space TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instT2Space
-- franklin-rajagopalan-initial: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instWeaklyLocallyCompactSpace
-- franklin-rajagopalan-initial: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instZeroDimensionalSpace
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
-- franklin-rajagopalan-point: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instSeqCompactSpace
-- franklin-rajagopalan-point: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.FranklinRajagopalanPoint :=
    TopologyByExample.FranklinRajagopalanPoint.instTotallySeparatedSpace
-- franklin-rajagopalan-power: cardinality-c = true
example : Cardinal.mk (ℕ → TopologyByExample.FranklinRajagopalan) = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalanPower
-- franklin-rajagopalan-power: completely-normal = false
example : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
-- franklin-rajagopalan-space: compact = false
example : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_compactSpace
-- franklin-rajagopalan-space: normal = true
example : NormalSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instNormalSpace
-- franklin-rajagopalan-space: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
-- franklin-rajagopalan-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instScatteredSpace
-- franklin-rajagopalan-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeparableSpace
-- franklin-rajagopalan-space: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
-- franklin-rajagopalan-space: t2 = true
example : T2Space TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instT2Space
-- franklin-rajagopalan-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
-- franklin-rajagopalan-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
-- free-ultrafilter-topology: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
-- free-ultrafilter-topology: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.biconnectedSpace
-- free-ultrafilter-topology: countable = true
example : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    inferInstance
-- free-ultrafilter-topology: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite
-- free-ultrafilter-topology: hyperconnected = true
example : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
-- free-ultrafilter-topology: t1 = true
example : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
-- free-ultrafilter-topology: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
    TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
-- golomb-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_biconnected
-- golomb-space: connected = true
example : PreconnectedSpace TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: countable = true
example : Countable TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: first-countable = true
example : FirstCountableTopology TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_hasIsolatedPoint
-- golomb-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_locallyConnectedSpace
-- golomb-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.GolombSpace :=
    TopologyByExample.GolombSpace.instSemiregularSpace
-- golomb-space: t2 = true
example : T2Space TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: urysohn = false
example : ¬(T25Space TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_t25Space
-- half-disc: baire = true
example : BaireSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.baireSpace
-- half-disc: cardinality-c = true
example : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.halfDisc
-- half-disc: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
-- half-disc: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.countablyMetacompactSpace
-- half-disc: first-countable = true
example : FirstCountableTopology TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.firstCountableTopology
-- half-disc: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.locallyArcConnectedSpace
-- half-disc: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.pathPreconnectedSpace
-- half-disc: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) :=
    TopologyByExample.HalfDisc.not_pseudocompactSpace
-- half-disc: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) :=
    TopologyByExample.HalfDisc.not_semiregularSpace
-- half-disc: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.separableSpace
-- half-disc: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.submetrizableSpace
-- half-open-interval: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.arcConnectedSpace_halfOpenInterval
-- half-open-interval: compact = false
example : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HalfOpenInterval.not_compactSpace
-- half-open-interval: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
-- half-open-interval: metrizable = true
example : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.metrizableSpace
-- half-open-interval: sigma-locally-compact = true
example : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
-- hawaiian-earring: compact = true
example : CompactSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.instCompactSpace
-- hawaiian-earring: finite = false
example : ¬(Finite TopologyByExample.HawaiianEarring) :=
    TopologyByExample.HawaiianEarring.not_finite
-- hawaiian-earring: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
-- hawaiian-earring: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.metrizableSpace
-- hawaiian-earring: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.pathPreconnectedSpace
-- indiscrete-irrational-extension: baire = true
example : BaireSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.baireSpace
-- indiscrete-irrational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteIrrationalExtension.denseTrace
-- indiscrete-irrational-extension: connected = true
example : PreconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.preconnectedSpace
-- indiscrete-irrational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteIrrationalExtension) :=
    TopologyByExample.IndiscreteIrrationalExtension.not_locallyConnectedSpace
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
-- indiscrete-irrational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.submetrizableSpace
-- indiscrete-irrational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteIrrationalExtension :=
    TopologyByExample.IndiscreteIrrationalExtension.totallyPathDisconnectedSpace
-- indiscrete-naturals: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (WithTopology (ℕ) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_naturals_not_biconnected
-- indiscrete-naturals: countable = true
example : Countable (WithTopology (ℕ) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (ℕ)
-- indiscrete-pair: countable = true
example : Countable (WithTopology Bool ⊤) :=
    inferInstance
-- indiscrete-pair: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
-- indiscrete-pair-closed-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.closedExtensionPair_biconnected
-- indiscrete-pair-closed-extension: countable = true
example : Countable (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.closedExtensionPair_countable
-- indiscrete-pair-open-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.openExtensionPair_biconnected
-- indiscrete-pair-open-extension: countable = true
example : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.openExtensionPair_countable
-- indiscrete-rational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.IndiscreteRationalExtension.denseTrace
-- indiscrete-rational-extension: connected = true
example : PreconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.preconnectedSpace
-- indiscrete-rational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IndiscreteRationalExtension) :=
    TopologyByExample.IndiscreteRationalExtension.not_locallyConnectedSpace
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
-- indiscrete-rational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.submetrizableSpace
-- indiscrete-rational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IndiscreteRationalExtension :=
    TopologyByExample.IndiscreteRationalExtension.totallyPathDisconnectedSpace
-- indiscrete-reals: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_arc
-- indiscrete-reals: cardinality-c = true
example : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum :=
    TopologyByExample.IndiscreteCardinality.real_continuum
-- indiscrete-reals: countable = false
example : ¬(Countable (WithTopology (ℝ) ⊤)) :=
    TopologyByExample.IndiscreteCardinality.real_not_countable
-- indiscrete-reals: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local
-- indiscrete-three: biconnected = true
example : TopologyByExample.BiconnectedSpace (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.DispersionExamples.indiscrete_three_biconnected
-- indiscrete-three: countable = true
example : Countable (WithTopology (Fin 3) ⊤) :=
    TopologyByExample.IndiscreteCardinality.countable (Fin 3)
-- indiscrete-three: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint (WithTopology (Fin 3) ⊤)) :=
    TopologyByExample.DispersionExamples.indiscrete_three_not_dispersion
-- infinite-broom: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
-- infinite-broom: connected = true
example : PreconnectedSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.preconnectedSpace
-- infinite-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_locallyConnectedSpace
-- infinite-broom: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_pathPreconnectedSpace
-- infinite-broom: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.InfiniteBroom :=
    TopologyByExample.InfiniteBroom.sigmaCompactSpace
-- infinite-broom: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_totallyPathDisconnectedSpace
-- infinite-broom: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteBroom) :=
    TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
-- infinite-cage: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
-- infinite-cage: connected = true
example : PreconnectedSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.preconnectedSpace
-- infinite-cage: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_locallyConnectedSpace
-- infinite-cage: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_pathPreconnectedSpace
-- infinite-cage: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.sigmaCompactSpace
-- infinite-cage: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_totallyPathDisconnectedSpace
-- infinite-cage: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
-- integer-broom: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_biconnected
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
-- integer-broom: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) :=
    TopologyByExample.IntegerBroom.not_locallyConnectedSpace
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
-- interlocking-interval: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
-- interlocking-interval: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_biconnected
-- interlocking-interval: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.InterlockingInterval ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.interlockingInterval
-- interlocking-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.InterlockingInterval = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.interlockingInterval
-- interlocking-interval: countable = false
example : ¬(Countable TopologyByExample.InterlockingInterval) :=
    TopologyByExample.CardinalitySpaceCoverage.interlocking_not_countable
-- interlocking-interval: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_countablyCompactSpace
-- interlocking-interval: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instPreirreducibleSpace
-- interlocking-interval: limit-point-compact = true
example : ∀ s : Set TopologyByExample.InterlockingInterval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.InterlockingInterval.limitPointCompact
-- interlocking-interval: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.metacompactSpace
-- interlocking-interval: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.InterlockingInterval)) :=
    TopologyByExample.InterlockingInterval.not_not_isMeagre_univ
-- interlocking-interval: second-countable = true
example : SecondCountableTopology TopologyByExample.InterlockingInterval :=
    TopologyByExample.InterlockingInterval.instSecondCountableTopology
-- interlocking-interval: t0 = false
example : ¬(T0Space TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_t0Space
-- interlocking-interval: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) :=
    TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
-- irrational-slope: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_biconnected
-- irrational-slope: connected = true
example : PreconnectedSpace TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: countable = true
example : Countable TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: first-countable = true
example : FirstCountableTopology TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_hasIsolatedPoint
-- irrational-slope: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_locallyConnectedSpace
-- irrational-slope: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_semiregularSpace
-- irrational-slope: t2 = true
example : T2Space TopologyByExample.IrrationalSlope :=
    inferInstance
-- irrational-slope: urysohn = false
example : ¬(T25Space TopologyByExample.IrrationalSlope) :=
    TopologyByExample.IrrationalSlope.not_t25Space
-- irregular-lattice: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_pseudocompactSpace
-- irregular-lattice: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice :=
    TopologyByExample.IrregularLattice.instScatteredSpace
-- irregular-lattice: second-countable = true
example : SecondCountableTopology TopologyByExample.IrregularLattice :=
    inferInstance
-- irregular-lattice: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) :=
    TopologyByExample.IrregularLattice.not_semiregularSpace
-- irregular-lattice: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.IrregularLattice :=
    inferInstance
-- k-topology: baire = true
example : BaireSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.baireSpace
-- k-topology: connected = true
example : PreconnectedSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.preconnectedSpace
-- k-topology: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.functionallyHausdorffSpace
-- k-topology: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_locallyConnectedSpace
-- k-topology: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pathPreconnectedSpace
-- k-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pseudocompactSpace
-- k-topology: regular = false
example : ¬(RegularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_regularSpace
-- k-topology: second-countable = true
example : SecondCountableTopology TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSecondCountableTopology
-- k-topology: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_semiregularSpace
-- k-topology: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSigmaCompactSpace
-- k-topology: t2 = true
example : T2Space TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instT2Space
-- k-topology: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
-- k-topology: urysohn = true
example : T25Space TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instT25Space
-- katetov-subspace: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.KatetovSubspace.exists_closed_discrete_continuum_le_hyperfilter
-- katetov-subspace: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.extremallyDisconnected_hyperfilter
-- katetov-subspace: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_pseudocompactSpace_hyperfilter
-- katetov-subspace: scattered = true
example : TopologyByExample.ScatteredSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.scatteredSpace_hyperfilter
-- katetov-subspace: separable = true
example : TopologicalSpace.SeparableSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.separableSpace_hyperfilter
-- katetov-subspace: totally-separated = true
example : TotallySeparatedSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.totallySeparatedSpace_hyperfilter
-- katetov-subspace: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ))) :=
    TopologyByExample.KatetovSubspace.not_weaklyLocallyCompactSpace_hyperfilter
-- katetov-subspace: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    TopologyByExample.KatetovSubspace.zeroDimensionalSpace_hyperfilter
-- khalimsky-line: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.KhalimskyLine :=
    inferInstance
-- khalimsky-line: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) :=
    TopologyByExample.KhalimskyLine.not_biconnected
-- khalimsky-line: connected = true
example : PreconnectedSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.preconnectedSpace
-- khalimsky-line: countable = true
example : Countable TopologyByExample.KhalimskyLine :=
    inferInstance
-- khalimsky-line: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.KhalimskyLine.not_limitPointCompact
-- khalimsky-line: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
-- khalimsky-line: paracompact = true
example : ParacompactSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.paracompactSpace
-- khalimsky-line: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.scatteredSpace
-- khalimsky-line: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.semiregularSpace
-- kirch-space: connected = true
example : PreconnectedSpace TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: countable = true
example : Countable TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: first-countable = true
example : FirstCountableTopology TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_hasIsolatedPoint
-- kirch-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.KirchSpace :=
    TopologyByExample.KirchSpace.instLocallyConnectedSpace
-- kirch-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_semiregularSpace
-- kirch-space: t2 = true
example : T2Space TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: urysohn = false
example : ¬(T25Space TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_t25Space
-- knaster-kuratowski-fan: baire = true
example : BaireSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.baireSpace
-- knaster-kuratowski-fan: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
-- knaster-kuratowski-fan: connected = true
example : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
-- knaster-kuratowski-fan: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
-- knaster-kuratowski-fan: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
-- knaster-kuratowski-fan: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: second-countable = true
example : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
-- knaster-kuratowski-fan: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
-- left-ray-omega-one: arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.1
-- left-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.LeftRay ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.leftRay
-- left-ray-omega-one: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instCompletelyNormalSpace
-- left-ray-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instFirstCountableTopology
-- left-ray-omega-one: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.preirreducibleSpace
-- left-ray-omega-one: lindelof = false
example : ¬(LindelofSpace TopologyByExample.LeftRay) :=
    TopologyByExample.LeftRay.not_lindelofSpace
-- left-ray-omega-one: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LeftRay) :=
    TopologyByExample.OrdinalRayArcs.left.2
-- left-ray-omega-one: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instLocallyPathConnectedSpace
-- left-ray-omega-one: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instPathPreconnectedSpace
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
-- left-ray-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LeftRay :=
    TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
-- left-ray-omega-plus-one: finite = false
example : ¬(Finite (Topology.WithUpper ((WithTop ℕ)ᵒᵈ))) :=
    TopologyByExample.LeftRayOmegaPlusOne.not_finite
-- lexicographic-hilbert-cube: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum :=
    TopologyByExample.LexicographicHilbertCube.cardinality_continuum
-- lexicographic-hilbert-cube: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.completeLinearOrder
-- lexicographic-hilbert-cube: connected = true
example : PreconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
-- lexicographic-hilbert-cube: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
-- lexicographic-hilbert-cube: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
-- lexicographic-hilbert-cube: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
-- lexicographic-hilbert-cube: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube :=
    TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
-- lexicographic-integer-omega-one: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
-- lexicographic-integer-omega-one: baire = true
example : BaireSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instBaireSpace
-- lexicographic-integer-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_atMost
-- lexicographic-integer-omega-one: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) :=
    TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
-- lexicographic-integer-omega-one: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.LexicographicIntegerOmegaOne, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.LexicographicIntegerOmegaOne.closedDiscreteContinuum
-- lexicographic-integer-omega-one: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_extremallyDisconnected
-- lexicographic-integer-omega-one: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, letI := o; OrderTopology TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
-- lexicographic-integer-omega-one: paracompact = true
example : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
-- lexicographic-integer-omega-one: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
-- lexicographic-integer-omega-one: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_scattered
-- lexicographic-integer-omega-one: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
    TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
-- lexicographic-integer-omega-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.LexicographicIntegerOmegaOne :=
    TopologyByExample.LexicographicIntegerOmegaOne.instZeroDimensionalSpace
-- lexicographic-square: cardinality-c = true
example : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
-- lexicographic-square: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
-- lexicographic-square: connected = true
example : PreconnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
-- lexicographic-square: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicSquare.not_countableChainCondition
-- lexicographic-square: first-countable = true
example : FirstCountableTopology TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instFirstCountableTopology
-- lexicographic-square: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
-- lexicographic-square: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
-- lexicographic-square: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
-- line-uncountably-many-origins: cardinality-c = true
example : Cardinal.mk (TopologyByExample.LineWithOrigins ℝ) = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.lineContinuumOrigins
-- long-circle: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.arcConnectedSpace
-- long-circle: locally-connected = true
example : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.locallyConnectedSpace
-- long-circle: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_locallyPathConnectedSpace
-- long-circle: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_sequentialSpace
-- long-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongLine = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longLine
-- long-line: compact = false
example : ¬(CompactSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_compactSpace
-- long-line: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongLine.not_countableChainCondition
-- long-line: first-countable = true
example : FirstCountableTopology TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instFirstCountableTopology
-- long-line: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongLine, letI := o; OrderTopology TopologyByExample.LongLine :=
    TopologyByExample.LongLine.exists_linearOrder_orderTopology
-- long-line: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.locallyArcConnectedSpace
-- long-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instPathPreconnectedSpace
-- long-line: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) :=
    TopologyByExample.LongLine.not_perfectlyNormalSpace
-- long-line: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instSeqCompactSpace
-- long-line: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongLine :=
    TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
-- long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.longRay
-- long-ray: compact = false
example : ¬(CompactSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_compactSpace
-- long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongRay.not_countableChainCondition
-- long-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instFirstCountableTopology
-- long-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongRay, letI := o; OrderTopology TopologyByExample.LongRay :=
    TopologyByExample.LongRay.exists_linearOrder_orderTopology
-- long-ray: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.locallyArcConnectedSpace
-- long-ray: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instPathPreconnectedSpace
-- long-ray: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) :=
    TopologyByExample.LongRay.not_perfectlyNormalSpace
-- long-ray: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instSeqCompactSpace
-- long-ray: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongRay :=
    TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
-- metric-fan: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan :=
    TopologyByExample.MetricFan.instAlmostDiscreteSpace
-- metric-fan: countable = true
example : Countable TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan :=
    inferInstance
-- metric-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) :=
    TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
-- michael-line: baire = true
example : BaireSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instBaireSpace
-- michael-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.MichaelLine = Cardinal.continuum :=
    Cardinal.mk_real
-- michael-line: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instCompletelyNormalSpace
-- michael-line: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MichaelLine.not_countableExtent
-- michael-line: first-countable = true
example : FirstCountableTopology TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instFirstCountableTopology
-- michael-line: paracompact = true
example : ParacompactSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instParacompactSpace
-- michael-line: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_perfectlyNormalSpace
-- michael-line: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_scatteredSpace
-- michael-line: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instTotallySeparatedSpace
-- michael-line: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) :=
    TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
-- michael-line: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MichaelLine :=
    TopologyByExample.MichaelLine.instZeroDimensionalSpace
-- michael-line-times-irrationals: baire = true
example : BaireSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
    TopologyByExample.MichaelLineTimesIrrationals.baireSpace
-- michael-line-times-irrationals: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_countablyParacompactSpace
-- michael-line-times-irrationals: normal = false
example : ¬(NormalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace
-- modified-fort: cardinality-c = true
example : Cardinal.mk (TopologyByExample.ModifiedFort ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.sum_bool Cardinal.mk_real
-- modified-fort: compact = true
example : CompactSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.compactSpace
-- modified-fort: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.ModifiedFort ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ModifiedFort.not_countableChainCondition
-- modified-fort: extremally-disconnected = false
example : ¬(ExtremallyDisconnected (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_extremallyDisconnected
-- modified-fort: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_firstCountableTopology
-- modified-fort: frechet-urysohn = true
example : FrechetUrysohnSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.frechetUrysohnSpace
-- modified-fort: scattered = true
example : TopologyByExample.ScatteredSpace (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.scatteredSpace
-- modified-fort: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.ModifiedFort ℝ)) :=
    TopologyByExample.ModifiedFort.not_semiregularSpace
-- modified-fort: t1 = true
example : T1Space (TopologyByExample.ModifiedFort ℝ) :=
    TopologyByExample.ModifiedFort.t1Space
-- modified-telophase: baire = true
example : BaireSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.baireSpace
-- modified-telophase: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_biconnected
-- modified-telophase: compact = true
example : CompactSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.compactSpace
-- modified-telophase: connected = true
example : PreconnectedSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.preconnectedSpace
-- modified-telophase: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_locallyConnectedSpace
-- modified-telophase: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_pathPreconnectedSpace
-- modified-telophase: second-countable = true
example : SecondCountableTopology TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.secondCountableTopology
-- modified-telophase: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_semiregularSpace
-- modified-telophase: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_stronglyConnectedSpace
-- modified-telophase: t1 = true
example : T1Space TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.t1Space
-- modified-telophase: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_totallyPathDisconnectedSpace
-- mysior-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.MysiorPlane = Cardinal.continuum :=
    TopologyByExample.MysiorPlane.cardinality_continuum
-- mysior-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.MysiorPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.MysiorPlane.closedDiscreteContinuum
-- mysior-plane: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MysiorPlane), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MysiorPlane.not_countableChainCondition
-- mysior-plane: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_countablyParacompactSpace
-- mysior-plane: discrete = false
example : ¬(DiscreteTopology TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_discreteTopology
-- mysior-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.MysiorPlane :=
    TopologyByExample.MysiorPlane.hasIsolatedPoint
-- mysior-plane: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: normal = false
example : ¬(NormalSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_normalSpace
-- mysior-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_pseudocompactSpace
-- mysior-plane: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: t1 = true
example : T1Space TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-plane: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.MysiorPlane) :=
    TopologyByExample.MysiorPlane.not_weaklyLocallyCompactSpace
-- mysior-plane: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MysiorPlane :=
    inferInstance
-- mysior-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Mysior = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.mysior
-- mysior-space: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_completelyRegularSpace
-- mysior-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Mysior), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Mysior.not_countableChainCondition
-- mysior-space: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.Mysior, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Mysior.not_countableExtent
-- mysior-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_countablyParacompactSpace
-- mysior-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_firstCountableTopology
-- mysior-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_pseudocompactSpace
-- mysior-space: regular = true
example : RegularSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instRegularSpace
-- mysior-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instScatteredSpace
-- mysior-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_separableSpace
-- mysior-space: t1 = true
example : T1Space TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instT1Space
-- mysior-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.Mysior :=
    TopologyByExample.Mysior.instTotallySeparatedSpace
-- mysior-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) :=
    TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
-- nested-angles: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.isCompletelyMetrizableSpace
-- nested-angles: connected = true
example : PreconnectedSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.preconnectedSpace
-- nested-angles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_locallyConnectedSpace
-- nested-angles: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_pathPreconnectedSpace
-- nested-angles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.NestedAngles :=
    TopologyByExample.NestedAngles.sigmaCompactSpace
-- nested-angles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_totallyPathDisconnectedSpace
-- nested-angles: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.NestedAngles) :=
    TopologyByExample.NestedAngles.not_weaklyLocallyCompactSpace
-- nested-interval: countable = true
example : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
    by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
-- nested-interval-continuum: countable = false
example : ¬(Countable TopologyByExample.NestedIntervalContinuum.Space) :=
    TopologyByExample.NestedIntervalContinuum.not_countable
-- nested-rectangles: cardinality-c = true
example : Cardinal.mk TopologyByExample.NestedRectangles = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.nestedRectangles
-- nested-rectangles: compact = false
example : ¬(CompactSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_compactSpace
-- nested-rectangles: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace
-- nested-rectangles: connected = false
example : ¬(PreconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_preconnectedSpace
-- nested-rectangles: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_locallyConnectedSpace
-- nested-rectangles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.sigmaCompactSpace
-- nested-rectangles: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NestedRectangles) :=
    TopologyByExample.NestedRectangles.not_totallyPathDisconnectedSpace
-- nested-rectangles: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.NestedRectangles :=
    TopologyByExample.NestedRectangles.weaklyLocallyCompactSpace
-- niemytzki-plane: baire = true
example : BaireSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.baireSpace
-- niemytzki-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.niemytzki
-- niemytzki-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.Niemytzki.exists_closed_discrete_continuum_le
-- niemytzki-plane: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.completelyRegularSpace
-- niemytzki-plane: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.countablyMetacompactSpace
-- niemytzki-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.firstCountableTopology
-- niemytzki-plane: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.locallyArcConnectedSpace
-- niemytzki-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.pathPreconnectedSpace
-- niemytzki-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_pseudocompactSpace
-- niemytzki-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.separableSpace
-- niemytzki-plane: t2 = true
example : T2Space TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.t2Space
-- niemytzki-plane: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_weaklyLocallyCompactSpace
-- non-urysohn-space: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.NonUrysohn) :=
    TopologyByExample.NonUrysohn.not_countablyCompactSpace
-- non-urysohn-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instPseudocompactSpace
-- non-urysohn-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instScatteredSpace
-- non-urysohn-space: second-countable = true
example : SecondCountableTopology TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.NonUrysohn :=
    TopologyByExample.NonUrysohn.instSemiregularSpace
-- non-urysohn-space: t2 = true
example : T2Space TopologyByExample.NonUrysohn :=
    inferInstance
-- non-urysohn-space: urysohn = false
example : ¬(T25Space TopologyByExample.NonUrysohn) :=
    TopologyByExample.NonUrysohn.not_t25Space
-- odd-even: countable = true
example : Countable (ℕ × WithTopology Bool ⊤) :=
    inferInstance
-- omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOne_cardinalityAtMostTwoToContinuum
-- omega-one: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_compactSpace
-- omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOne.not_countableChainCondition
-- omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.instFirstCountableTopology
-- omega-one: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.OmegaOne, letI := o; OrderTopology TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
-- omega-one: omega-bounded = true
example : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) :=
    TopologyByExample.OmegaOne.omegaBounded
-- omega-one: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOne.not_perfectlyNormalSpace
-- omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.scatteredSpace
-- omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne :=
    TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
-- omega-one-plus-one: linearly-orderable = true
example : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), letI := o; OrderTopology (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePlusOne.linearlyOrderable
-- omega-one-plus-one: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
-- omega-one-plus-one-doubled-endpoint: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: compact = true
example : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
-- omega-one-plus-one-doubled-endpoint: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOneDoubledEndpoint), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countableChainCondition
-- omega-one-plus-one-doubled-endpoint: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_extremallyDisconnected
-- omega-one-plus-one-doubled-endpoint: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.scatteredSpace
-- omega-one-plus-one-doubled-endpoint: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiregularSpace
-- omega-one-plus-one-doubled-endpoint: sequential = false
example : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
-- omega-one-plus-one-doubled-endpoint: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.seqCompactSpace
-- omega-one-plus-one-doubled-endpoint: t1 = true
example : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
-- omega-one-plus-one-plus-reverse-omega: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.OmegaOnePlusOnePlusReverseOmega, letI := o; OrderTopology TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.exists_completeLinearOrder_orderTopology
-- omega-one-plus-one-plus-reverse-omega: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOnePlusReverseOmega), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_countableChainCondition
-- omega-one-plus-one-plus-reverse-omega: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.scatteredSpace
-- omega-one-plus-one-plus-reverse-omega: sequential = false
example : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_sequentialSpace
-- omega-one-power: cardinality-c = true
example : Cardinal.mk (ℕ → TopologyByExample.OmegaOne) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.omegaOne
-- omega-one-power: completely-normal = false
example : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePower.not_completelyNormalSpace
-- omega-one-power: normal = true
example : NormalSpace (ℕ → TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePower.instNormalSpace
-- omega-one-times-successor: normal = false
example : ¬(NormalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace
-- one-point-space: subsingleton = true
example : Subsingleton Unit :=
    inferInstance
-- opc-arens-fort: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.ArensFort)) :=
    TopologyByExample.OpcArensFort.not_semiregularSpace
-- opc-rationals: countable = true
example : Countable (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.countable
-- opc-rationals: first-countable = false
example : ¬(FirstCountableTopology (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_firstCountableTopology
-- opc-rationals: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_hasIsolatedPoint
-- opc-rationals: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_semiregularSpace
-- opc-rationals: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.stronglyConnectedSpace
-- opc-rationals-square: countable = true
example : Countable (OnePoint ℚ × OnePoint ℚ) :=
    inferInstance
-- opc-rationals-square: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationalsSquare.not_semiregularSpace
-- opc-sequential-fan: semiregular = true
example : TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.OpcSequentialFan.semiregularSpace
-- open-long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.openLongRay
-- open-long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenLongRay.not_countableChainCondition
-- open-long-ray: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_countablyCompactSpace
-- open-long-ray: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instCountablyParacompactSpace
-- open-long-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instFirstCountableTopology
-- open-long-ray: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) :=
    TopologyByExample.OpenLongRay.not_fullyT4Space
-- open-long-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.OpenLongRay, letI := o; OrderTopology TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
-- open-long-ray: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.locallyArcConnectedSpace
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
-- open-long-ray: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay :=
    TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
-- overlapping-interval: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.arcConnectedSpace
-- overlapping-interval: baire = true
example : BaireSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instBaireSpace
-- overlapping-interval: compact = true
example : CompactSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instCompactSpace
-- overlapping-interval: countable = false
example : ¬(Countable TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_countable
-- overlapping-interval: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instPreirreducibleSpace
-- overlapping-interval: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
-- overlapping-interval: r0 = false
example : ¬(R0Space TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_r0Space
-- overlapping-interval: second-countable = true
example : SecondCountableTopology TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instSecondCountableTopology
-- overlapping-interval: t0 = true
example : T0Space TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instT0Space
-- overlapping-interval: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
-- particular-point-uncountable: cardinality-c = true
example : Cardinal.mk (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- point-plus-indiscrete-pair: countable = true
example : Countable (Unit ⊕ WithTopology Bool ⊤) :=
    inferInstance
-- pointed-irrational-extension: baire = true
example : BaireSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.baireSpace
-- pointed-irrational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedIrrationalExtension.denseTrace
-- pointed-irrational-extension: connected = true
example : PreconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.preconnectedSpace
-- pointed-irrational-extension: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_countablyMetacompactSpace
-- pointed-irrational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_locallyConnectedSpace
-- pointed-irrational-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_pseudocompactSpace
-- pointed-irrational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.secondCountableTopology
-- pointed-irrational-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_semiregularSpace
-- pointed-irrational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_sigmaCompactSpace
-- pointed-irrational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.submetrizableSpace
-- pointed-irrational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.totallyPathDisconnectedSpace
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
-- pointed-rational-extension: first-countable = true
example : FirstCountableTopology TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.firstCountableTopology
-- pointed-rational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PointedRationalExtension) :=
    TopologyByExample.PointedRationalExtension.not_locallyConnectedSpace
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
-- pointed-rational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.submetrizableSpace
-- pointed-rational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedRationalExtension :=
    TopologyByExample.PointedRationalExtension.totallyPathDisconnectedSpace
-- poset-two-zeros: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_biconnected
-- poset-two-zeros: compact = true
example : CompactSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.compactSpace
-- poset-two-zeros: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) :=
    TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
-- poset-two-zeros: countable = true
example : Countable TopologyByExample.PosetTwoZeros :=
    inferInstance
-- poset-two-zeros: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.preirreducibleSpace
-- poset-two-zeros: normal = true
example : NormalSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.normalSpace
-- poset-two-zeros: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros :=
    TopologyByExample.PosetTwoZeros.scatteredSpace
-- post-office-metric: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
-- post-office-metric: cardinality-c = true
example : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- post-office-metric: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
-- post-office-metric: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric :=
    inferInstance
-- post-office-metric: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) :=
    TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
-- post-office-metric: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
-- prime-ideal-topology: baire = true
example : BaireSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.baireSpace
-- prime-ideal-topology: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_biconnected
-- prime-ideal-topology: compact = true
example : CompactSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: countable = true
example : Countable (PrimeSpectrum ℤ) :=
    TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
-- prime-ideal-topology: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_hasIsolatedPoint
-- prime-ideal-topology: hyperconnected = true
example : PreirreducibleSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: locally-path-connected = true
example : LocallyPathConnectedSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
-- prime-ideal-topology: normal = false
example : ¬(NormalSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_normalSpace
-- prime-ideal-topology: r0 = false
example : ¬(R0Space (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_r0Space
-- prime-ideal-topology: second-countable = true
example : SecondCountableTopology (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.secondCountableTopology
-- prime-ideal-topology: t0 = true
example : T0Space (PrimeSpectrum ℤ) :=
    inferInstance
-- pseudocircle: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_biconnected
-- pseudocircle: connected = true
example : PreconnectedSpace TopologyByExample.Pseudocircle :=
    TopologyByExample.Pseudocircle.preconnectedSpace
-- pseudocircle: finite = true
example : Finite TopologyByExample.Pseudocircle :=
    inferInstance
-- pseudocircle: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_preirreducibleSpace
-- pseudocircle: normal = false
example : ¬(NormalSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_normalSpace
-- pseudocircle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Pseudocircle) :=
    TopologyByExample.Pseudocircle.not_semiregularSpace
-- pseudocircle: t0 = true
example : T0Space TopologyByExample.Pseudocircle :=
    inferInstance
-- punctured-knaster-kuratowski-fan: baire = true
example : BaireSpace TopologyByExample.PuncturedKnasterKuratowskiFan :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.baireSpace
-- punctured-knaster-kuratowski-fan: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedKnasterKuratowskiFan) :=
    TopologyByExample.PuncturedKnasterKuratowskiFan.not_isCompletelyMetrizableSpace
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
-- radial-interval: baire = true
example : BaireSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialInterval = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-interval: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
-- radial-interval: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.RadialInterval) :=
    TopologyByExample.RadialInterval.not_firstCountableTopology
-- radial-interval: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval :=
    TopologyByExample.RadialInterval.locallyArcConnectedSpace
-- radial-interval: paracompact = true
example : ParacompactSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.RadialInterval :=
    inferInstance
-- radial-interval: t1 = true
example : T1Space TopologyByExample.RadialInterval :=
    inferInstance
-- radial-metric: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- radial-metric: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
-- radial-metric: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialMetric :=
    TopologyByExample.RadialMetric.locallyArcConnectedSpace
-- radial-metric: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric :=
    inferInstance
-- radial-metric: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) :=
    TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
-- radial-plane: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.ArcExampleCoverage.radialPlane_arc
-- radial-plane: baire = true
example : BaireSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.baireSpace
-- radial-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.RadialPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- radial-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
-- radial-plane: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_frechetUrysohnSpace
-- radial-plane: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.locallyArcConnectedSpace
-- radial-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_pseudocompactSpace
-- radial-plane: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) :=
    TopologyByExample.RadialPlane.not_semiregularSpace
-- radial-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.separableSpace
-- radial-plane: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane :=
    TopologyByExample.RadialPlane.submetrizableSpace
-- rational-extension-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.RationalExtensionPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- rational-extension-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RationalExtensionPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalExtensionPlane.exists_closed_discrete_continuum_le
-- rational-extension-plane: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.countablyMetacompactSpace
-- rational-extension-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.firstCountableTopology
-- rational-extension-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_pseudocompactSpace
-- rational-extension-plane: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.scatteredSpace
-- rational-extension-plane: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_semiregularSpace
-- rational-extension-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.separableSpace
-- rational-extension-plane: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.submetrizableSpace
-- rational-extension-plane: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_totallySeparatedSpace
-- rational-sequence-compactification: first-countable = false
example : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
    TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
-- rational-sequence-compactification: sequentially-compact = true
example : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
-- rational-sequence-topology: cardinality-c = true
example : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.rationalSequence
-- rational-sequence-topology: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
-- rational-sequence-topology: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.countablyMetacompactSpace
-- rational-sequence-topology: first-countable = true
example : FirstCountableTopology TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instFirstCountableTopology
-- rational-sequence-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.not_pseudocompactSpace
-- rational-sequence-topology: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.scatteredSpace
-- rational-sequence-topology: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instSeparableSpace
-- rational-sequence-topology: t2 = true
example : T2Space TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instT2Space
-- rational-sequence-topology: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.RationalSequence :=
    TopologyByExample.RationalSequence.instTotallySeparatedSpace
-- rational-sequence-topology: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence :=
    inferInstance
-- rational-tangent-disc: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
-- rational-tangent-disc: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc :=
    TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
-- rational-tangent-disc: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RationalTangentDisc :=
    inferInstance
-- rational-tangent-disc: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) :=
    TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
-- rationals: countable = true
example : Countable ℚ :=
    inferInstance
-- rationals: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint ℚ) :=
    TopologyByExample.Rationals.not_hasIsolatedPoint
-- rationals: metrizable = true
example : TopologicalSpace.MetrizableSpace ℚ :=
    inferInstance
-- rationals: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace ℚ) :=
    TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
-- rationals-power: cardinality-c = true
example : Cardinal.mk (ℕ → ℚ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.rationals
-- real-line: arc-connected = true
example : TopologyByExample.ArcConnectedSpace ℝ :=
    TopologyByExample.arcConnectedSpace_of_real_vector_space
-- real-line: compact = false
example : ¬(CompactSpace ℝ) :=
    TopologyByExample.RealLine.not_compactSpace
-- real-line: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace ℝ :=
    TopologyByExample.RealLine.isCompletelyMetrizableSpace
-- real-line: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace ℝ :=
    TopologyByExample.locallyArcConnectedSpace_of_normedSpace
-- real-line: locally-path-connected = true
example : LocallyPathConnectedSpace ℝ :=
    TopologyByExample.RealLine.locallyPathConnectedSpace
-- real-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace ℝ :=
    TopologyByExample.RealLine.pathPreconnectedSpace
-- real-line: sigma-locally-compact = true
example : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ :=
    TopologyByExample.RealLine.sigmaLocallyCompact
-- real-projective-plane: compact = true
example : CompactSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.compactSpace
-- real-projective-plane: finite = false
example : ¬(Finite TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.RealProjectivePlane.not_finite
-- real-projective-plane: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
-- real-projective-plane: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.metrizableSpace
-- real-projective-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
-- reals-cocountable-point: baire = true
example : BaireSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.baireSpace
-- reals-cocountable-point: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_biconnected
-- reals-cocountable-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.RealsCocountablePoint = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option Cardinal.mk_real
-- reals-cocountable-point: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_countablyParacompactSpace
-- reals-cocountable-point: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_preirreducibleSpace
-- reals-cocountable-point: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.locallyConnectedSpace
-- reals-cocountable-point: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.metacompactSpace
-- reals-cocountable-point: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_pathPreconnectedSpace
-- reals-cocountable-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_semiregularSpace
-- reals-cocountable-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.separableSpace
-- reals-cocountable-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_sequentialSpace
-- reals-cocountable-point: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.sigmaCompactSpace
-- reals-cocountable-point: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.stronglyConnectedSpace
-- reals-cocountable-point: t1 = true
example : T1Space TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.t1Space
-- reals-cocountable-point: t2 = false
example : ¬(T2Space TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_t2Space
-- reals-cocountable-point: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_totallyPathDisconnectedSpace
-- reals-cocountable-point: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_weaklyLocallyCompactSpace
-- right-order-bounded-real: countable = true
example : Countable (Topology.WithUpper (WithTop ℕ)) :=
    TopologyByExample.CardinalitySpaceCoverage.rightOrderBounded_countable
-- right-order-omega-one: arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.right.1
-- right-order-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.rightOrderOmegaOne
-- right-order-omega-one: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.right.2
-- right-order-omega-plus-one-plus-reverse-omega: countable = true
example : Countable (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_countable
-- right-order-rational-unit-interval: countable = true
example : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
    TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
-- right-order-reals: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) :=
    TopologyByExample.RightRayArcs.arc
-- right-order-reals: cardinality-c = true
example : Cardinal.mk (Topology.WithUpper ℝ) = Cardinal.continuum :=
    Cardinal.mk_real
-- right-order-reals: countable = false
example : ¬(Countable (Topology.WithUpper ℝ)) :=
    TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
-- right-order-reals: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) :=
    TopologyByExample.RightRayArcs.local_arc
-- right-order-reals-times-discrete-reals: limit-point-compact = true
example : ∀ s : Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.limitPointCompact
-- right-order-reverse-well-ordered: biconnected = true
example : TopologyByExample.BiconnectedSpace (Topology.WithUpper (Fin 3)) :=
    TopologyByExample.three_point_chain_biconnected
-- right-order-reverse-well-ordered: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper (Fin 3))) :=
    TopologyByExample.three_point_chain_not_hasDispersionPoint
-- right-order-unit-interval: arc-connected = true
example : TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.RealRayArcs.arcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
-- right-order-unit-interval: cardinality-c = true
example : Cardinal.mk (Topology.WithUpper (Icc (0 : ℝ) 1)) = Cardinal.continuum :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_cardinality
-- right-order-unit-interval: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.RealRayArcs.locallyArcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
-- scott-arens-square: countable = true
example : Countable TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_functionallyHausdorffSpace
-- scott-arens-square: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_hasIsolatedPoint
-- scott-arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_pseudocompactSpace
-- scott-arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instSemiregularSpace
-- scott-arens-square: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: urysohn = true
example : T25Space TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instT25Space
-- sequential-fan: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instAlmostDiscreteSpace
-- sequential-fan: countable = true
example : Countable TopologyByExample.SequentialFan :=
    inferInstance
-- sequential-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.SequentialFan) :=
    TopologyByExample.SequentialFan.not_firstCountableTopology
-- sequential-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instFrechetUrysohnSpace
-- sequential-fan: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instZeroDimensionalSpace
-- sierpinski-space: completely-normal = true
example : CompletelyNormalSpace Prop :=
    inferInstance
-- sierpinski-space: finite = true
example : Finite Prop :=
    inferInstance
-- sierpinski-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint Prop :=
    TopologyByExample.DispersionExamples.sierpinski_dispersion
-- sierpinski-space: hyperconnected = true
example : PreirreducibleSpace Prop :=
    TopologyByExample.Sierpinski.preirreducibleSpace
-- sierpinski-space: locally-path-connected = true
example : LocallyPathConnectedSpace Prop :=
    TopologyByExample.Sierpinski.locallyPathConnectedSpace
-- sierpinski-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace Prop :=
    TopologyByExample.Sierpinski.pathPreconnectedSpace
-- sierpinski-space: t0 = true
example : T0Space Prop :=
    inferInstance
-- sierpinski-space: t1 = false
example : ¬(T1Space Prop) :=
    TopologyByExample.Sierpinski.not_t1Space
-- sierpinski-square: completely-normal = false
example : ¬(CompletelyNormalSpace (Prop × Prop)) :=
    TopologyByExample.SierpinskiSquare.not_completelyNormalSpace
-- simplified-arens-square: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_pseudocompactSpace
-- simplified-arens-square: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ
-- simplified-arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.SimplifiedArensSquare :=
    TopologyByExample.SimplifiedArensSquare.instSemiregularSpace
-- simplified-arens-square: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: t2 = true
example : T2Space TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: urysohn = false
example : ¬(T25Space TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_t25Space
-- single-ultrafilter: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.almostDiscreteSpace_hyperfilter
-- single-ultrafilter: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.anticompactSpace_hyperfilter
-- single-ultrafilter: countable = true
example : Countable (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    inferInstance
-- single-ultrafilter: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.extremallyDisconnected_hyperfilter
-- single-ultrafilter: totally-separated = true
example : TotallySeparatedSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.totallySeparatedSpace_hyperfilter
-- single-ultrafilter: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter
-- sorgenfrey-line: baire = true
example : BaireSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.baireSpace
-- sorgenfrey-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.SorgenfreyLine = Cardinal.continuum :=
    Cardinal.mk_real
-- sorgenfrey-line: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instCompletelyNormalSpace
-- sorgenfrey-line: first-countable = true
example : FirstCountableTopology TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instFirstCountableTopology
-- sorgenfrey-line: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instHereditarilyLindelofSpace
-- sorgenfrey-line: lindelof = true
example : LindelofSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instLindelofSpace
-- sorgenfrey-line: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_secondCountableTopology
-- sorgenfrey-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instSeparableSpace
-- sorgenfrey-line: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
-- sorgenfrey-line: t2 = true
example : T2Space TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instT2Space
-- sorgenfrey-line: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine :=
    TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
-- sorgenfrey-plane: baire = true
example : BaireSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.baireSpace_prod
-- sorgenfrey-plane: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SorgenfreyLine.exists_closed_discrete_continuum_le_prod
-- sorgenfrey-plane: normal = false
example : ¬(NormalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_normalSpace_prod
-- sphere: compact = true
example : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.compactSpace
-- sphere: finite = false
example : ¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
    TopologyByExample.Sphere.not_finite
-- sphere: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.locallyArcConnectedSpace
-- sphere: metrizable = true
example : TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.metrizableSpace
-- sphere: path-connected = true
example : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.pathPreconnectedSpace
-- stone-cech-naturals: compact = true
example : CompactSpace (Ultrafilter ℕ) :=
    inferInstance
-- stone-cech-naturals: completely-normal = false
example : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
-- stone-cech-naturals: extremally-disconnected = true
example : ExtremallyDisconnected (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.extremallyDisconnected
-- stone-cech-naturals: scattered = false
example : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_scatteredSpace
-- stone-cech-naturals: separable = true
example : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.separableSpace
-- stone-cech-naturals: sequentially-compact = false
example : ¬(SeqCompactSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_seqCompactSpace
-- stone-cech-naturals: t2 = true
example : T2Space (Ultrafilter ℕ) :=
    inferInstance
-- strong-parallel-line: baire = true
example : BaireSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.baireSpace
-- strong-parallel-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.StrongParallelLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.strongParallelLine
-- strong-parallel-line: first-countable = true
example : FirstCountableTopology TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.firstCountableTopology
-- strong-parallel-line: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_hasIsolatedPoint
-- strong-parallel-line: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.hereditarilyLindelofSpace
-- strong-parallel-line: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.metacompactSpace
-- strong-parallel-line: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.pseudocompactSpace
-- strong-parallel-line: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_secondCountableTopology
-- strong-parallel-line: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_semiregularSpace
-- strong-parallel-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.separableSpace
-- strong-parallel-line: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_sigmaCompactSpace
-- strong-parallel-line: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.totallySeparatedSpace
-- strong-ultrafilter: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.StrongUltrafilter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.StrongUltrafilter.exists_closed_discrete_continuum_le
-- strong-ultrafilter: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.countablyMetacompactSpace
-- strong-ultrafilter: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.extremallyDisconnected
-- strong-ultrafilter: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.pseudocompactSpace
-- strong-ultrafilter: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.scatteredSpace
-- strong-ultrafilter: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongUltrafilter) :=
    TopologyByExample.StrongUltrafilter.not_semiregularSpace
-- strong-ultrafilter: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.separableSpace
-- strong-ultrafilter: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StrongUltrafilter :=
    TopologyByExample.StrongUltrafilter.totallySeparatedSpace
-- telophase: arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_arcConnectedSpace
-- telophase: baire = true
example : BaireSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.baireSpace
-- telophase: compact = true
example : CompactSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.compactSpace
-- telophase: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.locallyArcConnectedSpace
-- telophase: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase :=
    TopologyByExample.Telophase.pathPreconnectedSpace
-- telophase: second-countable = true
example : SecondCountableTopology TopologyByExample.Telophase :=
    TopologyByExample.Telophase.secondCountableTopology
-- telophase: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_semiregularSpace
-- telophase: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) :=
    TopologyByExample.Telophase.not_stronglyConnectedSpace
-- telophase: t1 = true
example : T1Space TopologyByExample.Telophase :=
    TopologyByExample.Telophase.t1Space
-- thomas-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.ThomasPlank = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.thomasPlank
-- thomas-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ThomasPlank.not_countableChainCondition
-- thomas-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_countablyParacompactSpace
-- thomas-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_firstCountableTopology
-- thomas-plank: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.frechetUrysohnSpace
-- thomas-plank: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.metacompactSpace
-- thomas-plank: normal = false
example : ¬(NormalSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_normalSpace
-- thomas-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_pseudocompactSpace
-- thomas-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.scatteredSpace
-- thomas-plank: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.totallySeparatedSpace
-- thomas-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
-- topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
-- topologists-sine-curve: connected = true
example : PreconnectedSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.preconnectedSpace
-- topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
-- topologists-sine-curve: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
-- topologists-sine-curve: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
-- topologists-sine-curve: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
-- topologists-sine-curve: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
-- two-indiscrete-pairs: countable = true
example : Countable (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) :=
    inferInstance
-- two-limit-lattice: compact = true
example : CompactSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.compactSpace
-- two-limit-lattice: normal = false
example : ¬(NormalSpace TopologyByExample.TwoLimitLattice) :=
    TopologyByExample.TwoLimitLattice.not_normalSpace
-- two-limit-lattice: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.scatteredSpace
-- two-limit-lattice: second-countable = true
example : SecondCountableTopology TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.secondCountableTopology
-- two-limit-lattice: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.semiregularSpace
-- two-limit-lattice: t1 = true
example : T1Space TopologyByExample.TwoLimitLattice :=
    TopologyByExample.TwoLimitLattice.t1Space
-- two-limit-sequence: compact = true
example : CompactSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instCompactSpace
-- two-limit-sequence: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
-- two-limit-sequence: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instScatteredSpace
-- two-limit-sequence: second-countable = true
example : SecondCountableTopology TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.secondCountableTopology
-- two-limit-sequence: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_semiregularSpace
-- two-limit-sequence: t1 = true
example : T1Space TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instT1Space
-- two-limit-sequence: t2 = false
example : ¬(T2Space TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_t2Space
-- two-limit-sequence: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
-- tychonoff-plank: completely-normal = false
example : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.TychonoffPlank.not_completelyNormalSpace
-- unit-interval: arc-connected = true
example : TopologyByExample.ArcConnectedSpace unitInterval :=
    TopologyByExample.arcConnectedSpace_unitInterval
-- unit-interval: compact = true
example : CompactSpace unitInterval :=
    TopologyByExample.UnitInterval.compactSpace
-- unit-interval: finite = false
example : ¬(Finite unitInterval) :=
    @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
-- unit-interval: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace unitInterval :=
    TopologyByExample.locallyArcConnectedSpace_unitInterval
-- unit-interval: metrizable = true
example : TopologicalSpace.MetrizableSpace unitInterval :=
    TopologyByExample.UnitInterval.metrizableSpace
-- vaughan-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.VaughanSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- vaughan-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.VaughanSpace.not_countableChainCondition
-- vaughan-space: first-countable = true
example : FirstCountableTopology TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instFirstCountableTopology
-- vaughan-space: normal = false
example : ¬(NormalSpace TopologyByExample.VaughanSpace) :=
    TopologyByExample.VaughanSpace.not_normalSpace
-- vaughan-space: omega-bounded = true
example : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) :=
    fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
-- vaughan-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instScatteredSpace
-- vaughan-space: t0 = true
example : T0Space TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instT0Space
-- vaughan-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
-- vaughan-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instZeroDimensionalSpace
-- warsaw-circle: compact = true
example : CompactSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.instCompactSpace
-- warsaw-circle: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
-- warsaw-circle: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.WarsawCircle.not_locallyConnectedSpace
-- warsaw-circle: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.pathPreconnectedSpace
-- wheel-detached-spokes: connected = true
example : PreconnectedSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.preconnectedSpace
-- wheel-detached-spokes: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace
-- wheel-detached-spokes: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.WheelDetachedSpokes :=
    inferInstance
-- wheel-detached-spokes: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace
-- wheel-detached-spokes: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.WheelDetachedSpokes)) :=
    TopologyByExample.WheelDetachedSpokes.not_not_isMeagre_univ
-- wheel-detached-spokes: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.WheelDetachedSpokes :=
    TopologyByExample.WheelDetachedSpokes.sigmaCompactSpace
-- wheel-detached-spokes: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WheelDetachedSpokes) :=
    TopologyByExample.WheelDetachedSpokes.not_totallyPathDisconnectedSpace
-- wheel-without-hub: arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: cardinality-c = true
example : Cardinal.mk TopologyByExample.WheelWithoutHub = Cardinal.continuum :=
    TopologyByExample.WheelWithoutHub.cardinality_continuum
-- wheel-without-hub: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.WheelWithoutHub, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.WheelWithoutHub.exists_closed_discrete_continuum_le
-- wheel-without-hub: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: locally-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_weaklyLocallyCompactSpace

/-! ## Cases of independent values with status `lean`: each axiom statement implies the value -/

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
-- Case 1 of cofinite-left-ray-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of cofinite-left-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of deleted-dieudonne-plank/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 1 of deleted-dieudonne-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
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
-- Case 1 of dieudonne-plank-aleph-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) :=
    TopologyByExample.DieudonnePlankCardinality.continuum_of_ch
-- Case 2 of dieudonne-plank-aleph-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum)) :=
    TopologyByExample.DieudonnePlankCardinality.not_continuum_of_not_ch
-- Case 1 of dieudonne-plank-aleph-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum)) :=
    TopologyByExample.DieudonnePlankCardinality.not_less_of_ch
-- Case 2 of dieudonne-plank-aleph-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) :=
    TopologyByExample.DieudonnePlankCardinality.less_of_not_ch
-- Case 1 of discrete-ordinal-limit-successors/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_continuum_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_continuum_of_not_ch
-- Case 1 of discrete-ordinal-limit-successors/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_less_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_less_of_not_ch
-- Case 1 of fortissimo-aleph-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum) :=
    TopologyByExample.FortissimoCardinalities.alephOne_continuum_of_ch
-- Case 2 of fortissimo-aleph-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum)) :=
    TopologyByExample.FortissimoCardinalities.alephOne_not_continuum_of_not_ch
-- Case 1 of fortissimo-aleph-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum)) :=
    TopologyByExample.FortissimoCardinalities.alephOne_not_less_of_ch
-- Case 2 of fortissimo-aleph-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) :=
    TopologyByExample.FortissimoCardinalities.alephOne_less_of_not_ch
-- Case 1 of fortissimo-aleph-two/cardinality-c: continuum-aleph-two → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 2) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_continuum
-- Case 2 of fortissimo-aleph-two/cardinality-c: ~continuum-aleph-two → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 2)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_not_continuum
-- Case 1 of fortissimo-aleph-two/cardinality-less-than-c: continuum-above-aleph-two → cardinality-less-than-c = true
example : ((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) < Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_less
-- Case 2 of fortissimo-aleph-two/cardinality-less-than-c: ~continuum-above-aleph-two → cardinality-less-than-c = false
example : (¬((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) < Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_not_less
-- Case 1 of fortissimo-sierpinski/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of fortissimo-sierpinski/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 2 of fortissimo-sierpinski/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FortissimoSierpinski < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Case 1 of franklin-rajagopalan-initial/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 1 of franklin-rajagopalan-initial/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 1 of franklin-rajagopalan-initial/countably-compact: tower-number-aleph-one → countably-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.countablyCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/countably-compact: ~tower-number-aleph-one → countably-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-initial/limit-point-compact: tower-number-aleph-one → limit-point-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FranklinRajagopalanInitial.limitPointCompact_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/limit-point-compact: ~tower-number-aleph-one → limit-point-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.FranklinRajagopalanInitial.not_limitPointCompact_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-initial/pseudocompact: tower-number-aleph-one → pseudocompact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.pseudocompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/pseudocompact: ~tower-number-aleph-one → pseudocompact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_pseudocompactSpace_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-initial/sequentially-compact: tower-number-aleph-one → sequentially-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.seqCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/sequentially-compact: ~tower-number-aleph-one → sequentially-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_seqCompactSpace_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-power/first-countable: tower-number-aleph-one → first-countable = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-power/first-countable: ~tower-number-aleph-one → first-countable = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))) :=
    TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-space/first-countable: tower-number-aleph-one → first-countable = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/first-countable: ~tower-number-aleph-one → first-countable = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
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
-- Case 1 of lexicographic-integer-omega-one/cardinality-c: continuum-power-aleph-one → cardinality-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_continuum
-- Case 2 of lexicographic-integer-omega-one/cardinality-c: ~continuum-power-aleph-one → cardinality-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.lexicographic_not_continuum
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
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 1 of right-order-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 2 of right-order-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 1 of right-order-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 2 of right-order-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 1 of vaughan-space/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 1 of vaughan-space/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan

/-! ## Results about spaces with status `lean`: each declaration exists and uses only the standard axioms -/

-- Result alexandroff-plank/not-separated: The corner cannot be separated from the bottom edge
noncomputable example := @TopologyByExample.AlexandroffPlank.not_separated
assert_standard_axioms TopologyByExample.AlexandroffPlank.not_separated
-- Result alexandroff-plank/pseudocompact-not-countably-compact: Pseudocompact but not countably compact
noncomputable example := @TopologyByExample.AlexandroffPlank.pseudocompactSpace_and_not_countablyCompactSpace
assert_standard_axioms TopologyByExample.AlexandroffPlank.pseudocompactSpace_and_not_countablyCompactSpace
-- Result alexandroff-square/arcs: The vertical lines are arcs
noncomputable example := @TopologyByExample.AlexandroffSquare.isClosedEmbedding_vertical
assert_standard_axioms TopologyByExample.AlexandroffSquare.isClosedEmbedding_vertical
-- Result alexandroff-square/diagonal-arc: The diagonal is an arc
noncomputable example := @TopologyByExample.AlexandroffSquare.isClosedEmbedding_diagonal
assert_standard_axioms TopologyByExample.AlexandroffSquare.isClosedEmbedding_diagonal
-- Result alexandroff-square/horizontal-convergence: Horizontal lines converge to the diagonal
noncomputable example := @TopologyByExample.AlexandroffSquare.tendsto_horizontal
assert_standard_axioms TopologyByExample.AlexandroffSquare.tendsto_horizontal
-- Result altered-long-ray/not-regular-at-infinity: Not regular at the added point
noncomputable example := @TopologyByExample.AlteredLongRay.not_regular_at_infty
assert_standard_axioms TopologyByExample.AlteredLongRay.not_regular_at_infty
-- Result arens-fort-space/sets-containing-p-closed: Every set containing $p$ is closed
noncomputable example := @TopologyByExample.ArensFort.isClosed_of_basePoint_mem
assert_standard_axioms TopologyByExample.ArensFort.isClosed_of_basePoint_mem
-- Result arens-fort-space/no-sequence-converges-to-p: No sequence of other points converges to $p$
noncomputable example := @TopologyByExample.ArensFort.not_tendsto_basePoint
assert_standard_axioms TopologyByExample.ArensFort.not_tendsto_basePoint
-- Result arens-fort-space/normal: The space is normal
noncomputable example := @TopologyByExample.ArensFort.instNormalSpace
assert_standard_axioms TopologyByExample.ArensFort.instNormalSpace
-- Result arens-square/closures-meet: Two rational points whose neighbourhoods have meeting closures
noncomputable example := @TopologyByExample.ArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.ArensSquare.closure_inter_closure_nonempty
-- Result arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ArensSquare.eq_of_continuous
-- Result baire-metric-c/baire-metric: The Baire metric induces the topology
noncomputable example := @TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
assert_standard_axioms TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
-- Result baire-metric-c/ultrametric: The Baire metric is an ultrametric
noncomputable example := @TopologyByExample.BaireMetricC.baireDist_le_max
assert_standard_axioms TopologyByExample.BaireMetricC.baireDist_le_max
-- Result baire-space/integer-power: $\mathbb{Z}^{\mathbb{Z}}$ is homeomorphic to $\mathbb{N}^{\mathbb{N}}$
noncomputable example := @TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
assert_standard_axioms TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
-- Result butterfly-space/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.Butterfly.continuous_toPlane
assert_standard_axioms TopologyByExample.Butterfly.continuous_toPlane
-- Result butterfly-space/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.Butterfly.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.Butterfly.isOpenEmbedding_ofUpper
-- Result butterfly-space/axis-real-line: The axis is a closed copy of the real line
noncomputable example := @TopologyByExample.Butterfly.isClosedEmbedding_axisPt
assert_standard_axioms TopologyByExample.Butterfly.isClosedEmbedding_axisPt
-- Result butterfly-space/bow-ties-path-connected: The bow-ties are path connected
noncomputable example := @TopologyByExample.Butterfly.isPathConnected_insert_wings
assert_standard_axioms TopologyByExample.Butterfly.isPathConnected_insert_wings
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
-- Result circle-two-origins/neighbourhoods-of-origins-meet: Neighbourhoods of the two origins meet
noncomputable example := @TopologyByExample.CircleTwoOrigins.inter_nonempty_of_mem_nhds
assert_standard_axioms TopologyByExample.CircleTwoOrigins.inter_nonempty_of_mem_nhds
-- Result circle-two-origins/one-point-compactification: The one-point compactification of the line with two origins
noncomputable example := @TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint
assert_standard_axioms TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint
-- Result closed-half-plane/homeomorphic-to-half-plane: Homeomorphic to a closed half-plane
noncomputable example := @TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
assert_standard_axioms TopologyByExample.ClosedHalfPlane.isClosed_and_nonempty_homeomorph
-- Result closed-infinite-broom/one-segment: A connected set off the vertical axis lies on one segment
noncomputable example := @TopologyByExample.Broom.slope_eq_of_isPreconnected
assert_standard_axioms TopologyByExample.Broom.slope_eq_of_isPreconnected
-- Result closed-long-ray/long-ray-with-top: The space is the long ray with a greatest point added
noncomputable example := @TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
assert_standard_axioms TopologyByExample.ClosedLongRay.exists_homeomorph_withTop
-- Result closed-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.closedRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.closedRay
-- Result closed-topologists-sine-curve/closure-of-the-graph: The closed sine curve is the closure of the graph
noncomputable example := @TopologyByExample.SineCurves.closure_graph
assert_standard_axioms TopologyByExample.SineCurves.closure_graph
-- Result closed-topologists-sine-curve/path-components: The path components are the graph and the segment
noncomputable example := @TopologyByExample.ClosedTopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.ClosedTopologistsSineCurve.joined_iff
-- Result cofinite-left-ray-omega-one/infinite-ordinals-inseparable: No two infinite ordinals have disjoint neighbourhoods
noncomputable example := @TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
assert_standard_axioms TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
-- Result cofinite-left-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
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
-- Result compact-complement/closed-sets: The closed sets
noncomputable example := @TopologyByExample.CompactComplement.isClosed_iff
assert_standard_axioms TopologyByExample.CompactComplement.isClosed_iff
-- Result compact-complement/sequences-tending-to-infinity: Sequences that go off to infinity converge to every point
noncomputable example := @TopologyByExample.CompactComplement.tendsto_atTop_nhds_of_tendsto_cocompact
assert_standard_axioms TopologyByExample.CompactComplement.tendsto_atTop_nhds_of_tendsto_cocompact
-- Result compact-complement/open-sets-path-connected: Every nonempty open set is path connected
noncomputable example := @TopologyByExample.CompactComplement.isPathConnected_of_isOpen
assert_standard_axioms TopologyByExample.CompactComplement.isPathConnected_of_isOpen
-- Result concentric-circles/neighbourhoods: Neighbourhoods
noncomputable example := @TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
-- Result concentric-circles/inner-circle: The inner circle
noncomputable example := @TopologyByExample.AlexandroffDuplicate.continuous_inner
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.continuous_inner
-- Result cone-lexicographic-square/apex-path-connected-neighbourhoods: The apex has a neighbourhood base of path connected sets
noncomputable example := @TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
-- Result cone-lexicographic-square/paths-avoiding-apex: Paths avoiding the apex keep their first coordinate
noncomputable example := @TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
assert_standard_axioms TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
-- Result converging-sequence-non-hausdorff/neighbourhoods-of-infinity: The copies of $Y$ converge to $\infty$
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
-- Result converging-sequence-non-hausdorff/not-homeomorphic-to-opc-sequential-fan: Not homeomorphic to the one-point compactification of the sequential fan
noncomputable example := @TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
assert_standard_axioms TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan
-- Result countable-bouquet-of-circles/not-earring: Not homeomorphic to the Hawaiian earring
noncomputable example := @TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
assert_standard_axioms TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
-- Result countable-complement-extension/open-sets: The open sets are the sets $U \setminus C$
noncomputable example := @TopologyByExample.CountableComplementExtension.isOpen_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isOpen_iff
-- Result countable-complement-extension/meagre-sets: The meagre sets are the Euclidean meagre sets
noncomputable example := @TopologyByExample.CountableComplementExtension.isMeagre_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isMeagre_iff
-- Result countable-sum-sierpinski/integers: The topology on $\mathbb{N}$ of the pairs $\{2k, 2k + 1\}$
noncomputable example := @TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology
-- Result deleted-diameter/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.DeletedDiameter.continuous_toPlane
assert_standard_axioms TopologyByExample.DeletedDiameter.continuous_toPlane
-- Result deleted-diameter/non-horizontal-lines: Lines that are not horizontal are continuous
noncomputable example := @TopologyByExample.DeletedDiameter.continuous_line
assert_standard_axioms TopologyByExample.DeletedDiameter.continuous_line
-- Result deleted-diameter/horizontal-lines-closed-discrete: Every horizontal line is closed, discrete and of cardinality continuum
noncomputable example := @TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine
assert_standard_axioms TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine
-- Result deleted-dieudonne-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.deletedDieudonne
assert_standard_axioms TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Result deleted-integer/deleted-integer-presentation: The deleted integer presentation
noncomputable example := @TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
assert_standard_axioms TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
-- Result deleted-radius/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.DeletedRadius.continuous_toPlane
assert_standard_axioms TopologyByExample.DeletedRadius.continuous_toPlane
-- Result deleted-radius/non-horizontal-lines: Lines that are not horizontal are continuous
noncomputable example := @TopologyByExample.DeletedRadius.continuous_line
assert_standard_axioms TopologyByExample.DeletedRadius.continuous_line
-- Result deleted-radius/compact-empty-interior: Compact sets have empty interior
noncomputable example := @TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact
assert_standard_axioms TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact
-- Result deleted-sequence-of-intervals/euclidean-away-from-zero: Away from $0$ the topology agrees with the Euclidean topology
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm
-- Result deleted-sequence-of-intervals/regular-open-neighbourhoods-of-zero: The sets $(-\delta, \delta) \setminus A$ are regular open
noncomputable example := @TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
assert_standard_axioms TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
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
-- Result dieudonne-plank/deleted-plank-not-normal: The plank without its corner is an open subspace that is not normal
noncomputable example := @TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
-- Result dieudonne-plank-aleph-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
assert_standard_axioms TopologyByExample.DieudonnePlankCardinality.alephOne_cardinality
-- Result discrete-ordinal-limit-successors/cardinality: Cardinality of the ordinal subspace
noncomputable example := @TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
assert_standard_axioms TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
-- Result discrete-rational-extension/closed-embedding: A closed embedding into $\mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$
noncomputable example := @TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
assert_standard_axioms TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
-- Result divisor-topology/closure-of-point: The closure of a point is the set of its multiples
noncomputable example := @TopologyByExample.DivisorTopology.closure_singleton
assert_standard_axioms TopologyByExample.DivisorTopology.closure_singleton
-- Result divisor-topology/isolated-points: The isolated points are the primes
noncomputable example := @TopologyByExample.DivisorTopology.isOpen_singleton_iff
assert_standard_axioms TopologyByExample.DivisorTopology.isOpen_singleton_iff
-- Result double-arrow/projection: The projection onto the unit interval
noncomputable example := @TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
assert_standard_axioms TopologyByExample.DoubleArrow.continuous_surjective_proj_and_fibres
-- Result double-origin-plane/closures-of-neighbourhoods-meet: The closures of neighbourhoods of the two origins meet
noncomputable example := @TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
-- Result either-or/interval-description: The either–or topology on $[-1, 1]$
noncomputable example := @TopologyByExample.nonempty_homeomorph_eitherOrTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_eitherOrTopology
-- Result everywhere-doubled-line/locally-homeomorphic-to-the-line: Every point has a neighbourhood homeomorphic to the line
noncomputable example := @TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
assert_standard_axioms TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
-- Result fortissimo-aleph-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephOne_cardinal
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephOne_cardinal
-- Result fortissimo-aleph-two/cardinality: Cardinality
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
-- Result fortissimo-aleph-two/continuum-cardinality: When the cardinality is continuum
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_continuum_iff
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_continuum_iff
-- Result fortissimo-aleph-two/less-than-continuum: When the cardinality is less than continuum
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_less_iff
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_less_iff
-- Result fortissimo-sierpinski/gluing: Gluing the fortissimo space and Sierpiński space
noncomputable example := @TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff
assert_standard_axioms TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff
-- Result fortissimo-sierpinski/no-sequence-converges-to-p: No sequence of points of $\omega_1$ converges to $p$
noncomputable example := @TopologyByExample.FortissimoSierpinski.not_tendsto_p
assert_standard_axioms TopologyByExample.FortissimoSierpinski.not_tendsto_p
-- Result fortissimo-sierpinski/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.fortissimoSierpinski
-- Result franklin-rajagopalan-initial/open-in-whole-space: The initial part is open in the Franklin–Rajagopalan space
noncomputable example := @TopologyByExample.FranklinRajagopalan.isOpen_initialSet
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isOpen_initialSet
-- Result franklin-rajagopalan-initial/indices-closed-copy-of-omega-one: The indices form a closed copy of $\omega_1$
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
-- Result franklin-rajagopalan-initial/equals-whole-space-iff: The initial part is the whole space exactly when $\mathfrak{t} = \aleph_1$
noncomputable example := @TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
assert_standard_axioms TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
-- Result franklin-rajagopalan-initial/pseudo-intersection: If $\mathfrak{t} \ne \aleph_1$, an infinite set of natural numbers meets each $C_\alpha$, $\alpha < \omega_1$, in a finite set
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_infinite_forall_finite_inter_cotower
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_infinite_forall_finite_inter_cotower
-- Result franklin-rajagopalan-initial/disjoint-closed-sets-one-bounded: Of two disjoint closed sets, one has bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.exists_forall_le_of_disjoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.exists_forall_le_of_disjoint
-- Result franklin-rajagopalan-initial/countable-sets-of-indices-compact-closure: Every countable set of indices has compact closure
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.isCompact_closure_image_indexPoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.isCompact_closure_image_indexPoint
-- Result franklin-rajagopalan-initial/complete-normality-bound: If the space is completely normal, then $2^{\aleph_1} \le \mathfrak{c}$
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
-- Result franklin-rajagopalan-initial/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Result franklin-rajagopalan-plank/compactification-not-first-countable: The one-point compactification of the Franklin–Rajagopalan space is not first countable
noncomputable example := @TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint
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
-- Result franklin-rajagopalan-space/naturals-open-dense-discrete: The natural numbers are open, dense and discrete
noncomputable example := @TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
-- Result franklin-rajagopalan-space/basic-sets-compact-clopen: The basic sets are compact, open and closed
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
-- Result franklin-rajagopalan-space/locally-compact: Locally compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
assert_standard_axioms TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
-- Result franklin-rajagopalan-space/indices-closed-copy-of-ordinal: The indices form a closed copy of the ordinal
noncomputable example := @TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
-- Result franklin-rajagopalan-space/countable-sets-of-indices-compact-closure: Countable sets of indices have compact closure
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
-- Result franklin-rajagopalan-space/closed-sets-bounded-indices-compact: Closed sets with bounded indices are compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
-- Result franklin-rajagopalan-space/disjoint-closed-sets-one-bounded: Of two disjoint closed sets, one has bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
-- Result franklin-rajagopalan-space/successor-indices-discrete: The successor indices form a discrete subspace
noncomputable example := @TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
assert_standard_axioms TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
-- Result franklin-rajagopalan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
assert_standard_axioms TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Result franklin-rajagopalan-space/complete-normality-bound: If the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$
noncomputable example := @TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
assert_standard_axioms TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
-- Result franklin-rajagopalan-space/compact-sets-bounded-indices: Compact sets have bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
-- Result golomb-space/multiples-in-closure: The closure of a progression contains the multiples of its modulus
noncomputable example := @TopologyByExample.GolombSpace.mem_closure_prog_of_dvd
assert_standard_axioms TopologyByExample.GolombSpace.mem_closure_prog_of_dvd
-- Result golomb-space/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.GolombSpace.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.GolombSpace.closure_inter_closure_nonempty
-- Result golomb-space/regular-open-progressions: Basic progressions whose modulus is not $2$ modulo $4$ are regular open
noncomputable example := @TopologyByExample.GolombSpace.isRegularOpen_prog
assert_standard_axioms TopologyByExample.GolombSpace.isRegularOpen_prog
-- Result golomb-space/odd-connected-sets: Every connected set of odd numbers has at most one point
noncomputable example := @TopologyByExample.GolombSpace.subsingleton_of_isPreconnected
assert_standard_axioms TopologyByExample.GolombSpace.subsingleton_of_isPreconnected
-- Result golomb-space/sets-meeting-all-progressions: A set meeting every residue class is connected
noncomputable example := @TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
assert_standard_axioms TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
-- Result half-disc/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.HalfDisc.continuous_toPlane
assert_standard_axioms TopologyByExample.HalfDisc.continuous_toPlane
-- Result half-disc/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper
-- Result half-disc/axis-closed-discrete: The axis is closed, discrete, of cardinality continuum
noncomputable example := @TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis
assert_standard_axioms TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis
-- Result half-open-interval/homeomorphic-to-half-line: Homeomorphic to the half-line $[0, \infty)$
noncomputable example := @TopologyByExample.HalfOpenInterval.nonempty_homeomorph_Ici
assert_standard_axioms TopologyByExample.HalfOpenInterval.nonempty_homeomorph_Ici
-- Result half-open-interval/one-point-compactification: The one-point compactification is $[0, 1]$
noncomputable example := @TopologyByExample.HalfOpenInterval.nonempty_onePoint_homeomorph_Icc
assert_standard_axioms TopologyByExample.HalfOpenInterval.nonempty_onePoint_homeomorph_Icc
-- Result half-open-interval/not-homeomorphic: Not homeomorphic to the real line or to $[0, 1]$
noncomputable example := @TopologyByExample.HalfOpenInterval.not_homeomorphic
assert_standard_axioms TopologyByExample.HalfOpenInterval.not_homeomorphic
-- Result hawaiian-earring/circles-converge: The circles converge to the origin
noncomputable example := @TopologyByExample.Earring.eventually_circle_subset
assert_standard_axioms TopologyByExample.Earring.eventually_circle_subset
-- Result hawaiian-earring/inversion: Inversion straightens the circles
noncomputable example := @TopologyByExample.Earring.inversion_fst
assert_standard_axioms TopologyByExample.Earring.inversion_fst
-- Result hilbert-cube/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.HilbertCube.exists_isEmbedding
assert_standard_axioms TopologyByExample.HilbertCube.exists_isEmbedding
-- Result hilbert-cube/image-of-cantor-set: A continuous image of the Cantor set
noncomputable example := @TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
assert_standard_axioms TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
-- Result indiscrete-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.closure_eq
-- Result indiscrete-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
-- Result indiscrete-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.closure_eq
-- Result indiscrete-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.IndiscreteRationalExtension.isRegularOpen_preimage_iff
-- Result infinite-broom/closure: The closure of the infinite broom is the closed infinite broom
noncomputable example := @TopologyByExample.Broom.closure_infiniteBroom
assert_standard_axioms TopologyByExample.Broom.closure_infiniteBroom
-- Result infinite-cage/pieces: The pieces $D_n$ are pairwise disjoint, compact and path connected
noncomputable example := @TopologyByExample.InfiniteCage.pieces_spec
assert_standard_axioms TopologyByExample.InfiniteCage.pieces_spec
-- Result infinite-cage/g-delta: The infinite cage is a $G_\delta$ subset of space
noncomputable example := @TopologyByExample.InfiniteCage.isGδ_cage
assert_standard_axioms TopologyByExample.InfiniteCage.isGδ_cage
-- Result infinite-cage/no-compact-neighbourhood: The end $(0, 5/2, 0)$ of $B_1$ has no compact neighbourhood
noncomputable example := @TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner
assert_standard_axioms TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner
-- Result interlocking-interval/open-sets-contain-initial-intervals: Every nonempty open set contains an interval $(0, \tfrac1m)$
noncomputable example := @TopologyByExample.InterlockingInterval.exists_Ioo_subset
assert_standard_axioms TopologyByExample.InterlockingInterval.exists_Ioo_subset
-- Result interlocking-interval/smallest-neighbourhoods: The smallest neighbourhood of a point of $(n, n + 1)$ is $S_n$
noncomputable example := @TopologyByExample.InterlockingInterval.nhds_eq_principal_S
assert_standard_axioms TopologyByExample.InterlockingInterval.nhds_eq_principal_S
-- Result interlocking-interval/indistinguishable-points: The points of each interval $(n, n + 1)$ are indistinguishable
noncomputable example := @TopologyByExample.InterlockingInterval.inseparable_of_mem_Ioo
assert_standard_axioms TopologyByExample.InterlockingInterval.inseparable_of_mem_Ioo
-- Result irrational-slope/closure-of-neighbourhoods: The closure of a basic neighbourhood contains strips
noncomputable example := @TopologyByExample.IrrationalSlope.mem_closure_nhd
assert_standard_axioms TopologyByExample.IrrationalSlope.mem_closure_nhd
-- Result irrational-slope/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty
-- Result irrational-slope/projections-in-an-interval: Points with both projections in an open interval form a connected set
noncomputable example := @TopologyByExample.IrrationalSlope.isPreconnected_overInterval
assert_standard_axioms TopologyByExample.IrrationalSlope.isPreconnected_overInterval
-- Result k-topology/zero-and-k-not-separated: The point $0$ and the set $K$ cannot be separated
noncomputable example := @TopologyByExample.KTopology.not_disjoint_nhdsSet_kSet_nhds_zero
assert_standard_axioms TopologyByExample.KTopology.not_disjoint_nhdsSet_kSet_nhds_zero
-- Result k-topology/euclidean-away-from-zero: Away from $0$ the K-topology agrees with the Euclidean topology
noncomputable example := @TopologyByExample.KTopology.continuousAt_toReal_symm
assert_standard_axioms TopologyByExample.KTopology.continuousAt_toReal_symm
-- Result k-topology/compact-sets-avoiding-zero: Euclidean compact sets not containing $0$ are compact
noncomputable example := @TopologyByExample.KTopology.isCompact_image_toReal_symm
assert_standard_axioms TopologyByExample.KTopology.isCompact_image_toReal_symm
-- Result katetov-subspace/points-over-reals: The point $p_r$ lies over $r$
noncomputable example := @TopologyByExample.KatetovSubspace.setOf_mem_point
assert_standard_axioms TopologyByExample.KatetovSubspace.setOf_mem_point
-- Result katetov-subspace/free-points: The points $p_r$ are free
noncomputable example := @TopologyByExample.KatetovSubspace.point_le_cofinite
assert_standard_axioms TopologyByExample.KatetovSubspace.point_le_cofinite
-- Result katetov-subspace/almost-disjoint-points: The set $E_r$ belongs to $p_t$ only for $t = r$
noncomputable example := @TopologyByExample.KatetovSubspace.range_code_mem_point_iff
assert_standard_axioms TopologyByExample.KatetovSubspace.range_code_mem_point_iff
-- Result khalimsky-line/cut-points: Every point is a cut point
noncomputable example := @TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton
assert_standard_axioms TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton
-- Result kirch-space/prime-subbase: The progressions modulo primes generate the topology
noncomputable example := @TopologyByExample.KirchSpace.topology_eq_generateFrom
assert_standard_axioms TopologyByExample.KirchSpace.topology_eq_generateFrom
-- Result kirch-space/multiples-in-closure: The closure of a progression contains the multiples of its modulus
noncomputable example := @TopologyByExample.KirchSpace.mem_closure_prog_of_dvd
assert_standard_axioms TopologyByExample.KirchSpace.mem_closure_prog_of_dvd
-- Result kirch-space/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.KirchSpace.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.KirchSpace.closure_inter_closure_nonempty
-- Result kirch-space/progressions-connected: Every progression with a squarefree modulus is connected
noncomputable example := @TopologyByExample.KirchSpace.isPreconnected_prog
assert_standard_axioms TopologyByExample.KirchSpace.isPreconnected_prog
-- Result knaster-kuratowski-fan/endpoints: The endpoints of the deleted intervals
noncomputable example := @TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
assert_standard_axioms TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
-- Result knaster-kuratowski-fan/dispersion-point: The apex is a dispersion point
noncomputable example := @TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
assert_standard_axioms TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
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
-- Result lexicographic-integer-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_eq
-- Result lexicographic-integer-omega-one/continuum-cardinality: When the cardinality is continuum
noncomputable example := @TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
assert_standard_axioms TopologyByExample.LexicographicIntegerOmegaOne.cardinality_continuum_iff
-- Result lexicographic-square/joined-iff-same-first-coordinate: Paths stay in vertical segments
noncomputable example := @TopologyByExample.LexicographicSquare.joined_iff
assert_standard_axioms TopologyByExample.LexicographicSquare.joined_iff
-- Result long-circle/closed-long-ray-quotient: The closed long ray with its end points identified
noncomputable example := @TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
assert_standard_axioms TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
-- Result long-line/conditionally-complete: Bounded sets have least upper bounds
noncomputable example := @TopologyByExample.LongLine.exists_isLUB
assert_standard_axioms TopologyByExample.LongLine.exists_isLUB
-- Result long-line/countable-dense-subsets: Closed intervals have countable dense subsets
noncomputable example := @TopologyByExample.LongLine.exists_countable_dense
assert_standard_axioms TopologyByExample.LongLine.exists_countable_dense
-- Result long-line/closed-intervals-arcs: Closed intervals are copies of $[0, 1]$
noncomputable example := @TopologyByExample.LongLine.nonempty_homeomorph_Icc
assert_standard_axioms TopologyByExample.LongLine.nonempty_homeomorph_Icc
-- Result long-line/countable-sets-bounded: Countable sets are bounded on both sides
noncomputable example := @TopologyByExample.LongLine.bddAbove_bddBelow_of_countable
assert_standard_axioms TopologyByExample.LongLine.bddAbove_bddBelow_of_countable
-- Result long-line/open-long-ray-open: The points above $0$ form an open copy of the open long ray
noncomputable example := @TopologyByExample.LongLine.isOpenEmbedding_ofOpenLongRay
assert_standard_axioms TopologyByExample.LongLine.isOpenEmbedding_ofOpenLongRay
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
-- Result metric-fan/open-sets: The neighbourhoods of the vertex
noncomputable example := @TopologyByExample.MetricFan.isOpen_iff
assert_standard_axioms TopologyByExample.MetricFan.isOpen_iff
-- Result metric-fan/compact-sets: Compact subsets are the closed sets meeting each spine finitely
noncomputable example := @TopologyByExample.MetricFan.isCompact_iff
assert_standard_axioms TopologyByExample.MetricFan.isCompact_iff
-- Result michael-line/hereditarily-paracompact: Every subspace is paracompact
noncomputable example := @TopologyByExample.MichaelLine.paracompactSpace_subtype
assert_standard_axioms TopologyByExample.MichaelLine.paracompactSpace_subtype
-- Result michael-line/rationals-closed-not-g-delta: The rationals are closed but not a $G_\delta$ set
noncomputable example := @TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
assert_standard_axioms TopologyByExample.MichaelLine.isClosed_rationals_and_not_isGδ
-- Result michael-line-times-irrationals/engel-series: An Engel series on the Baire space
noncomputable example := @TopologyByExample.MichaelLineTimesIrrationals.engel_spec
assert_standard_axioms TopologyByExample.MichaelLineTimesIrrationals.engel_spec
-- Result michael-line-times-irrationals/baire-category-lemma: A Baire category lemma
noncomputable example := @TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure
assert_standard_axioms TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure
-- Result modified-fort/injective-sequences-converge: Injective sequences converge to both new points
noncomputable example := @TopologyByExample.ModifiedFort.tendsto_infty_of_injective
assert_standard_axioms TopologyByExample.ModifiedFort.tendsto_infty_of_injective
-- Result modified-fort/no-disjoint-neighbourhoods: The new points have no disjoint neighbourhoods
noncomputable example := @TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem
assert_standard_axioms TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem
-- Result modified-fort/fort-subspace: Leaving out one new point gives the Fort space
noncomputable example := @TopologyByExample.ModifiedFort.exists_homeomorph_onePoint
assert_standard_axioms TopologyByExample.ModifiedFort.exists_homeomorph_onePoint
-- Result modified-telophase/closures-of-neighbourhoods: Closures of neighbourhoods of $\infty_E$
noncomputable example := @TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
assert_standard_axioms TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
-- Result mysior-plane/closures-on-the-axis: Closures of open sets on the horizontal axis
noncomputable example := @TopologyByExample.MysiorPlane.eventually_axis_mem_closure
assert_standard_axioms TopologyByExample.MysiorPlane.eventually_axis_mem_closure
-- Result mysior-space/mysior-lemma: Values on the base line propagate to $\infty$
noncomputable example := @TopologyByExample.Mysior.apply_infty_mem_of_infinite
assert_standard_axioms TopologyByExample.Mysior.apply_infty_mem_of_infinite
-- Result mysior-space/functions-constant-on-base-line: Continuous real functions are constant on the base line off a countable set
noncomputable example := @TopologyByExample.Mysior.countable_setOf_apply_ne
assert_standard_axioms TopologyByExample.Mysior.countable_setOf_apply_ne
-- Result mysior-space/clopen-sets-containing-infinity: A clopen set containing $\infty$ contains all but countably many points of the base line
noncomputable example := @TopologyByExample.Mysior.countable_setOf_mk_notMem_of_isClopen
assert_standard_axioms TopologyByExample.Mysior.countable_setOf_mk_notMem_of_isClopen
-- Result mysior-space/wedges-compact: Every wedge is compact
noncomputable example := @TopologyByExample.Mysior.isCompact_wedge
assert_standard_axioms TopologyByExample.Mysior.isCompact_wedge
-- Result nested-angles/apex-no-compact-neighbourhood: The vertex of the angles has no compact neighbourhood
noncomputable example := @TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
assert_standard_axioms TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex
-- Result nested-angles/g-delta: The nested angles form a $G_\delta$ subset of the plane
noncomputable example := @TopologyByExample.NestedAngles.isGδ_nestedAngles
assert_standard_axioms TopologyByExample.NestedAngles.isGδ_nestedAngles
-- Result nested-interval/interval-description: The nested interval topology on $(0, 1)$
noncomputable example := @TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
-- Result nested-interval-continuum/interval-description: The interval presentation
noncomputable example := @TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
assert_standard_axioms TopologyByExample.NestedIntervalContinuum.intervalHomeomorph
-- Result nested-rectangles/closed: The nested rectangles form a closed subset of the plane
noncomputable example := @TopologyByExample.NestedRectangles.isClosed_nestedRectangles
assert_standard_axioms TopologyByExample.NestedRectangles.isClosed_nestedRectangles
-- Result niemytzki-plane/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.Niemytzki.continuous_toPlane
assert_standard_axioms TopologyByExample.Niemytzki.continuous_toPlane
-- Result niemytzki-plane/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.Niemytzki.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.Niemytzki.isOpenEmbedding_ofUpper
-- Result niemytzki-plane/axis-closed-discrete: The axis is closed, discrete, of cardinality continuum
noncomputable example := @TopologyByExample.Niemytzki.isClosed_discreteTopology_mk_axis
assert_standard_axioms TopologyByExample.Niemytzki.isClosed_discreteTopology_mk_axis
-- Result non-urysohn-space/pole-closures-meet: The closures of neighbourhoods of the two poles meet
noncomputable example := @TopologyByExample.NonUrysohn.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.NonUrysohn.closure_inter_closure_nonempty
-- Result non-urysohn-space/maps-to-urysohn-identify-poles: Continuous maps to Urysohn spaces identify the poles
noncomputable example := @TopologyByExample.NonUrysohn.eq_of_continuous
assert_standard_axioms TopologyByExample.NonUrysohn.eq_of_continuous
-- Result non-urysohn-space/neighbourhoods-meet-finitely-many-c: Every point has a neighbourhood containing only finitely many points $c_n$
noncomputable example := @TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem
assert_standard_axioms TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem
-- Result non-urysohn-space/ordered-presentation: An ordered-column presentation
noncomputable example := @TopologyByExample.MinimalHausdorff.homeomorph
assert_standard_axioms TopologyByExample.MinimalHausdorff.homeomorph
-- Result non-urysohn-space/minimal-hausdorff: Minimality of the Hausdorff topology
noncomputable example := @TopologyByExample.NonUrysohn.minimal_hausdorff
assert_standard_axioms TopologyByExample.NonUrysohn.minimal_hausdorff
-- Result odd-even/pairs: The partition topology of the pairs $\{2k, 2k + 1\}$
noncomputable example := @TopologyByExample.nonempty_homeomorph_oddEvenTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_oddEvenTopology
-- Result odd-even/deleted-integer: The deleted integer topology
noncomputable example := @TopologyByExample.nonempty_homeomorph_deletedIntegerTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_deletedIntegerTopology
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
-- Result omega-one-plus-one/ordinal-space: The space is the ordinal space $\omega_1 + 1$
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic
-- Result omega-one-plus-one/extension: Continuous maps on $\omega_1$ into compact Hausdorff spaces extend
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_continuous_extension
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_continuous_extension
-- Result omega-one-plus-one/stone-cech: The space is the Stone–Čech compactification of $\omega_1$
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech
-- Result omega-one-plus-one-doubled-endpoint/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Result omega-one-plus-one-plus-reverse-omega/limit-from-above: $\omega_1$ is a sequential limit without a countable neighbourhood base
noncomputable example := @TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
assert_standard_axioms TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
-- Result omega-one-plus-one-plus-reverse-omega/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.reverseOmega
assert_standard_axioms TopologyByExample.OrdinalCardinalities.reverseOmega
-- Result omega-one-power/closures-in-compactification-meet: Disjoint closed sets have disjoint closures in $(\omega_1 + 1)^{\mathbb{N}}$
noncomputable example := @TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
assert_standard_axioms TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
-- Result opc-arens-fort/compact-sets-finite: Compact subsets of the Arens–Fort space are finite
noncomputable example := @TopologyByExample.ArensFort.finite_of_isCompact
assert_standard_axioms TopologyByExample.ArensFort.finite_of_isCompact
-- Result opc-arens-fort/regular-open-sets-contain-p: Regular open sets containing $\infty$ contain $p$
noncomputable example := @TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
assert_standard_axioms TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
-- Result opc-rationals/neighbourhoods-of-infinity-dense: Every neighbourhood of $\infty$ is dense
noncomputable example := @TopologyByExample.OpcRationals.dense_of_mem_nhds_infty
assert_standard_axioms TopologyByExample.OpcRationals.dense_of_mem_nhds_infty
-- Result opc-rationals/continuous-maps-constant: Continuous maps to Hausdorff spaces are constant
noncomputable example := @TopologyByExample.OpcRationals.apply_eq_apply
assert_standard_axioms TopologyByExample.OpcRationals.apply_eq_apply
-- Result opc-rationals/dispersion-point: The point $\infty$ is a dispersion point
noncomputable example := @TopologyByExample.OpcRationals.dispersion_point
assert_standard_axioms TopologyByExample.OpcRationals.dispersion_point
-- Result opc-sequential-fan/metric-fan: It is also the one-point compactification of the metric fan
noncomputable example := @TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
assert_standard_axioms TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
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
-- Result overlapping-interval/open-sets-star-shaped: Open sets are star-shaped about $0$
noncomputable example := @TopologyByExample.OverlappingInterval.scale_mem
assert_standard_axioms TopologyByExample.OverlappingInterval.scale_mem
-- Result overlapping-interval/nonempty-open-sets-contain-zero: Every nonempty open set contains $0$
noncomputable example := @TopologyByExample.OverlappingInterval.zero_mem_of_isOpen
assert_standard_axioms TopologyByExample.OverlappingInterval.zero_mem_of_isOpen
-- Result overlapping-interval/coarser-than-euclidean: The topology is coarser than the Euclidean topology
noncomputable example := @TopologyByExample.OverlappingInterval.continuous_ofIcc
assert_standard_axioms TopologyByExample.OverlappingInterval.continuous_ofIcc
-- Result plane/punctured-plane-path-connected: The plane minus a point is path connected
noncomputable example := @TopologyByExample.Plane.isPathConnected_compl_singleton
assert_standard_axioms TopologyByExample.Plane.isPathConnected_compl_singleton
-- Result plane/not-homeomorphic-to-line: Not homeomorphic to the real line
noncomputable example := @TopologyByExample.Plane.isEmpty_homeomorph_real
assert_standard_axioms TopologyByExample.Plane.isEmpty_homeomorph_real
-- Result plane/homeomorphic-to-complex-plane: Homeomorphic to the complex plane
noncomputable example := @TopologyByExample.Plane.nonempty_homeomorph_complex
assert_standard_axioms TopologyByExample.Plane.nonempty_homeomorph_complex
-- Result point-plus-indiscrete-pair/kolmogorov-quotient: The Kolmogorov quotient is discrete
noncomputable example := @TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
assert_standard_axioms TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
-- Result pointed-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.closure_eq
-- Result pointed-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
-- Result pointed-rational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedRationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedRationalExtension.closure_eq
-- Result pointed-rational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedRationalExtension.isRegularOpen_preimage_iff
-- Result pseudocircle/quotient-of-circle: A quotient of the circle
noncomputable example := @TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
assert_standard_axioms TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
-- Result punctured-knaster-kuratowski-fan/quasi-components: Open and closed sets contain whole segments
noncomputable example := @TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
assert_standard_axioms TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff
-- Result radial-interval/wedge: The radial interval topology is the wedge of the lines through the origin
noncomputable example := @TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
assert_standard_axioms TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
-- Result radial-metric/lines-euclidean: Each line through the origin carries the Euclidean metric
noncomputable example := @TopologyByExample.RadialMetric.isometry_line
assert_standard_axioms TopologyByExample.RadialMetric.isometry_line
-- Result radial-plane/lines-continuous: Every line is continuous
noncomputable example := @TopologyByExample.RadialPlane.continuous_line
assert_standard_axioms TopologyByExample.RadialPlane.continuous_line
-- Result radial-plane/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.RadialPlane.continuous_toPlane
assert_standard_axioms TopologyByExample.RadialPlane.continuous_toPlane
-- Result radial-plane/finite-on-lines-closed-discrete: A set meeting every line in finitely many points is closed and discrete
noncomputable example := @TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line
assert_standard_axioms TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line
-- Result radial-plane/circle-closed-discrete: The unit circle is closed, discrete, of cardinality at least continuum
noncomputable example := @TopologyByExample.RadialPlane.isClosed_isDiscrete_mk_circle
assert_standard_axioms TopologyByExample.RadialPlane.isClosed_isDiscrete_mk_circle
-- Result rational-extension-plane/closure-of-rational-points: The closure of the rational points of a set
noncomputable example := @TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
assert_standard_axioms TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
-- Result rational-sequence-topology/finer-than-euclidean: Finer than the Euclidean topology
noncomputable example := @TopologyByExample.RationalSequence.continuous_toReal
assert_standard_axioms TopologyByExample.RationalSequence.continuous_toReal
-- Result rational-sequence-topology/basic-neighbourhoods-compact: Basic neighbourhoods are compact
noncomputable example := @TopologyByExample.RationalSequence.isCompact_basicNhd
assert_standard_axioms TopologyByExample.RationalSequence.isCompact_basicNhd
-- Result rational-sequence-topology/locally-compact: Locally compact
noncomputable example := @TopologyByExample.RationalSequence.instLocallyCompactSpace
assert_standard_axioms TopologyByExample.RationalSequence.instLocallyCompactSpace
-- Result rational-sequence-topology/basic-neighbourhoods-clopen: Basic neighbourhoods are open and closed
noncomputable example := @TopologyByExample.RationalSequence.isClopen_basicNhd
assert_standard_axioms TopologyByExample.RationalSequence.isClopen_basicNhd
-- Result rational-sequence-topology/irrationals-closed-discrete: The irrationals form a closed discrete set of cardinality $\mathfrak{c}$
noncomputable example := @TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals
assert_standard_axioms TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals
-- Result rational-sequence-topology/compact-sets-finitely-many-irrationals: Compact sets contain finitely many irrationals
noncomputable example := @TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact
assert_standard_axioms TopologyByExample.RationalSequence.finite_inter_irrationals_of_isCompact
-- Result rational-sequence-topology/compact-sets-covered-by-basic-neighbourhoods: Compact sets lie in finitely many basic neighbourhoods
noncomputable example := @TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact
assert_standard_axioms TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact
-- Result rational-tangent-disc/dense-subspace: A dense subspace of the Niemytzki plane
noncomputable example := @TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
assert_standard_axioms TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val
-- Result rationals/compact-sets-have-empty-interior: Compact sets have empty interior
noncomputable example := @Rat.interior_compact_eq_empty
assert_standard_axioms Rat.interior_compact_eq_empty
-- Result rationals-power/homeomorphic-to-square: Homeomorphic to its square
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod
-- Result real-line/connected-subsets: The connected subsets are the intervals
noncomputable example := @TopologyByExample.RealLine.isPreconnected_iff_ordConnected
assert_standard_axioms TopologyByExample.RealLine.isPreconnected_iff_ordConnected
-- Result real-line/uncountable: The real line is uncountable
noncomputable example := @TopologyByExample.RealLine.not_countable
assert_standard_axioms TopologyByExample.RealLine.not_countable
-- Result real-line/contractible: The real line is contractible
noncomputable example := @TopologyByExample.RealLine.contractibleSpace
assert_standard_axioms TopologyByExample.RealLine.contractibleSpace
-- Result real-power/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.RealPower.exists_isEmbedding
assert_standard_axioms TopologyByExample.RealPower.exists_isEmbedding
-- Result real-projective-plane/sphere-quotient: The quotient of the sphere by antipodal points
noncomputable example := @TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
assert_standard_axioms TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
-- Result reals-cocountable-point/neighbourhoods-of-infinity-dense: Every neighbourhood of $\infty$ is dense
noncomputable example := @TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
-- Result reals-cocountable-point/no-sequence-converges-to-infinity: No sequence of reals converges to $\infty$
noncomputable example := @TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
-- Result right-order-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.rightOrder
assert_standard_axioms TopologyByExample.OrdinalCardinalities.rightOrder
-- Result scott-arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ScottArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ScottArensSquare.eq_of_continuous
-- Result sequential-fan/compact-sets: Compact subsets meet finitely many spines
noncomputable example := @TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
assert_standard_axioms TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
-- Result sierpinski-space/classifies-open-sets: Continuous maps to Sierpiński space are open sets
noncomputable example := @continuous_Prop
assert_standard_axioms continuous_Prop
-- Result sierpinski-square/diamond-poset: The Alexandrov topology of the diamond
noncomputable example := @TopologyByExample.SierpinskiSquare.isUpperSet
assert_standard_axioms TopologyByExample.SierpinskiSquare.isUpperSet
-- Result simplified-arens-square/corner-closures-meet: The closures of neighbourhoods of the two corners meet
noncomputable example := @TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
-- Result simplified-arens-square/maps-to-urysohn-identify-corners: Continuous maps to Urysohn spaces identify the corners
noncomputable example := @TopologyByExample.SimplifiedArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.eq_of_continuous
-- Result single-ultrafilter/subspace-of-beta-n: A subspace of $\beta\mathbb{N}$
noncomputable example := @TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
assert_standard_axioms TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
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
-- Result sorgenfrey-plane/antidiagonals-closed: Antidiagonals are closed
noncomputable example := @TopologyByExample.SorgenfreyLine.isClosed_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.isClosed_antidiagonal
-- Result sorgenfrey-plane/subsets-of-antidiagonals-closed: Every subset of an antidiagonal is closed
noncomputable example := @TopologyByExample.SorgenfreyLine.isClosed_of_subset_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.isClosed_of_subset_antidiagonal
-- Result sorgenfrey-plane/antidiagonals-discrete: Antidiagonals are discrete
noncomputable example := @TopologyByExample.SorgenfreyLine.instDiscreteTopologyAntidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.instDiscreteTopologyAntidiagonal
-- Result sorgenfrey-plane/antidiagonals-cardinality: Antidiagonals have the cardinality of the continuum
noncomputable example := @TopologyByExample.SorgenfreyLine.cardinal_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.cardinal_antidiagonal
-- Result sorgenfrey-plane/antidiagonals-not-separable: Antidiagonals are not separable
noncomputable example := @TopologyByExample.SorgenfreyLine.not_separableSpace_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.not_separableSpace_antidiagonal
-- Result sorgenfrey-plane/rational-irrational-points-not-separated: The rational and irrational points of an antidiagonal cannot be separated
noncomputable example := @TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag
assert_standard_axioms TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag
-- Result sphere/one-point-compactification: The one-point compactification of the plane
noncomputable example := @TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
assert_standard_axioms TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
-- Result sphere/two-points-connected: Removing two points leaves it connected
noncomputable example := @TopologyByExample.Sphere.isPreconnected_compl_pair
assert_standard_axioms TopologyByExample.Sphere.isPreconnected_compl_pair
-- Result sphere/not-homeomorphic-to-circle: Not homeomorphic to the circle
noncomputable example := @TopologyByExample.Sphere.isEmpty_homeomorph_circle
assert_standard_axioms TopologyByExample.Sphere.isEmpty_homeomorph_circle
-- Result stone-cech-naturals/universal-property: Every map from $\mathbb{N}$ to a compact Hausdorff space extends uniquely
noncomputable example := @TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
assert_standard_axioms TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
-- Result stone-cech-naturals/discrete-subspace-continuum: A discrete subspace of cardinality $\mathfrak{c}$
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
-- Result strong-parallel-line/base: A base
noncomputable example := @TopologyByExample.StrongParallelLine.isTopologicalBasis
assert_standard_axioms TopologyByExample.StrongParallelLine.isTopologicalBasis
-- Result strong-parallel-line/neighbourhoods: Neighbourhoods
noncomputable example := @TopologyByExample.StrongParallelLine.mem_nhds_iff
assert_standard_axioms TopologyByExample.StrongParallelLine.mem_nhds_iff
-- Result strong-parallel-line/finer-than-double-arrow: Comparison with the double arrow
noncomputable example := @TopologyByExample.StrongParallelLine.continuous_toDoubleArrow_and_isOpen_and_dense
assert_standard_axioms TopologyByExample.StrongParallelLine.continuous_toDoubleArrow_and_isOpen_and_dense
-- Result strong-parallel-line/compact-subsets-of-lower-line: Compact subsets of the lower line are countable
noncomputable example := @TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine
assert_standard_axioms TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine
-- Result strong-ultrafilter/clopen-sets: The sets $\widetilde{A}$ are clopen
noncomputable example := @TopologyByExample.StrongUltrafilter.isClopen_clopenSet
assert_standard_axioms TopologyByExample.StrongUltrafilter.isClopen_clopenSet
-- Result telophase/removing-an-endpoint: Removing an endpoint leaves the unit interval
noncomputable example := @TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
assert_standard_axioms TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint
-- Result telophase/compact-sets-noncompact-intersection: Two compact sets whose intersection is not compact
noncomputable example := @TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
assert_standard_axioms TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter
-- Result topologists-sine-curve/path-components: The path components are the graph and the origin
noncomputable example := @TopologyByExample.TopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.TopologistsSineCurve.joined_iff
-- Result topologists-sine-curve/closure: The closure of the sine curve is the closed sine curve
noncomputable example := @TopologyByExample.SineCurves.closure_sineCurve
assert_standard_axioms TopologyByExample.SineCurves.closure_sineCurve
-- Result torus/compact-group: A compact commutative group
noncomputable example := @TopologyByExample.Torus.compactSpace_isTopologicalGroup_comm
assert_standard_axioms TopologyByExample.Torus.compactSpace_isTopologicalGroup_comm
-- Result two-indiscrete-pairs/kolmogorov-quotient: The Kolmogorov quotient is discrete
noncomputable example := @TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum
assert_standard_axioms TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum
-- Result two-limit-lattice/limit-neighbourhoods-meet: Neighbourhoods of the two limits meet
noncomputable example := @TopologyByExample.TwoLimitLattice.nonempty_inter
assert_standard_axioms TopologyByExample.TwoLimitLattice.nonempty_inter
-- Result two-limit-lattice/diagonal-converges-to-both-limits: The diagonal converges to both limits
noncomputable example := @TopologyByExample.TwoLimitLattice.tendsto_diag
assert_standard_axioms TopologyByExample.TwoLimitLattice.tendsto_diag
-- Result two-limit-sequence/converges-to-both-limits: The sequence converges to both limits
noncomputable example := @TopologyByExample.TwoLimitSequence.tendsto_nat
assert_standard_axioms TopologyByExample.TwoLimitSequence.tendsto_nat
-- Result two-limit-sequence/limit-neighbourhoods-meet: Neighbourhoods of the two limits meet
noncomputable example := @TopologyByExample.TwoLimitSequence.nonempty_inter
assert_standard_axioms TopologyByExample.TwoLimitSequence.nonempty_inter
-- Result two-limit-sequence/maps-to-hausdorff-identify-limits: Continuous maps to Hausdorff spaces identify the limits
noncomputable example := @TopologyByExample.TwoLimitSequence.eq_of_continuous
assert_standard_axioms TopologyByExample.TwoLimitSequence.eq_of_continuous
-- Result tychonoff-plank/deleted-plank-not-normal: The deleted plank is an open subspace that is not normal
noncomputable example := @TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace
-- Result tychonoff-plank/ordinal-product: The plank is the product of the ordinal spaces $\omega_1 + 1$ and $\omega + 1$
noncomputable example := @TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
assert_standard_axioms TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
-- Result unit-interval/fixed-point: Every continuous self-map has a fixed point
noncomputable example := @TopologyByExample.UnitInterval.exists_isFixedPt
assert_standard_axioms TopologyByExample.UnitInterval.exists_isFixedPt
-- Result vaughan-space/colour-locally-constant: The colouring at $l$ is locally constant
noncomputable example := @TopologyByExample.VaughanSpace.exists_colour_eq
assert_standard_axioms TopologyByExample.VaughanSpace.exists_colour_eq
-- Result vaughan-space/neighbourhood-base: The basic neighbourhoods form a neighbourhood base
noncomputable example := @TopologyByExample.VaughanSpace.hasBasis_nhds
assert_standard_axioms TopologyByExample.VaughanSpace.hasBasis_nhds
-- Result vaughan-space/basic-neighbourhoods-clopen: The basic neighbourhoods are open and closed
noncomputable example := @TopologyByExample.VaughanSpace.isClopen_basic
assert_standard_axioms TopologyByExample.VaughanSpace.isClopen_basic
-- Result vaughan-space/initial-parts-compact: The points of rank at most $\alpha$ form a compact set
noncomputable example := @TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
assert_standard_axioms TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
-- Result vaughan-space/h-and-k-closed: The sets $H$ and $K$ are closed
noncomputable example := @TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
assert_standard_axioms TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
-- Result vaughan-space/open-sets-contain-columns: An open set containing $H$ or $K$ contains uncountably many columns from some height on
noncomputable example := @TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
assert_standard_axioms TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
-- Result vaughan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.vaughan
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Result wheel-detached-spokes/spoke-nowhere-dense: Each spoke is nowhere dense
noncomputable example := @TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
assert_standard_axioms TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke

/-! ## Side conditions established for spaces, with status `lean` -/

-- Condition nonempty of alexandroff-plank
example : Nonempty TopologyByExample.AlexandroffPlank :=
    inferInstance
-- Condition nonempty of alexandroff-square
example : Nonempty TopologyByExample.AlexandroffSquare :=
    inferInstance
-- Condition nonempty of altered-long-ray
example : Nonempty TopologyByExample.AlteredLongRay :=
    inferInstance
-- Condition nonempty of arens-fort-space
example : Nonempty TopologyByExample.ArensFort :=
    inferInstance
-- Condition nonempty of arens-space
example : Nonempty TopologyByExample.ArensSpace :=
    inferInstance
-- Condition nonempty of arens-square
example : Nonempty TopologyByExample.ArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
-- Condition nonempty of baire-metric-c
example : Nonempty (ℕ → WithDiscreteTopology ℝ) :=
    inferInstance
-- Condition nonempty of baire-space
example : Nonempty (ℕ → ℕ) :=
    inferInstance
-- Condition nonempty of butterfly-space
example : Nonempty TopologyByExample.Butterfly :=
    inferInstance
-- Condition nonempty of cantor-set
example : Nonempty (ℕ → Bool) :=
    inferInstance
-- Condition nonempty of circle
example : Nonempty Circle :=
    TopologyByExample.Circle.nonempty
-- Condition nontrivial of circle
example : Nontrivial Circle :=
    TopologyByExample.Circle.nontrivial
-- Condition nonempty of circle-two-origins
example : Nonempty TopologyByExample.CircleTwoOrigins :=
    inferInstance
-- Condition nonempty of closed-infinite-broom
example : Nonempty TopologyByExample.ClosedInfiniteBroom :=
    inferInstance
-- Condition nonempty of closed-long-ray
example : Nonempty (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- Condition nontrivial of closed-long-ray
example : Nontrivial (OnePoint TopologyByExample.LongRay) :=
    inferInstance
-- Condition nonempty of closed-topologists-sine-curve
example : Nonempty TopologyByExample.ClosedTopologistsSineCurve :=
    inferInstance
-- Condition nonempty of cofinite-left-ray-omega-one
example : Nonempty TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- Condition nonempty of comb-space
example : Nonempty TopologyByExample.CombSpace :=
    inferInstance
-- Condition nonempty of compact-complement
example : Nonempty TopologyByExample.CompactComplement :=
    inferInstance
-- Condition nonempty of concentric-circles
example : Nonempty TopologyByExample.ConcentricCircles :=
    inferInstance
-- Condition nonempty of cone-lexicographic-square
example : Nonempty TopologyByExample.ConeLexicographicSquare :=
    inferInstance
-- Condition nonempty of converging-sequence-non-hausdorff
example : Nonempty (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
    inferInstance
-- Condition nonempty of countable-bouquet-of-circles
example : Nonempty TopologyByExample.CountableBouquet :=
    inferInstance
-- Condition nonempty of countable-complement-extension
example : Nonempty TopologyByExample.CountableComplementExtension :=
    inferInstance
-- Condition nonempty of deleted-diameter
example : Nonempty TopologyByExample.DeletedDiameter :=
    inferInstance
-- Condition nonempty of deleted-dieudonne-plank
example : Nonempty TopologyByExample.DeletedDieudonnePlank :=
    inferInstance
-- Condition nonempty of deleted-radius
example : Nonempty TopologyByExample.DeletedRadius :=
    inferInstance
-- Condition nonempty of deleted-sequence-of-intervals
example : Nonempty TopologyByExample.DeletedSequenceOfIntervals :=
    inferInstance
-- Condition nonempty of deleted-tychonoff-plank
example : Nonempty TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- Condition nontrivial of deleted-tychonoff-plank
example : Nontrivial TopologyByExample.DeletedTychonoffPlank :=
    inferInstance
-- Condition nonempty of discrete-rational-extension
example : Nonempty TopologyByExample.DiscreteRationalExtension :=
    inferInstance
-- Condition nonempty of divisor-topology
example : Nonempty TopologyByExample.DivisorTopology :=
    inferInstance
-- Condition nonempty of double-origin-plane
example : Nonempty TopologyByExample.DoubleOriginPlane :=
    inferInstance
-- Condition nonempty of ellentuck-topology
example : Nonempty TopologyByExample.Ellentuck :=
    inferInstance
-- Condition nonempty of everywhere-doubled-line
example : Nonempty TopologyByExample.EverywhereDoubledLine :=
    inferInstance
-- Condition nonempty of extended-topologists-sine-curve
example : Nonempty TopologyByExample.ExtendedTopologistsSineCurve :=
    inferInstance
-- Condition nonempty of fortissimo-sierpinski
example : Nonempty TopologyByExample.FortissimoSierpinski :=
    inferInstance
-- Condition nonempty of franklin-rajagopalan-initial
example : Nonempty TopologyByExample.FranklinRajagopalanInitial :=
    ⟨TopologyByExample.FranklinRajagopalanInitial.natPoint 0⟩
-- Condition nonempty of franklin-rajagopalan-plank
example : Nonempty (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- Condition nonempty of franklin-rajagopalan-point
example : Nonempty TopologyByExample.FranklinRajagopalanPoint :=
    inferInstance
-- Condition nonempty of golomb-space
example : Nonempty TopologyByExample.GolombSpace :=
    inferInstance
-- Condition nonempty of half-disc
example : Nonempty TopologyByExample.HalfDisc :=
    inferInstance
-- Condition nonempty of half-open-interval
example : Nonempty (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.nonempty
-- Condition nonempty of hawaiian-earring
example : Nonempty TopologyByExample.HawaiianEarring :=
    inferInstance
-- Condition nonempty of hilbert-cube
example : Nonempty (ℕ → unitInterval) :=
    inferInstance
-- Condition nonempty of indiscrete-irrational-extension
example : Nonempty TopologyByExample.IndiscreteIrrationalExtension :=
    inferInstance
-- Condition nonempty of indiscrete-rational-extension
example : Nonempty TopologyByExample.IndiscreteRationalExtension :=
    inferInstance
-- Condition nonempty of infinite-broom
example : Nonempty TopologyByExample.InfiniteBroom :=
    inferInstance
-- Condition nonempty of infinite-cage
example : Nonempty TopologyByExample.InfiniteCage :=
    inferInstance
-- Condition nonempty of integer-broom
example : Nonempty TopologyByExample.IntegerBroom :=
    inferInstance
-- Condition nonempty of interlocking-interval
example : Nonempty TopologyByExample.InterlockingInterval :=
    inferInstance
-- Condition nonempty of irrational-slope
example : Nonempty TopologyByExample.IrrationalSlope :=
    inferInstance
-- Condition nonempty of irregular-lattice
example : Nonempty TopologyByExample.IrregularLattice :=
    ⟨TopologyByExample.IrregularLattice.corner⟩
-- Condition nonempty of katetov-subspace
example : Nonempty (TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)) :=
    inferInstance
-- Condition nonempty of khalimsky-line
example : Nonempty TopologyByExample.KhalimskyLine :=
    inferInstance
-- Condition nonempty of kirch-space
example : Nonempty TopologyByExample.KirchSpace :=
    inferInstance
-- Condition nonempty of knaster-kuratowski-fan
example : Nonempty TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- Condition nonempty of left-ray-omega-one
example : Nonempty TopologyByExample.LeftRay :=
    ⟨(⊥ : TopologyByExample.LeftRay)⟩
-- Condition nonempty of lexicographic-hilbert-cube
example : Nonempty TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- Condition nontrivial of lexicographic-hilbert-cube
example : Nontrivial TopologyByExample.LexicographicHilbertCube :=
    inferInstance
-- Condition nonempty of lexicographic-integer-omega-one
example : Nonempty TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- Condition nontrivial of lexicographic-integer-omega-one
example : Nontrivial TopologyByExample.LexicographicIntegerOmegaOne :=
    inferInstance
-- Condition nonempty of lexicographic-square
example : Nonempty TopologyByExample.LexicographicSquare :=
    inferInstance
-- Condition nonempty of long-circle
example : Nonempty (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- Condition nontrivial of long-circle
example : Nontrivial (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- Condition nonempty of long-line
example : Nonempty TopologyByExample.LongLine :=
    inferInstance
-- Condition nontrivial of long-line
example : Nontrivial TopologyByExample.LongLine :=
    inferInstance
-- Condition nonempty of long-ray
example : Nonempty TopologyByExample.LongRay :=
    inferInstance
-- Condition nontrivial of long-ray
example : Nontrivial TopologyByExample.LongRay :=
    inferInstance
-- Condition nonempty of metric-fan
example : Nonempty TopologyByExample.MetricFan :=
    inferInstance
-- Condition nonempty of michael-line
example : Nonempty TopologyByExample.MichaelLine :=
    inferInstance
-- Condition nonempty of modified-fort
example : Nonempty (TopologyByExample.ModifiedFort ℝ) :=
    inferInstance
-- Condition nonempty of modified-telophase
example : Nonempty TopologyByExample.ModifiedTelophase :=
    inferInstance
-- Condition nonempty of mysior-plane
example : Nonempty TopologyByExample.MysiorPlane :=
    inferInstance
-- Condition nonempty of mysior-space
example : Nonempty TopologyByExample.Mysior :=
    ⟨TopologyByExample.Mysior.infty⟩
-- Condition nonempty of nested-angles
example : Nonempty TopologyByExample.NestedAngles :=
    inferInstance
-- Condition nonempty of nested-rectangles
example : Nonempty TopologyByExample.NestedRectangles :=
    inferInstance
-- Condition nonempty of niemytzki-plane
example : Nonempty TopologyByExample.Niemytzki :=
    inferInstance
-- Condition nonempty of non-urysohn-space
example : Nonempty TopologyByExample.NonUrysohn :=
    ⟨TopologyByExample.NonUrysohn.pole false⟩
-- Condition nonempty of omega-one
example : Nonempty TopologyByExample.OmegaOne :=
    inferInstance
-- Condition nontrivial of omega-one
example : Nontrivial TopologyByExample.OmegaOne :=
    inferInstance
-- Condition nonempty of omega-one-plus-one
example : Nonempty (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-plus-one
example : Nontrivial (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nonempty of omega-one-plus-one-doubled-endpoint
example : Nonempty TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    inferInstance
-- Condition nonempty of omega-one-plus-one-plus-reverse-omega
example : Nonempty TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    inferInstance
-- Condition nonempty of omega-one-power
example : Nonempty (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-power
example : Nontrivial (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nonempty of omega-one-times-successor
example : Nonempty (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-times-successor
example : Nontrivial (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nonempty of one-point-space
example : Nonempty Unit :=
    inferInstance
-- Condition nonempty of opc-arens-fort
example : Nonempty (OnePoint TopologyByExample.ArensFort) :=
    inferInstance
-- Condition nonempty of opc-rationals
example : Nonempty (OnePoint ℚ) :=
    inferInstance
-- Condition nontrivial of opc-rationals
example : Nontrivial (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.nontrivial
-- Condition nonempty of opc-sequential-fan
example : Nonempty (OnePoint TopologyByExample.SequentialFan) :=
    inferInstance
-- Condition nonempty of open-long-ray
example : Nonempty TopologyByExample.OpenLongRay :=
    inferInstance
-- Condition nontrivial of open-long-ray
example : Nontrivial TopologyByExample.OpenLongRay :=
    inferInstance
-- Condition nonempty of overlapping-interval
example : Nonempty TopologyByExample.OverlappingInterval :=
    inferInstance
-- Condition nonempty of pointed-irrational-extension
example : Nonempty TopologyByExample.PointedIrrationalExtension :=
    inferInstance
-- Condition nonempty of pointed-rational-extension
example : Nonempty TopologyByExample.PointedRationalExtension :=
    inferInstance
-- Condition nonempty of poset-two-zeros
example : Nonempty TopologyByExample.PosetTwoZeros :=
    inferInstance
-- Condition nonempty of post-office-metric
example : Nonempty TopologyByExample.PostOfficeMetric :=
    inferInstance
-- Condition nonempty of pseudocircle
example : Nonempty TopologyByExample.Pseudocircle :=
    inferInstance
-- Condition nonempty of punctured-knaster-kuratowski-fan
example : Nonempty TopologyByExample.PuncturedKnasterKuratowskiFan :=
    inferInstance
-- Condition nonempty of radial-interval
example : Nonempty TopologyByExample.RadialInterval :=
    inferInstance
-- Condition nonempty of radial-metric
example : Nonempty TopologyByExample.RadialMetric :=
    inferInstance
-- Condition nonempty of radial-plane
example : Nonempty TopologyByExample.RadialPlane :=
    inferInstance
-- Condition nonempty of rational-extension-plane
example : Nonempty TopologyByExample.RationalExtensionPlane :=
    inferInstance
-- Condition nonempty of rational-tangent-disc
example : Nonempty TopologyByExample.RationalTangentDisc :=
    inferInstance
-- Condition nonempty of rationals
example : Nonempty ℚ :=
    inferInstance
-- Condition nonempty of rationals-power
example : Nonempty (ℕ → ℚ) :=
    inferInstance
-- Condition nonempty of real-line
example : Nonempty ℝ :=
    TopologyByExample.RealLine.nonempty
-- Condition nonempty of real-power
example : Nonempty (ℕ → ℝ) :=
    inferInstance
-- Condition nonempty of real-projective-plane
example : Nonempty TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nonempty
-- Condition nontrivial of real-projective-plane
example : Nontrivial TopologyByExample.RealProjectivePlane :=
    TopologyByExample.RealProjectivePlane.nontrivial
-- Condition nonempty of reals-cocountable-point
example : Nonempty TopologyByExample.RealsCocountablePoint :=
    inferInstance
-- Condition nonempty of scott-arens-square
example : Nonempty TopologyByExample.ScottArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ScottArensSquare.isArensSet.left_mem⟩⟩
-- Condition nonempty of sequential-fan
example : Nonempty TopologyByExample.SequentialFan :=
    inferInstance
-- Condition nonempty of sierpinski-space
example : Nonempty Prop :=
    inferInstance
-- Condition nonempty of simplified-arens-square
example : Nonempty TopologyByExample.SimplifiedArensSquare :=
    ⟨TopologyByExample.SimplifiedArensSquare.left⟩
-- Condition nonempty of sorgenfrey-line
example : Nonempty TopologyByExample.SorgenfreyLine :=
    inferInstance
-- Condition nonempty of sphere
example : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nonempty
-- Condition nontrivial of sphere
example : Nontrivial (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
    TopologyByExample.Sphere.nontrivial
-- Condition nonempty of strong-parallel-line
example : Nonempty TopologyByExample.StrongParallelLine :=
    inferInstance
-- Condition nonempty of strong-ultrafilter
example : Nonempty TopologyByExample.StrongUltrafilter :=
    inferInstance
-- Condition nonempty of telophase
example : Nonempty TopologyByExample.Telophase :=
    inferInstance
-- Condition nonempty of thomas-plank
example : Nonempty TopologyByExample.ThomasPlank :=
    inferInstance
-- Condition nonempty of topologists-sine-curve
example : Nonempty TopologyByExample.TopologistsSineCurve :=
    inferInstance
-- Condition nonempty of two-limit-lattice
example : Nonempty TopologyByExample.TwoLimitLattice :=
    inferInstance
-- Condition nonempty of two-limit-sequence
example : Nonempty TopologyByExample.TwoLimitSequence :=
    ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
-- Condition nonempty of tychonoff-plank
example : Nonempty (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    ⟨(OnePoint.infty, ⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩)⟩
-- Condition nontrivial of tychonoff-plank
example : Nontrivial (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    by have : Nonempty (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := ⟨⟨0, Ordinal.omega0_pos.trans TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one⟩⟩; infer_instance
-- Condition nonempty of unit-interval
example : Nonempty unitInterval :=
    inferInstance
-- Condition nonempty of vaughan-space
example : Nonempty TopologyByExample.VaughanSpace :=
    ⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩
-- Condition nonempty of warsaw-circle
example : Nonempty TopologyByExample.WarsawCircle :=
    inferInstance
-- Condition nonempty of wheel-detached-spokes
example : Nonempty TopologyByExample.WheelDetachedSpokes :=
    inferInstance
-- Condition nonempty of wheel-without-hub
example : Nonempty TopologyByExample.WheelWithoutHub :=
    inferInstance

end TopologyByExample.Generated.ContentCheck
