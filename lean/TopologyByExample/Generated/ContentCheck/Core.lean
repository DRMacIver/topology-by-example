/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import Mathlib.Basic.Countable.Defs
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Defs.Basic
public import Mathlib.Topology.Defs.Filter
public import Mathlib.Topology.Defs.Sequences
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Cauchy
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.OpenSpectrum
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.TwoPoleExtension
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.LiphamSeedProfiles
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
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
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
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
public import TopologyByExample.Theorems.SplittingNumber
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.VidnyanszkyCoanalyticInduction
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical properties, axioms, side conditions, and operators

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

namespace TopologyByExample.Generated.ContentCheck.Core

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

-- 2-markov-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .fin .two X
-- abelian-fundamental-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AbelianFundamentalGroupSpace X
-- abelian-homeomorphism-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AbelianHomeomorphismGroup X
-- acyclic
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AcyclicSpace X
-- admits-topological-group-structure
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AdmitsTopologicalGroupStructure X
-- aleph-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X
-- aleph-zero-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X
-- alexandrov
example (X : Type u) [TopologicalSpace X] : Prop :=
    AlexandrovDiscrete X
-- almost-discrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AlmostDiscreteSpace X
-- alpha-1-5
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Alpha.Space .half X
-- alpha-1
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Alpha.Space .one X
-- alpha-2
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Alpha.Space .two X
-- alpha-3
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Alpha.Space .three X
-- alpha-4
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Alpha.Space .four X
-- anticompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AnticompactSpace X
-- arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.InjectivelyPathConnectedSpace X
-- artinian
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ArtinianSpace X
-- aspherical
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AsphericalSpace X
-- at-least-four-points
example (X : Type u) [TopologicalSpace X] : Prop :=
    4 ≤ Cardinal.mk X
-- at-least-three-points
example (X : Type u) [TopologicalSpace X] : Prop :=
    3 ≤ Cardinal.mk X
-- b-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BSpace X
-- baire
example (X : Type u) [TopologicalSpace X] : Prop :=
    BaireSpace X
-- basically-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BasicallyDisconnectedSpace X
-- below-measurable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BelowMeasurable X
-- biconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BiconnectedSpace X
-- bihomogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.BihomogeneousSpace X
-- c-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CSpace X
-- cardinality-2-to-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X = 2 ^ Cardinal.continuum
-- cardinality-aleph-one
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X = Cardinal.aleph 1
-- cardinality-at-most-2-to-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum
-- cardinality-at-most-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X ≤ Cardinal.continuum
-- cardinality-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X = Cardinal.continuum
-- cardinality-less-than-2-to-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X < 2 ^ Cardinal.continuum
-- cardinality-less-than-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X < Cardinal.continuum
-- cech-complete
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CechCompleteSpace X
-- cgwh
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X
-- closed-discrete-continuum
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s
-- closed-retracts
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ClosedRetracts X
-- coherent
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoherentSpace X
-- collectionwise-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CollectionwiseHausdorffSpace X
-- collectionwise-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CollectionwiseNormalSpace X
-- compact-open-basis
example (X : Type u) [TopologicalSpace X] : Prop :=
    PrespectralSpace X
-- compact-open-homeo-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactOpenHomeoGroup X
-- compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactSpace X
-- complete-linearly-orderable
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder
-- completely-metrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.IsCompletelyMetrizableSpace X
-- completely-normal-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyNormalSpace X ∧ T2Space X
-- completely-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyNormalSpace X
-- completely-regular
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyRegularSpace X
-- connected-quasicomponents
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ConnectedQuasicomponents X
-- connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    PreconnectedSpace X
-- contains-beta-nat
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ContainsBetaNat X
-- continuum-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X
-- contractible
example (X : Type u) [TopologicalSpace X] : Prop :=
    ContractibleSpace X
-- core-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoreCompactSpace X
-- corson-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CorsonCompactSpace X
-- cosmic
example (X : Type u) [TopologicalSpace X] : Prop :=
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X
-- countable-chain-condition
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable
-- countable-dense-homogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableDenseHomogeneousSpace X
-- countable-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableDimensionalSpace X
-- countable-endomorphisms
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableEndomorphisms X
-- countable-extent
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)
-- countable-homeomorphism-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableHomeomorphismGroup X
-- countable-k-network
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableKNetwork X
-- countable-network
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableNetwork X
-- countable-pi-character
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablePiCharacter X
-- countable-pi-weight
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablePiWeight X
-- countable-sets-closed
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableSetsClosed X
-- countable-spread
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountableSpread X
-- countable-tightness
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablyTightSpace X
-- countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    Countable X
-- countably-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    CountablyCompactSpace X
-- countably-infinite
example (X : Type u) [TopologicalSpace X] : Prop :=
    Cardinal.mk X = Cardinal.aleph0
-- countably-metacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablyMetacompactSpace X
-- countably-paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CountablyParacompactSpace X
-- cozero-complemented
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CozeroComplementedSpace X
-- cut-point-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CutPointSpace X
-- cw-complex
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CWComplexSpace X
-- d-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DSpace X
-- density-at-most-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum
-- developable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Develop.Developable X
-- dieudonne-complete
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DieudonneCompleteSpace X
-- dim-at-most-one
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DimAtMostOneSpace X
-- discrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    DiscreteTopology X
-- dispersion-free
example (X : Type u) [TopologicalSpace X] : Prop :=
    ¬ TopologyByExample.HasDispersionPoint X
-- door
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DoorSpace X
-- dowker
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DowkerSpace (X)
-- dyadic
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.DyadicSpace X
-- eberlein-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.EberleinCompactSpace X
-- embeddable-in-euclidean-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.EuclideanEmbeddable X
-- embeddable-in-real-line
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.EmbeddableInRealLine X
-- embedded-arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ArcConnectedSpace X
-- embeds-in-w-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.EmbedsInWGroup X
-- empty-space-property
example (X : Type u) [TopologicalSpace X] : Prop :=
    IsEmpty X
-- euler-characteristic-zero
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.EulerCharacteristicZeroSpace X
-- extremally-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    ExtremallyDisconnected X
-- f-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FSpace X
-- finite-cantor-bendixson-rank
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FiniteCantorBendixsonRankSpace X
-- finite-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FiniteDimensionalSpace X
-- finite-fundamental-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FiniteFundamentalGroupSpace X
-- finite-homeomorphism-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FiniteHomeomorphismGroup X
-- finite
example (X : Type u) [TopologicalSpace X] : Prop :=
    Finite X
-- finitely-generated-fundamental-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X
-- finitely-generated-homology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FinitelyGeneratedHomologySpace X
-- finitely-many-open-sets
example (X : Type u) [TopologicalSpace X] : Prop :=
    Finite (TopologicalSpace.Opens X)
-- finitely-many-orbits
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FinitelyManyOrbitsSpace X
-- first-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    FirstCountableTopology X
-- fixed-point-property
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.FixedPointProperty X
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
-- gdelta-diagonal
example (X : Type u) [TopologicalSpace X] : Prop :=
    IsGδ (Set.diagonal X)
-- gdelta-points
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ x : X, IsGδ ({x} : Set X)
-- gdelta-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.GDeltaSpace X
-- go-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.GeneralizedOrderedSpace X
-- h-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.AdmitsHSpaceStructure X
-- has-closed-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasClosedPoint X
-- has-cofinite-topology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasCofiniteTopology X
-- has-countable-dispersion-set
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasCountableDispersionSet X
-- has-cut-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasCutPoint X
-- has-dispersion-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasDispersionPoint X
-- has-focal-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasFocalPoint X
-- has-generic-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasGenericPoint X
-- has-isolated-point
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasIsolatedPoint X
-- has-nontrivial-convergent-sequence
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HasNontrivialConvergentSequence X
-- hemicompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.Hemicompact X
-- hereditarily-collectionwise-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X
-- hereditarily-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilyConnectedSpace X
-- hereditarily-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    HereditarilyLindelofSpace X
-- hereditarily-paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilyParacompactSpace X
-- hereditarily-realcompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilyRealcompactSpace X
-- hereditarily-separable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HereditarilySeparableSpace X
-- homeomorphism-fixed-point-property
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HomeomorphismFixedPointProperty X
-- homogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.HomogeneousSpace X
-- hyperconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    PreirreducibleSpace X
-- indiscrete
example (X : Type u) [TopologicalSpace X] : Prop :=
    IndiscreteTopology X
-- k-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.CountableSubcover .compact X
-- k-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X
-- k-omega-1-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.KOmega false X
-- k-omega-3-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.KOmega true X
-- k-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .one .sequence X
-- k1-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.KOneHausdorff X
-- k1-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactlyCoherentSpace X
-- k2-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.KTwoHausdorff X
-- k2-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactlyGeneratedSpace X
-- k3-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CompactTests.KThree X
-- kc-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.KCSpace X
-- kc-square
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.KCSquare X
-- lc-one
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.LCOne (X)
-- lc
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyContractibleSpace (X)
-- limit-point-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)
-- lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    LindelofSpace X
-- linearly-orderable
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder
-- locally-arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X
-- locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyCompactSpace X
-- locally-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyConnectedSpace X
-- locally-contractible
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.LocalContractible (X)
-- locally-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyCountableSpace X
-- locally-embedded-arc-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyArcConnectedSpace X
-- locally-euclidean-half-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Variable true X
-- locally-euclidean
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Variable false X
-- locally-finite
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyFiniteSpace X
-- locally-half-line
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))
-- locally-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyHausdorffSpace X
-- locally-metrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyMetrizableSpace X
-- locally-n-euclidean-half-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Fixed true X
-- locally-n-euclidean
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Fixed false X
-- locally-one-euclidean
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Charts X ℝ
-- locally-orderable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyOrderableSpace X
-- locally-path-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    LocallyPathConnectedSpace X
-- locally-pseudometrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyPseudoMetrizableSpace X
-- locally-relatively-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocallyRelativelyCompactSpace X
-- locally-simply-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.LocalSimple (X)
-- markov-k-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .fin .current X
-- markov-k-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .one .current X
-- markov-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .fin .current X
-- markov-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .one .current X
-- menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .fin .sequence X
-- meta-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.MetaLindelofSpace X
-- metacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.MetacompactSpace X
-- metrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.MetrizableSpace X
-- monotonically-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.MonotonicallyNormalSpace X
-- moore-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Develop.Moore X
-- noetherian
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.NoetherianSpace X
-- nondegenerate
example (X : Type u) [TopologicalSpace X] : Prop :=
    Nontrivial X
-- normal-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    NormalSpace X ∧ T2Space X
-- normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    NormalSpace X
-- nowhere-locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.NowhereLocallyCompactSpace X
-- omega-bounded
example (X : Type u) [TopologicalSpace X] : Prop :=
    ∀ s : Set X, s.Countable → IsCompact (closure s)
-- omega-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.CountableSubcover .omega X
-- omega-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X
-- omega-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .omega .one .sequence X
-- open-components
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.OpenComponents (X)
-- open-orbits
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.OpenOrbitsSpace X
-- open-path-components
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.OpenPathComponents (X)
-- ordinal-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.OrdinalTopologySpace X
-- p-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PSpace X
-- para-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ParaLindelofSpace X
-- paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    ParacompactSpace X
-- partition-topology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PartitionTopologySpace X
-- path-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PathPreconnectedSpace X
-- perfectly-normal-t1
example (X : Type u) [TopologicalSpace X] : Prop :=
    PerfectlyNormalSpace X ∧ T1Space X
-- perfectly-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    PerfectlyNormalSpace X
-- polish
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X
-- proximal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ProximalSpace X
-- pseudocompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PseudocompactSpace X
-- pseudometrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologicalSpace.PseudoMetrizableSpace X
-- pseudonormal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PseudonormalSpace X
-- pseudoradial
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RadialMore.Pseudo X
-- punctiform
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.PunctiformSpace X
-- quasi-sober
example (X : Type u) [TopologicalSpace X] : Prop :=
    QuasiSober X
-- r0
example (X : Type u) [TopologicalSpace X] : Prop :=
    R0Space X
-- r1
example (X : Type u) [TopologicalSpace X] : Prop :=
    R1Space X
-- radial
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RadialSpace X
-- rationally-acyclic
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RationallyAcyclicSpace X
-- real-tvs-topology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RealVectorTopologySpace X
-- realcompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RealcompactSpace X
-- regular-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    RegularSpace X ∧ T2Space X
-- regular
example (X : Type u) [TopologicalSpace X] : Prop :=
    RegularSpace X
-- rigid
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RigidSpace X
-- rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .one .sequence X
-- scattered
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ScatteredSpace X
-- scott
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ScottTopologySpace X
-- second-category
example (X : Type u) [TopologicalSpace X] : Prop :=
    ¬ IsMeagre (Set.univ : Set X)
-- second-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    SecondCountableTopology X
-- semi-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SemiHausdorffSpace X
-- semilocally-contractible
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.SemiContractible (X)
-- semilocally-simply-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.SemiSimple (X)
-- semimetrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Develop.Semi X
-- semiregular
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SemiregularSpace X
-- separable-compression
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SeparableCompression X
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
-- shrinking
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ShrinkingSpace X
-- sigma-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    SigmaCompactSpace X
-- sigma-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RadialMore.SigmaConnected X
-- sigma-locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X
-- sigma-locally-finite-base
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SigmaLocallyFiniteBase X
-- sigma-locally-finite-k-network
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SigmaLocallyFiniteKNetwork X
-- sigma-locally-finite-network
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SigmaLocallyFiniteNetwork X
-- sigma-relatively-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.SigmaRelative X
-- sigma-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X
-- simply-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    SimplyConnectedSpace X
-- sober
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SoberSpace X
-- spectral
example (X : Type u) [TopologicalSpace X] : Prop :=
    SpectralSpace X
-- stone-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X
-- stonean
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X
-- strategically-k-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .fin .history X
-- strategically-k-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .compact .one .history X
-- strategically-menger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .fin .history X
-- strategically-rothberger
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.CoverGames.Wins .point .one .history X
-- strongly-2-homogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyTwoHomogeneousSpace X
-- strongly-choquet
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyChoquetSpace X
-- strongly-collectionwise-normal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyCollectionwiseNormalSpace X
-- strongly-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyConnectedSpace X
-- strongly-kc
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyKCSpace X
-- strongly-locally-homogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyLocallyHomogeneousSpace X
-- strongly-paracompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyParacompactSpace X
-- strongly-zero-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.StronglyZeroDimensionalSpace X
-- submetacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SubmetacompactSpace X
-- submetrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SubmetrizableSpace X
-- subparacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.SubparacompactSpace X
-- subsingleton
example (X : Type u) [TopologicalSpace X] : Prop :=
    Subsingleton X
-- symmetrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.Develop.Symmetrizable X
-- t-d
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TDSpace X
-- t0
example (X : Type u) [TopologicalSpace X] : Prop :=
    T0Space X
-- t1
example (X : Type u) [TopologicalSpace X] : Prop :=
    T1Space X
-- t2
example (X : Type u) [TopologicalSpace X] : Prop :=
    T2Space X
-- topological-manifold-with-boundary
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Manifold true X
-- topological-manifold
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalModels.Manifold false X
-- toronto
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TorontoSpace X
-- torsion-free-fundamental-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TorsionFreeFundamentalGroupSpace X
-- torsion-free-homology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TorsionFreeHomologySpace X
-- torsion-homeomorphism-group
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TorsionHomeomorphismGroup X
-- totally-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TotallyDisconnectedSpace X
-- totally-path-disconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TotallyPathDisconnectedSpace X
-- totally-separated
example (X : Type u) [TopologicalSpace X] : Prop :=
    TotallySeparatedSpace X
-- trivial-first-homology
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.TrivialFirstHomologySpace X
-- tychonoff-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    CompletelyRegularSpace X ∧ T2Space X
-- ultraconnected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UltraconnectedSpace X
-- ultrametrizable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UltrametrizableSpace X
-- ultranormal
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UltranormalSpace X
-- ultraparacompact
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UltraparacompactSpace X
-- unique-path-class
example (X : Type u) [TopologicalSpace X] : Prop :=
    IsEmpty X ∨ SimplyConnectedSpace X
-- unique-sequential-limits
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UniqueSequentialLimitsSpace X
-- uniquely-homogeneous
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.UniquelyHomogeneousSpace X
-- urysohn
example (X : Type u) [TopologicalSpace X] : Prop :=
    T25Space X
-- van-douwen-d-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.VanDouwenDSpace (X)
-- w-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WSpace X
-- weak-hausdorff
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WeakHausdorffSpace X
-- weakly-contractible
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.WeakContractible (X)
-- weakly-first-countable
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RadialMore.Weak X
-- weakly-infinite-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WeaklyInfiniteDimensionalSpace X
-- weakly-lindelof
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WeaklyLindelofSpace X
-- weakly-locally-compact
example (X : Type u) [TopologicalSpace X] : Prop :=
    WeaklyLocallyCompactSpace X
-- weakly-locally-contractible
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X)
-- weakly-locally-simply-connected
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X)
-- weight-at-most-c
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WeightAtMostContinuum X
-- well-based
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.RadialMore.WellBased X
-- well-filtered
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.WellFilteredSpace X
-- zero-dimensional
example (X : Type u) [TopologicalSpace X] : Prop :=
    ZeroDimensionalSpace X
-- zero-set-f-space
example (X : Type u) [TopologicalSpace X] : Prop :=
    TopologyByExample.ZeroSetFSpace X

/-! ## Properties invariant under homeomorphism: `X ≃ₜ Y → (P X ↔ P Y)` -/

-- 2-markov-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .fin .two X) ↔ (TopologyByExample.CoverGames.Wins .point .fin .two Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- abelian-fundamental-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AbelianFundamentalGroupSpace X) ↔ (TopologyByExample.AbelianFundamentalGroupSpace Y) :=
    TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff e
-- abelian-homeomorphism-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AbelianHomeomorphismGroup X) ↔ (TopologyByExample.AbelianHomeomorphismGroup Y) :=
    TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff e
-- acyclic
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AcyclicSpace X) ↔ (TopologyByExample.AcyclicSpace Y) :=
    TopologyByExample.Homeomorph.acyclicSpace_iff e
-- admits-topological-group-structure
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ↔ (TopologyByExample.AdmitsTopologicalGroupStructure Y) :=
    TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff e
-- aleph-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ↔ ((RegularSpace Y ∧ T2Space Y) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork Y) :=
    TopologyByExample.Networks.Aleph.invariant e
-- aleph-zero-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ↔ ((RegularSpace Y ∧ T2Space Y) ∧ TopologyByExample.CountableKNetwork Y) :=
    TopologyByExample.Networks.AlephZero.invariant e
-- alexandrov
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (AlexandrovDiscrete X) ↔ (AlexandrovDiscrete Y) :=
    TopologyByExample.Homeomorph.alexandrovDiscrete_iff e
-- almost-discrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AlmostDiscreteSpace X) ↔ (TopologyByExample.AlmostDiscreteSpace Y) :=
    TopologyByExample.Homeomorph.almostDiscreteSpace_iff e
-- alpha-1-5
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Alpha.Space .half X) ↔ (TopologyByExample.Alpha.Space .half Y) :=
    TopologyByExample.Alpha.space_iff e
-- alpha-1
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Alpha.Space .one X) ↔ (TopologyByExample.Alpha.Space .one Y) :=
    TopologyByExample.Alpha.space_iff e
-- alpha-2
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Alpha.Space .two X) ↔ (TopologyByExample.Alpha.Space .two Y) :=
    TopologyByExample.Alpha.space_iff e
-- alpha-3
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Alpha.Space .three X) ↔ (TopologyByExample.Alpha.Space .three Y) :=
    TopologyByExample.Alpha.space_iff e
-- alpha-4
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Alpha.Space .four X) ↔ (TopologyByExample.Alpha.Space .four Y) :=
    TopologyByExample.Alpha.space_iff e
-- anticompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AnticompactSpace X) ↔ (TopologyByExample.AnticompactSpace Y) :=
    TopologyByExample.Homeomorph.anticompactSpace_iff e
-- arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.InjectivelyPathConnectedSpace X) ↔ (TopologyByExample.InjectivelyPathConnectedSpace Y) :=
    TopologyByExample.Homeomorph.injectivelyPathConnectedSpace_iff e
-- artinian
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ArtinianSpace X) ↔ (TopologyByExample.ArtinianSpace Y) :=
    TopologyByExample.ArtinianSpace.invariant e
-- aspherical
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AsphericalSpace X) ↔ (TopologyByExample.AsphericalSpace Y) :=
    TopologyByExample.Homeomorph.asphericalSpace_iff e
-- at-least-four-points
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (4 ≤ Cardinal.mk X) ↔ (4 ≤ Cardinal.mk Y) :=
    TopologyByExample.SmallCardinalities.four_iff e
-- at-least-three-points
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (3 ≤ Cardinal.mk X) ↔ (3 ≤ Cardinal.mk Y) :=
    TopologyByExample.SmallCardinalities.three_iff e
-- b-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BSpace X) ↔ (TopologyByExample.BSpace Y) :=
    TopologyByExample.Homeomorph.bSpace_iff e
-- baire
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (BaireSpace X) ↔ (BaireSpace Y) :=
    TopologyByExample.Homeomorph.baireSpace_iff e
-- basically-disconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BasicallyDisconnectedSpace X) ↔ (TopologyByExample.BasicallyDisconnectedSpace Y) :=
    TopologyByExample.Homeomorph.basicallyDisconnectedSpace_iff e
-- below-measurable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BelowMeasurable X) ↔ (TopologyByExample.BelowMeasurable Y) :=
    TopologyByExample.BelowMeasurable.congr e
-- biconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BiconnectedSpace X) ↔ (TopologyByExample.BiconnectedSpace Y) :=
    TopologyByExample.Homeomorph.biconnectedSpace_iff e
-- bihomogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.BihomogeneousSpace X) ↔ (TopologyByExample.BihomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.bihomogeneousSpace_iff e
-- c-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CSpace X) ↔ (TopologyByExample.CSpace Y) :=
    TopologyByExample.Homeomorph.cSpace_iff e
-- cardinality-2-to-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X = 2 ^ Cardinal.continuum) ↔ (Cardinal.mk Y = 2 ^ Cardinal.continuum) :=
    TopologyByExample.Homeomorph.powerContinuum_iff e
-- cardinality-aleph-one
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X = Cardinal.aleph 1) ↔ (Cardinal.mk Y = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.invariant e
-- cardinality-at-most-2-to-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_iff e
-- cardinality-at-most-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X ≤ Cardinal.continuum) ↔ (Cardinal.mk Y ≤ Cardinal.continuum) :=
    TopologyByExample.cardinalityAtMostContinuum_iff e
-- cardinality-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X = Cardinal.continuum) ↔ (Cardinal.mk Y = Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_iff e
-- cardinality-less-than-2-to-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X < 2 ^ Cardinal.continuum) ↔ (Cardinal.mk Y < 2 ^ Cardinal.continuum) :=
    TopologyByExample.Homeomorph.ltPowerContinuum_iff e
-- cardinality-less-than-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X < Cardinal.continuum) ↔ (Cardinal.mk Y < Cardinal.continuum) :=
    TopologyByExample.cardinalityLessThanContinuum_iff e
-- cech-complete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CechCompleteSpace X) ↔ (TopologyByExample.CechCompleteSpace Y) :=
    TopologyByExample.Homeomorph.cechComplete_iff e
-- cgwh
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ↔ (CompactlyGeneratedSpace Y ∧ TopologyByExample.WeakHausdorffSpace Y) :=
    TopologyByExample.Homeomorph.cgwh_iff e
-- closed-discrete-continuum
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ↔ (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff e
-- closed-retracts
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ClosedRetracts X) ↔ (TopologyByExample.ClosedRetracts Y) :=
    TopologyByExample.Homeomorph.closedRetracts_iff e
-- coherent
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoherentSpace X) ↔ (TopologyByExample.CoherentSpace Y) :=
    TopologyByExample.Homeomorph.coherentSpace_iff e
-- collectionwise-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CollectionwiseHausdorffSpace X) ↔ (TopologyByExample.CollectionwiseHausdorffSpace Y) :=
    TopologyByExample.Homeomorph.collectionwiseHausdorff_iff e
-- collectionwise-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CollectionwiseNormalSpace X) ↔ (TopologyByExample.CollectionwiseNormalSpace Y) :=
    TopologyByExample.Homeomorph.collectionwiseNormal_iff e
-- compact-open-basis
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PrespectralSpace X) ↔ (PrespectralSpace Y) :=
    TopologyByExample.Homeomorph.prespectralSpace_iff e
-- compact-open-homeo-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactOpenHomeoGroup X) ↔ (TopologyByExample.CompactOpenHomeoGroup Y) :=
    TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff e
-- compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactSpace X) ↔ (CompactSpace Y) :=
    TopologyByExample.Homeomorph.compactSpace_iff e
-- complete-linearly-orderable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ↔ (∃ o : CompleteLinearOrder Y, @OrderTopology Y inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :=
    TopologyByExample.Homeomorph.completeLinearlyOrderable_iff e
-- completely-metrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.Homeomorph.isCompletelyMetrizableSpace_iff e
-- completely-normal-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X ∧ T2Space X) ↔ (CompletelyNormalSpace Y ∧ T2Space Y) :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.invariant e
-- completely-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X) ↔ (CompletelyNormalSpace Y) :=
    TopologyByExample.Homeomorph.completelyNormalSpace_iff e
-- completely-regular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X) ↔ (CompletelyRegularSpace Y) :=
    TopologyByExample.Homeomorph.completelyRegularSpace_iff e
-- connected-quasicomponents
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ConnectedQuasicomponents X) ↔ (TopologyByExample.ConnectedQuasicomponents Y) :=
    TopologyByExample.ConnectedQuasicomponents.invariant e
-- connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PreconnectedSpace X) ↔ (PreconnectedSpace Y) :=
    TopologyByExample.Homeomorph.preconnectedSpace_iff e
-- contains-beta-nat
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ContainsBetaNat X) ↔ (TopologyByExample.ContainsBetaNat Y) :=
    TopologyByExample.Homeomorph.containsBetaNat_iff e
-- continuum-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↔ (CompactSpace Y ∧ T2Space Y ∧ PreconnectedSpace Y) :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.invariant e
-- contractible
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ContractibleSpace X) ↔ (ContractibleSpace Y) :=
    TopologyByExample.Homeomorph.contractibleSpace_iff e
-- core-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoreCompactSpace X) ↔ (TopologyByExample.CoreCompactSpace Y) :=
    TopologyByExample.Homeomorph.coreCompactSpace_iff e
-- corson-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CorsonCompactSpace X) ↔ (TopologyByExample.CorsonCompactSpace Y) :=
    TopologyByExample.Homeomorph.corsonCompactSpace_iff e
-- cosmic
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ↔ ((RegularSpace Y ∧ T2Space Y) ∧ TopologyByExample.CountableNetwork Y) :=
    TopologyByExample.Networks.Cosmic.invariant e
-- countable-chain-condition
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Homeomorph.countableChainCondition_iff e
-- countable-dense-homogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ↔ (TopologyByExample.CountableDenseHomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff e
-- countable-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableDimensionalSpace X) ↔ (TopologyByExample.CountableDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.countableDimensionalSpace_iff e
-- countable-endomorphisms
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableEndomorphisms X) ↔ (TopologyByExample.CountableEndomorphisms Y) :=
    TopologyByExample.Homeomorph.countableEndomorphisms_iff e
-- countable-extent
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Homeomorph.countableExtent_iff e
-- countable-homeomorphism-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableHomeomorphismGroup X) ↔ (TopologyByExample.CountableHomeomorphismGroup Y) :=
    TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff e
-- countable-k-network
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableKNetwork X) ↔ (TopologyByExample.CountableKNetwork Y) :=
    TopologyByExample.CountableKNetwork.invariant e
-- countable-network
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableNetwork X) ↔ (TopologyByExample.CountableNetwork Y) :=
    TopologyByExample.CountableNetwork.invariant e
-- countable-pi-character
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablePiCharacter X) ↔ (TopologyByExample.CountablePiCharacter Y) :=
    TopologyByExample.CountablePiCharacter.congr e
-- countable-pi-weight
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablePiWeight X) ↔ (TopologyByExample.CountablePiWeight Y) :=
    TopologyByExample.CountablePiWeight.congr e
-- countable-sets-closed
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableSetsClosed X) ↔ (TopologyByExample.CountableSetsClosed Y) :=
    TopologyByExample.Homeomorph.countableSetsClosed_iff e
-- countable-spread
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountableSpread X) ↔ (TopologyByExample.CountableSpread Y) :=
    TopologyByExample.Homeomorph.countableSpread_iff e
-- countable-tightness
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablyTightSpace X) ↔ (TopologyByExample.CountablyTightSpace Y) :=
    TopologyByExample.Homeomorph.countablyTightSpace_iff e
-- countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Countable X) ↔ (Countable Y) :=
    TopologyByExample.Homeomorph.countable_iff e
-- countably-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CountablyCompactSpace X) ↔ (CountablyCompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyCompactSpace_iff e
-- countably-infinite
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Cardinal.mk X = Cardinal.aleph0) ↔ (Cardinal.mk Y = Cardinal.aleph0) :=
    TopologyByExample.Homeomorph.cardinalityAleph0_iff e
-- countably-metacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablyMetacompactSpace X) ↔ (TopologyByExample.CountablyMetacompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyMetacompactSpace_iff e
-- countably-paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CountablyParacompactSpace X) ↔ (TopologyByExample.CountablyParacompactSpace Y) :=
    TopologyByExample.Homeomorph.countablyParacompactSpace_iff e
-- cozero-complemented
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CozeroComplementedSpace X) ↔ (TopologyByExample.CozeroComplementedSpace Y) :=
    TopologyByExample.Homeomorph.cozeroComplementedSpace_iff e
-- cut-point-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CutPointSpace X) ↔ (TopologyByExample.CutPointSpace Y) :=
    TopologyByExample.Homeomorph.cutPointSpace_iff e
-- cw-complex
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CWComplexSpace X) ↔ (TopologyByExample.CWComplexSpace Y) :=
    TopologyByExample.Homeomorph.cwComplexSpace_iff e
-- d-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DSpace X) ↔ (TopologyByExample.DSpace Y) :=
    TopologyByExample.Homeomorph.dSpace_iff e
-- density-at-most-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ↔ (TopologyByExample.Cardinals.density Y ≤ Cardinal.continuum) :=
    TopologyByExample.SmallDensity.congr e
-- developable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Develop.Developable X) ↔ (TopologyByExample.Develop.Developable Y) :=
    TopologyByExample.Develop.dev_iff e
-- dieudonne-complete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DieudonneCompleteSpace X) ↔ (TopologyByExample.DieudonneCompleteSpace Y) :=
    TopologyByExample.Homeomorph.dieudonneComplete_iff e
-- dim-at-most-one
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DimAtMostOneSpace X) ↔ (TopologyByExample.DimAtMostOneSpace Y) :=
    TopologyByExample.Homeomorph.dimAtMostOneSpace_iff e
-- discrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (DiscreteTopology X) ↔ (DiscreteTopology Y) :=
    TopologyByExample.Homeomorph.discreteTopology_iff e
-- dispersion-free
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (¬ TopologyByExample.HasDispersionPoint X) ↔ (¬ TopologyByExample.HasDispersionPoint Y) :=
    TopologyByExample.Homeomorph.not_hasDispersionPoint_iff e
-- door
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DoorSpace X) ↔ (TopologyByExample.DoorSpace Y) :=
    TopologyByExample.DoorSpace.invariant e
-- dowker
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DowkerSpace (X)) ↔ (TopologyByExample.DowkerSpace (Y)) :=
    TopologyByExample.DowkerSpace.invariant e
-- dyadic
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.DyadicSpace X) ↔ (TopologyByExample.DyadicSpace Y) :=
    TopologyByExample.Homeomorph.dyadicSpace_iff e
-- eberlein-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.EberleinCompactSpace X) ↔ (TopologyByExample.EberleinCompactSpace Y) :=
    TopologyByExample.Homeomorph.eberleinCompactSpace_iff e
-- embeddable-in-euclidean-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.EuclideanEmbeddable X) ↔ (TopologyByExample.EuclideanEmbeddable Y) :=
    TopologyByExample.Homeomorph.euclideanEmbeddable_iff e
-- embeddable-in-real-line
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.EmbeddableInRealLine X) ↔ (TopologyByExample.EmbeddableInRealLine Y) :=
    TopologyByExample.Homeomorph.embeddableInRealLine_iff e
-- embedded-arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ArcConnectedSpace X) ↔ (TopologyByExample.ArcConnectedSpace Y) :=
    TopologyByExample.EmbeddedArcs.connected_iff e
-- embeds-in-w-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.EmbedsInWGroup X) ↔ (TopologyByExample.EmbedsInWGroup Y) :=
    TopologyByExample.EmbedsInWGroup.invariant e
-- empty-space-property
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (IsEmpty X) ↔ (IsEmpty Y) :=
    TopologyByExample.Homeomorph.isEmpty_iff e
-- euler-characteristic-zero
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.EulerCharacteristicZeroSpace X) ↔ (TopologyByExample.EulerCharacteristicZeroSpace Y) :=
    TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff e
-- extremally-disconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ExtremallyDisconnected X) ↔ (ExtremallyDisconnected Y) :=
    TopologyByExample.Homeomorph.extremallyDisconnected_iff e
-- f-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FSpace X) ↔ (TopologyByExample.FSpace Y) :=
    TopologyByExample.Homeomorph.fSpace_iff e
-- finite-cantor-bendixson-rank
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FiniteCantorBendixsonRankSpace X) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) :=
    TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff e
-- finite-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FiniteDimensionalSpace X) ↔ (TopologyByExample.FiniteDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.finiteDimensionalSpace_iff e
-- finite-fundamental-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FiniteFundamentalGroupSpace X) ↔ (TopologyByExample.FiniteFundamentalGroupSpace Y) :=
    TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff e
-- finite-homeomorphism-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FiniteHomeomorphismGroup X) ↔ (TopologyByExample.FiniteHomeomorphismGroup Y) :=
    TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff e
-- finite
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Finite X) ↔ (Finite Y) :=
    TopologyByExample.Homeomorph.finite_iff e
-- finitely-generated-fundamental-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) ↔ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Y) :=
    TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff e
-- finitely-generated-homology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FinitelyGeneratedHomologySpace X) ↔ (TopologyByExample.FinitelyGeneratedHomologySpace Y) :=
    TopologyByExample.Homeomorph.finitelyGeneratedHomologySpace_iff e
-- finitely-many-open-sets
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Finite (TopologicalSpace.Opens X)) ↔ (Finite (TopologicalSpace.Opens Y)) :=
    TopologyByExample.FiniteOpens.invariant e
-- finitely-many-orbits
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FinitelyManyOrbitsSpace X) ↔ (TopologyByExample.FinitelyManyOrbitsSpace Y) :=
    TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff e
-- first-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (FirstCountableTopology X) ↔ (FirstCountableTopology Y) :=
    TopologyByExample.Homeomorph.firstCountableTopology_iff e
-- fixed-point-property
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.FixedPointProperty X) ↔ (TopologyByExample.FixedPointProperty Y) :=
    TopologyByExample.Homeomorph.fixedPointProperty_iff e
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
-- gdelta-diagonal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (IsGδ (Set.diagonal X)) ↔ (IsGδ (Set.diagonal Y)) :=
    TopologyByExample.Homeomorph.gdeltaDiagonal_iff e
-- gdelta-points
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ x : X, IsGδ ({x} : Set X)) ↔ (∀ x : Y, IsGδ ({x} : Set Y)) :=
    TopologyByExample.Homeomorph.gdeltaPoints_iff e
-- gdelta-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.GDeltaSpace X) ↔ (TopologyByExample.GDeltaSpace Y) :=
    TopologyByExample.GDeltaSpace.invariant e
-- go-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.GeneralizedOrderedSpace X) ↔ (TopologyByExample.GeneralizedOrderedSpace Y) :=
    TopologyByExample.Homeomorph.generalizedOrdered_iff e
-- h-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.AdmitsHSpaceStructure X) ↔ (TopologyByExample.AdmitsHSpaceStructure Y) :=
    TopologyByExample.Homeomorph.admitsHSpaceStructure_iff e
-- has-closed-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasClosedPoint X) ↔ (TopologyByExample.HasClosedPoint Y) :=
    TopologyByExample.Homeomorph.hasClosedPoint_iff e
-- has-cofinite-topology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasCofiniteTopology X) ↔ (TopologyByExample.HasCofiniteTopology Y) :=
    TopologyByExample.HasCofiniteTopology.invariant e
-- has-countable-dispersion-set
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasCountableDispersionSet X) ↔ (TopologyByExample.HasCountableDispersionSet Y) :=
    TopologyByExample.Homeomorph.hasCountableDispersionSet_iff e
-- has-cut-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasCutPoint X) ↔ (TopologyByExample.HasCutPoint Y) :=
    TopologyByExample.Homeomorph.hasCutPoint_iff e
-- has-dispersion-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasDispersionPoint X) ↔ (TopologyByExample.HasDispersionPoint Y) :=
    TopologyByExample.Homeomorph.hasDispersionPoint_iff e
-- has-focal-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasFocalPoint X) ↔ (TopologyByExample.HasFocalPoint Y) :=
    TopologyByExample.Homeomorph.hasFocalPoint_iff e
-- has-generic-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasGenericPoint X) ↔ (TopologyByExample.HasGenericPoint Y) :=
    TopologyByExample.Homeomorph.hasGenericPoint_iff e
-- has-isolated-point
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasIsolatedPoint X) ↔ (TopologyByExample.HasIsolatedPoint Y) :=
    TopologyByExample.Homeomorph.hasIsolatedPoint_iff e
-- has-nontrivial-convergent-sequence
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HasNontrivialConvergentSequence X) ↔ (TopologyByExample.HasNontrivialConvergentSequence Y) :=
    TopologyByExample.Homeomorph.hasNontrivialConvergentSequence_iff e
-- hemicompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.Hemicompact X) ↔ (TopologyByExample.CompactTests.Hemicompact Y) :=
    TopologyByExample.CompactTests.hemi_iff e
-- hereditarily-collectionwise-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ↔ (TopologyByExample.HereditarilyCollectionwiseNormalSpace Y) :=
    TopologyByExample.Homeomorph.hereditaryCollectionwise_iff e
-- hereditarily-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilyConnectedSpace X) ↔ (TopologyByExample.HereditarilyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff e
-- hereditarily-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (HereditarilyLindelofSpace X) ↔ (HereditarilyLindelofSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff e
-- hereditarily-paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilyParacompactSpace X) ↔ (TopologyByExample.HereditarilyParacompactSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilyParacompactSpace_iff e
-- hereditarily-realcompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilyRealcompactSpace X) ↔ (TopologyByExample.HereditarilyRealcompactSpace Y) :=
    TopologyByExample.Homeomorph.hereditaryRealcompact_iff e
-- hereditarily-separable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HereditarilySeparableSpace X) ↔ (TopologyByExample.HereditarilySeparableSpace Y) :=
    TopologyByExample.Homeomorph.hereditarilySeparableSpace_iff e
-- homeomorphism-fixed-point-property
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HomeomorphismFixedPointProperty X) ↔ (TopologyByExample.HomeomorphismFixedPointProperty Y) :=
    TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff e
-- homogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.HomogeneousSpace X) ↔ (TopologyByExample.HomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.homogeneousSpace_iff e
-- hyperconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PreirreducibleSpace X) ↔ (PreirreducibleSpace Y) :=
    TopologyByExample.Homeomorph.preirreducibleSpace_iff e
-- indiscrete
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (IndiscreteTopology X) ↔ (IndiscreteTopology Y) :=
    TopologyByExample.Homeomorph.indiscreteTopology_iff e
-- k-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.CountableSubcover .compact X) ↔ (TopologyByExample.CoverGames.CountableSubcover .compact Y) :=
    TopologyByExample.CoverGames.countableSubcover_iff e
-- k-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ↔ (TopologyByExample.CoverGames.Wins .compact .fin .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- k-omega-1-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.KOmega false X) ↔ (TopologyByExample.CompactTests.KOmega false Y) :=
    TopologyByExample.CompactTests.omega_iff e
-- k-omega-3-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.KOmega true X) ↔ (TopologyByExample.CompactTests.KOmega true Y) :=
    TopologyByExample.CompactTests.omega_iff e
-- k-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .one .sequence X) ↔ (TopologyByExample.CoverGames.Wins .compact .one .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- k1-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.KOneHausdorff X) ↔ (TopologyByExample.CompactTests.KOneHausdorff Y) :=
    TopologyByExample.CompactTests.k1h_iff e
-- k1-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactlyCoherentSpace X) ↔ (CompactlyCoherentSpace Y) :=
    TopologyByExample.CompactTests.coherent_iff e
-- k2-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.KTwoHausdorff X) ↔ (TopologyByExample.CompactTests.KTwoHausdorff Y) :=
    TopologyByExample.CompactTests.k2h_iff e
-- k2-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactlyGeneratedSpace X) ↔ (CompactlyGeneratedSpace Y) :=
    TopologyByExample.Homeomorph.compactlyGenerated_iff e
-- k3-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CompactTests.KThree X) ↔ (TopologyByExample.CompactTests.KThree Y) :=
    TopologyByExample.CompactTests.three_iff e
-- kc-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.KCSpace X) ↔ (TopologyByExample.KCSpace Y) :=
    TopologyByExample.Homeomorph.kcSpace_iff e
-- kc-square
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.KCSquare X) ↔ (TopologyByExample.KCSquare Y) :=
    TopologyByExample.Homeomorph.kcSquare_iff e
-- lc-one
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.LCOne (X)) ↔ (TopologyByExample.LocalHomotopy.LCOne (Y)) :=
    TopologyByExample.LocalHomotopy.LCOne.congr e
-- lc
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyContractibleSpace (X)) ↔ (LocallyContractibleSpace (Y)) :=
    TopologyByExample.LocalHomotopy.lc_iff e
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
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↔ (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) :=
    TopologyByExample.Homeomorph.linearlyOrderable_iff e
-- locally-arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) ↔ (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff e
-- locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyCompactSpace X) ↔ (LocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.locallyCompactSpace_iff e
-- locally-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyConnectedSpace X) ↔ (LocallyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyConnectedSpace_iff e
-- locally-contractible
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) ↔ (TopologyByExample.LocalHomotopy.LocalContractible (Y)) :=
    TopologyByExample.LocalHomotopy.LocalContractible.congr e
-- locally-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyCountableSpace X) ↔ (TopologyByExample.LocallyCountableSpace Y) :=
    TopologyByExample.Homeomorph.locallyCountableSpace_iff e
-- locally-embedded-arc-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyArcConnectedSpace X) ↔ (TopologyByExample.LocallyArcConnectedSpace Y) :=
    TopologyByExample.EmbeddedArcs.local_iff e
-- locally-euclidean-half-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Variable true X) ↔ (TopologyByExample.LocalModels.Variable true Y) :=
    TopologyByExample.LocalModels.variable_iff e
-- locally-euclidean
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Variable false X) ↔ (TopologyByExample.LocalModels.Variable false Y) :=
    TopologyByExample.LocalModels.variable_iff e
-- locally-finite
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyFiniteSpace X) ↔ (TopologyByExample.LocallyFiniteSpace Y) :=
    TopologyByExample.Homeomorph.locallyFiniteSpace_iff e
-- locally-half-line
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ↔ (TopologyByExample.LocalModels.Charts Y (Set.Ici (0 : ℝ))) :=
    TopologyByExample.LocalModels.charts_iff e
-- locally-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyHausdorffSpace X) ↔ (TopologyByExample.LocallyHausdorffSpace Y) :=
    TopologyByExample.Homeomorph.locallyHausdorffSpace_iff e
-- locally-metrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyMetrizableSpace X) ↔ (TopologyByExample.LocallyMetrizableSpace Y) :=
    TopologyByExample.Homeomorph.locallyMetrizableSpace_iff e
-- locally-n-euclidean-half-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Fixed true X) ↔ (TopologyByExample.LocalModels.Fixed true Y) :=
    TopologyByExample.LocalModels.fixed_iff e
-- locally-n-euclidean
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Fixed false X) ↔ (TopologyByExample.LocalModels.Fixed false Y) :=
    TopologyByExample.LocalModels.fixed_iff e
-- locally-one-euclidean
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Charts X ℝ) ↔ (TopologyByExample.LocalModels.Charts Y ℝ) :=
    TopologyByExample.LocalModels.charts_iff e
-- locally-orderable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyOrderableSpace X) ↔ (TopologyByExample.LocallyOrderableSpace Y) :=
    TopologyByExample.Homeomorph.locallyOrderableSpace_iff e
-- locally-path-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (LocallyPathConnectedSpace X) ↔ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff e
-- locally-pseudometrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) ↔ (TopologyByExample.LocallyPseudoMetrizableSpace Y) :=
    TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff e
-- locally-relatively-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocallyRelativelyCompactSpace X) ↔ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff e
-- locally-simply-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.LocalSimple (X)) ↔ (TopologyByExample.LocalHomotopy.LocalSimple (Y)) :=
    TopologyByExample.LocalHomotopy.LocalSimple.congr e
-- markov-k-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .fin .current X) ↔ (TopologyByExample.CoverGames.Wins .compact .fin .current Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- markov-k-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .one .current X) ↔ (TopologyByExample.CoverGames.Wins .compact .one .current Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- markov-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .fin .current X) ↔ (TopologyByExample.CoverGames.Wins .point .fin .current Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- markov-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .one .current X) ↔ (TopologyByExample.CoverGames.Wins .point .one .current Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ↔ (TopologyByExample.CoverGames.Wins .point .fin .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- meta-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.MetaLindelofSpace X) ↔ (TopologyByExample.MetaLindelofSpace Y) :=
    TopologyByExample.Homeomorph.metaL_iff e
-- metacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.MetacompactSpace X) ↔ (TopologyByExample.MetacompactSpace Y) :=
    TopologyByExample.Homeomorph.metacompactSpace_iff e
-- metrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.MetrizableSpace X) ↔ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.Homeomorph.metrizableSpace_iff e
-- monotonically-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.MonotonicallyNormalSpace X) ↔ (TopologyByExample.MonotonicallyNormalSpace Y) :=
    TopologyByExample.Homeomorph.monotoneNormal_iff e
-- moore-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Develop.Moore X) ↔ (TopologyByExample.Develop.Moore Y) :=
    TopologyByExample.Develop.moore_iff e
-- noetherian
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.NoetherianSpace X) ↔ (TopologicalSpace.NoetherianSpace Y) :=
    TopologyByExample.Homeomorph.noetherianSpace_iff e
-- nondegenerate
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Nontrivial X) ↔ (Nontrivial Y) :=
    TopologyByExample.Homeomorph.nontrivial_iff e
-- normal-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (NormalSpace X ∧ T2Space X) ↔ (NormalSpace Y ∧ T2Space Y) :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.invariant e
-- normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (NormalSpace X) ↔ (NormalSpace Y) :=
    TopologyByExample.Homeomorph.normalSpace_iff e
-- nowhere-locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.NowhereLocallyCompactSpace X) ↔ (TopologyByExample.NowhereLocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff e
-- omega-bounded
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ s : Set X, s.Countable → IsCompact (closure s)) ↔ (∀ s : Set Y, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.Homeomorph.omegaBounded_iff e
-- omega-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.CountableSubcover .omega X) ↔ (TopologyByExample.CoverGames.CountableSubcover .omega Y) :=
    TopologyByExample.CoverGames.countableSubcover_iff e
-- omega-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ↔ (TopologyByExample.CoverGames.Wins .omega .fin .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- omega-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ↔ (TopologyByExample.CoverGames.Wins .omega .one .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- open-components
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.OpenComponents (X)) ↔ (TopologyByExample.LocalHomotopy.OpenComponents (Y)) :=
    TopologyByExample.LocalHomotopy.OpenComponents.congr e
-- open-orbits
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.OpenOrbitsSpace X) ↔ (TopologyByExample.OpenOrbitsSpace Y) :=
    TopologyByExample.Homeomorph.openOrbitsSpace_iff e
-- open-path-components
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
    TopologyByExample.LocalHomotopy.OpenPathComponents.congr e
-- ordinal-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.OrdinalTopologySpace X) ↔ (TopologyByExample.OrdinalTopologySpace Y) :=
    TopologyByExample.Homeomorph.ordinalTopology_iff e
-- p-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PSpace X) ↔ (TopologyByExample.PSpace Y) :=
    TopologyByExample.Homeomorph.pSpace_iff e
-- para-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ParaLindelofSpace X) ↔ (TopologyByExample.ParaLindelofSpace Y) :=
    TopologyByExample.Homeomorph.para_iff e
-- paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ParacompactSpace X) ↔ (ParacompactSpace Y) :=
    TopologyByExample.Homeomorph.paracompactSpace_iff e
-- partition-topology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PartitionTopologySpace X) ↔ (TopologyByExample.PartitionTopologySpace Y) :=
    TopologyByExample.Homeomorph.partitionTopology_iff e
-- path-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PathPreconnectedSpace X) ↔ (TopologyByExample.PathPreconnectedSpace Y) :=
    TopologyByExample.Homeomorph.pathPreconnectedSpace_iff e
-- perfectly-normal-t1
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X ∧ T1Space X) ↔ (PerfectlyNormalSpace Y ∧ T1Space Y) :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.invariant e
-- perfectly-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X) ↔ (PerfectlyNormalSpace Y) :=
    TopologyByExample.Homeomorph.perfectlyNormalSpace_iff e
-- polish
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↔ (TopologicalSpace.SeparableSpace Y ∧ TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.PropertyCombinations.Polish.invariant e
-- proximal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ProximalSpace X) ↔ (TopologyByExample.ProximalSpace Y) :=
    TopologyByExample.ProximalSpace.invariant e
-- pseudocompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PseudocompactSpace X) ↔ (TopologyByExample.PseudocompactSpace Y) :=
    TopologyByExample.Homeomorph.pseudocompactSpace_iff e
-- pseudometrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologicalSpace.PseudoMetrizableSpace X) ↔ (TopologicalSpace.PseudoMetrizableSpace Y) :=
    TopologyByExample.Homeomorph.pseudoMetrizable_iff e
-- pseudonormal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PseudonormalSpace X) ↔ (TopologyByExample.PseudonormalSpace Y) :=
    TopologyByExample.PseudonormalSpace.invariant e
-- pseudoradial
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RadialMore.Pseudo X) ↔ (TopologyByExample.RadialMore.Pseudo Y) :=
    TopologyByExample.RadialMore.pseudo_iff e
-- punctiform
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.PunctiformSpace X) ↔ (TopologyByExample.PunctiformSpace Y) :=
    TopologyByExample.Homeomorph.punctiformSpace_iff e
-- quasi-sober
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (QuasiSober X) ↔ (QuasiSober Y) :=
    TopologyByExample.Homeomorph.quasiSober_iff e
-- r0
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (R0Space X) ↔ (R0Space Y) :=
    TopologyByExample.Homeomorph.r0Space_iff e
-- r1
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (R1Space X) ↔ (R1Space Y) :=
    TopologyByExample.Homeomorph.r1_iff e
-- radial
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RadialSpace X) ↔ (TopologyByExample.RadialSpace Y) :=
    TopologyByExample.Homeomorph.radialSpace_iff e
-- rationally-acyclic
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RationallyAcyclicSpace X) ↔ (TopologyByExample.RationallyAcyclicSpace Y) :=
    TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff e
-- real-tvs-topology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RealVectorTopologySpace X) ↔ (TopologyByExample.RealVectorTopologySpace Y) :=
    TopologyByExample.Homeomorph.vectorTopology_iff e
-- realcompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RealcompactSpace X) ↔ (TopologyByExample.RealcompactSpace Y) :=
    TopologyByExample.Homeomorph.realcompactSpace_iff e
-- regular-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (RegularSpace X ∧ T2Space X) ↔ (RegularSpace Y ∧ T2Space Y) :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.invariant e
-- regular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (RegularSpace X) ↔ (RegularSpace Y) :=
    TopologyByExample.Homeomorph.regularSpace_iff e
-- rigid
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RigidSpace X) ↔ (TopologyByExample.RigidSpace Y) :=
    TopologyByExample.Homeomorph.rigidSpace_iff e
-- rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .one .sequence X) ↔ (TopologyByExample.CoverGames.Wins .point .one .sequence Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- scattered
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ScatteredSpace X) ↔ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.Homeomorph.scatteredSpace_iff e
-- scott
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ScottTopologySpace X) ↔ (TopologyByExample.ScottTopologySpace Y) :=
    TopologyByExample.Homeomorph.scottTopologySpace_iff e
-- second-category
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (¬ IsMeagre (Set.univ : Set X)) ↔ (¬ IsMeagre (Set.univ : Set Y)) :=
    TopologyByExample.Homeomorph.secondCategory_iff e
-- second-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SecondCountableTopology X) ↔ (SecondCountableTopology Y) :=
    TopologyByExample.Homeomorph.secondCountableTopology_iff e
-- semi-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SemiHausdorffSpace X) ↔ (TopologyByExample.SemiHausdorffSpace Y) :=
    TopologyByExample.SemiHausdorffSpace.invariant e
-- semilocally-contractible
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.SemiContractible (X)) ↔ (TopologyByExample.LocalHomotopy.SemiContractible (Y)) :=
    TopologyByExample.LocalHomotopy.SemiContractible.congr e
-- semilocally-simply-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.SemiSimple (X)) ↔ (TopologyByExample.LocalHomotopy.SemiSimple (Y)) :=
    TopologyByExample.LocalHomotopy.SemiSimple.congr e
-- semimetrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Develop.Semi X) ↔ (TopologyByExample.Develop.Semi Y) :=
    TopologyByExample.Develop.semi_iff e
-- semiregular
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SemiregularSpace X) ↔ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.Homeomorph.semiregularSpace_iff e
-- separable-compression
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SeparableCompression X) ↔ (TopologyByExample.SeparableCompression Y) :=
    TopologyByExample.Homeomorph.separableCompression_iff e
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
-- shrinking
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ShrinkingSpace X) ↔ (TopologyByExample.ShrinkingSpace Y) :=
    TopologyByExample.Homeomorph.shrinking_iff e
-- sigma-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SigmaCompactSpace X) ↔ (SigmaCompactSpace Y) :=
    TopologyByExample.Homeomorph.sigmaCompactSpace_iff e
-- sigma-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RadialMore.SigmaConnected X) ↔ (TopologyByExample.RadialMore.SigmaConnected Y) :=
    TopologyByExample.RadialMore.sigma_iff e
-- sigma-locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↔ (SigmaCompactSpace Y ∧ WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.sigmaLocallyCompact_iff e
-- sigma-locally-finite-base
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SigmaLocallyFiniteBase X) ↔ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
    TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff e
-- sigma-locally-finite-k-network
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) ↔ (TopologyByExample.SigmaLocallyFiniteKNetwork Y) :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.invariant e
-- sigma-locally-finite-network
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) ↔ (TopologyByExample.SigmaLocallyFiniteNetwork Y) :=
    TopologyByExample.SigmaLocallyFiniteNetwork.invariant e
-- sigma-relatively-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.SigmaRelative X) ↔ (TopologyByExample.CoverGames.SigmaRelative Y) :=
    TopologyByExample.CoverGames.sigmaRelative_iff e
-- sigma-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) ↔ ((RegularSpace Y ∧ T2Space Y) ∧ TopologyByExample.SigmaLocallyFiniteNetwork Y) :=
    TopologyByExample.Networks.Sigma.invariant e
-- simply-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SimplyConnectedSpace X) ↔ (SimplyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.simplyConnectedSpace_iff e
-- sober
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SoberSpace X) ↔ (TopologyByExample.SoberSpace Y) :=
    TopologyByExample.Homeomorph.soberSpace_iff e
-- spectral
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (SpectralSpace X) ↔ (SpectralSpace Y) :=
    TopologyByExample.Spectral.invariant e
-- stone-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ↔ (CompactSpace Y ∧ T2Space Y ∧ TotallyDisconnectedSpace Y) :=
    TopologyByExample.PropertyCombinations.StoneSpace.invariant e
-- stonean
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ↔ (CompactSpace Y ∧ T2Space Y ∧ ExtremallyDisconnected Y) :=
    TopologyByExample.PropertyCombinations.Stonean.invariant e
-- strategically-k-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .fin .history X) ↔ (TopologyByExample.CoverGames.Wins .compact .fin .history Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- strategically-k-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .compact .one .history X) ↔ (TopologyByExample.CoverGames.Wins .compact .one .history Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- strategically-menger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .fin .history X) ↔ (TopologyByExample.CoverGames.Wins .point .fin .history Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- strategically-rothberger
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.CoverGames.Wins .point .one .history X) ↔ (TopologyByExample.CoverGames.Wins .point .one .history Y) :=
    TopologyByExample.CoverGames.wins_iff e
-- strongly-2-homogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyTwoHomogeneousSpace X) ↔ (TopologyByExample.StronglyTwoHomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff e
-- strongly-choquet
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyChoquetSpace X) ↔ (TopologyByExample.StronglyChoquetSpace Y) :=
    TopologyByExample.StronglyChoquetSpace.invariant e
-- strongly-collectionwise-normal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyCollectionwiseNormalSpace X) ↔ (TopologyByExample.StronglyCollectionwiseNormalSpace Y) :=
    TopologyByExample.Homeomorph.stronglyCollectionwise_iff e
-- strongly-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyConnectedSpace X) ↔ (TopologyByExample.StronglyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.stronglyConnectedSpace_iff e
-- strongly-kc
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyKCSpace X) ↔ (TopologyByExample.StronglyKCSpace Y) :=
    TopologyByExample.Homeomorph.stronglyKCSpace_iff e
-- strongly-locally-homogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyLocallyHomogeneousSpace X) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff e
-- strongly-paracompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyParacompactSpace X) ↔ (TopologyByExample.StronglyParacompactSpace Y) :=
    TopologyByExample.Homeomorph.strong_iff e
-- strongly-zero-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.StronglyZeroDimensionalSpace X) ↔ (TopologyByExample.StronglyZeroDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.stronglyZeroDimensional_iff e
-- submetacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SubmetacompactSpace X) ↔ (TopologyByExample.SubmetacompactSpace Y) :=
    TopologyByExample.Homeomorph.submeta_iff e
-- submetrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SubmetrizableSpace X) ↔ (TopologyByExample.SubmetrizableSpace Y) :=
    TopologyByExample.Homeomorph.submetrizableSpace_iff e
-- subparacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.SubparacompactSpace X) ↔ (TopologyByExample.SubparacompactSpace Y) :=
    TopologyByExample.Homeomorph.subpara_iff e
-- subsingleton
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (Subsingleton X) ↔ (Subsingleton Y) :=
    TopologyByExample.Homeomorph.subsingleton_iff e
-- symmetrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.Develop.Symmetrizable X) ↔ (TopologyByExample.Develop.Symmetrizable Y) :=
    TopologyByExample.Develop.symm_iff e
-- t-d
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TDSpace X) ↔ (TopologyByExample.TDSpace Y) :=
    TopologyByExample.Homeomorph.tdSpace_iff e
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
-- topological-manifold-with-boundary
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Manifold true X) ↔ (TopologyByExample.LocalModels.Manifold true Y) :=
    TopologyByExample.LocalModels.manifold_iff e
-- topological-manifold
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalModels.Manifold false X) ↔ (TopologyByExample.LocalModels.Manifold false Y) :=
    TopologyByExample.LocalModels.manifold_iff e
-- toronto
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TorontoSpace X) ↔ (TopologyByExample.TorontoSpace Y) :=
    TopologyByExample.TorontoSpace.invariant e
-- torsion-free-fundamental-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
    TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff e
-- torsion-free-homology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TorsionFreeHomologySpace X) ↔ (TopologyByExample.TorsionFreeHomologySpace Y) :=
    TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff e
-- torsion-homeomorphism-group
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TorsionHomeomorphismGroup X) ↔ (TopologyByExample.TorsionHomeomorphismGroup Y) :=
    TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff e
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
-- trivial-first-homology
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.TrivialFirstHomologySpace X) ↔ (TopologyByExample.TrivialFirstHomologySpace Y) :=
    TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff e
-- tychonoff-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X ∧ T2Space X) ↔ (CompletelyRegularSpace Y ∧ T2Space Y) :=
    TopologyByExample.PropertyCombinations.Tychonoff.invariant e
-- ultraconnected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UltraconnectedSpace X) ↔ (TopologyByExample.UltraconnectedSpace Y) :=
    TopologyByExample.Homeomorph.ultraconnectedSpace_iff e
-- ultrametrizable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UltrametrizableSpace X) ↔ (TopologyByExample.UltrametrizableSpace Y) :=
    TopologyByExample.Homeomorph.ultrametrizable_iff e
-- ultranormal
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UltranormalSpace X) ↔ (TopologyByExample.UltranormalSpace Y) :=
    TopologyByExample.Homeomorph.ultranormal_iff e
-- ultraparacompact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UltraparacompactSpace X) ↔ (TopologyByExample.UltraparacompactSpace Y) :=
    TopologyByExample.Homeomorph.ultra_iff e
-- unique-path-class
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (IsEmpty X ∨ SimplyConnectedSpace X) ↔ (IsEmpty Y ∨ SimplyConnectedSpace Y) :=
    TopologyByExample.Homeomorph.uniquePathClass_iff e
-- unique-sequential-limits
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UniqueSequentialLimitsSpace X) ↔ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
    TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff e
-- uniquely-homogeneous
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.UniquelyHomogeneousSpace X) ↔ (TopologyByExample.UniquelyHomogeneousSpace Y) :=
    TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff e
-- urysohn
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (T25Space X) ↔ (T25Space Y) :=
    TopologyByExample.Homeomorph.t25Space_iff e
-- w-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WSpace X) ↔ (TopologyByExample.WSpace Y) :=
    TopologyByExample.WSpace.invariant e
-- weak-hausdorff
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WeakHausdorffSpace X) ↔ (TopologyByExample.WeakHausdorffSpace Y) :=
    TopologyByExample.Homeomorph.weakHausdorff_iff e
-- weakly-contractible
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.WeakContractible (X)) ↔ (TopologyByExample.LocalHomotopy.WeakContractible (Y)) :=
    TopologyByExample.LocalHomotopy.WeakContractible.congr e
-- weakly-first-countable
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RadialMore.Weak X) ↔ (TopologyByExample.RadialMore.Weak Y) :=
    TopologyByExample.RadialMore.weak_iff e
-- weakly-infinite-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WeaklyInfiniteDimensionalSpace X) ↔ (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff e
-- weakly-lindelof
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WeaklyLindelofSpace X) ↔ (TopologyByExample.WeaklyLindelofSpace Y) :=
    TopologyByExample.WeaklyLindelofSpace.invariant e
-- weakly-locally-compact
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (WeaklyLocallyCompactSpace X) ↔ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff e
-- weakly-locally-contractible
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ↔ (TopologyByExample.LocalHomotopy.WeakLocalContractible (Y)) :=
    TopologyByExample.LocalHomotopy.WeakLocalContractible.congr e
-- weakly-locally-simply-connected
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) ↔ (TopologyByExample.LocalHomotopy.WeakLocalSimple (Y)) :=
    TopologyByExample.LocalHomotopy.WeakLocalSimple.congr e
-- weight-at-most-c
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WeightAtMostContinuum X) ↔ (TopologyByExample.WeightAtMostContinuum Y) :=
    TopologyByExample.Homeomorph.weightAtMostContinuum_iff e
-- well-based
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.RadialMore.WellBased X) ↔ (TopologyByExample.RadialMore.WellBased Y) :=
    TopologyByExample.RadialMore.well_iff e
-- well-filtered
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.WellFilteredSpace X) ↔ (TopologyByExample.WellFilteredSpace Y) :=
    TopologyByExample.Homeomorph.wellFilteredSpace_iff e
-- zero-dimensional
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (ZeroDimensionalSpace X) ↔ (ZeroDimensionalSpace Y) :=
    TopologyByExample.Homeomorph.zeroDimensionalSpace_iff e
-- zero-set-f-space
example {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (TopologyByExample.ZeroSetFSpace X) ↔ (TopologyByExample.ZeroSetFSpace Y) :=
    TopologyByExample.Homeomorph.zeroSetFSpace_iff e

/-! ## Properties defined in prose by an equivalent form: the equivalence lemmas exist -/

-- almost-discrete
example := @TopologyByExample.almostDiscreteSpace_iff
-- anticompact
example := @TopologyByExample.anticompactSpace_iff
-- cech-complete
example := @TopologyByExample.CechCompleteSpace.isGδ_range
example := @TopologyByExample.CechCompleteSpace.of_isGδ_range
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
-- has-focal-point
example := @TopologyByExample.HasFocalPoint.iff_unique_nhds
-- has-generic-point
example := @TopologyByExample.HasGenericPoint.iff_dense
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
-- open-components
example := @TopologyByExample.LocalHomotopy.components_iff
-- open-path-components
example := @TopologyByExample.LocalHomotopy.paths_iff
-- p-space
example := @TopologyByExample.pSpace_iff
-- paracompact
example := @TopologyByExample.paracompactSpace_iff_sets
-- path-connected
example := @TopologyByExample.pathPreconnectedSpace_iff
example := @TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace
-- pseudocompact
example := @TopologyByExample.pseudocompactSpace_iff
-- r0
example := @specializes_iff_mem_closure
-- radial
example := @TopologyByExample.exists_wellOrdered_subset_of_net
example := @TopologyByExample.RadialSpace.of_net
-- realcompact
example := @TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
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
-- unique-path-class
example := @TopologyByExample.uniquePathClass_iff
-- urysohn
example := @exists_nhds_disjoint_closure
example := @TopologyByExample.t25Space_of_exists_nhds_disjoint_closure
-- zero-dimensional
example := @zeroDimensionalSpace_iff_isTopologicalBasis_isClopen

/-! ## Axioms beyond ZFC: each statement is a `Prop` (consistency is not formalised) -/

-- binary-souslin-tree
example : Prop :=
    TopologyByExample.SuslinLine.ExistsBinarySouslinTree
-- bounding-number-aleph-one
example : Prop :=
    TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1
-- ch
example : Prop :=
    Cardinal.continuum.{0} = Cardinal.aleph 1
-- club-guessing-star
example : Prop :=
    TopologyByExample.OrdinalCombinatorics.ClubGuessingStar
-- continuum-above-aleph-two
example : Prop :=
    (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum
-- continuum-aleph-two
example : Prop :=
    Cardinal.continuum.{0} = Cardinal.aleph 2
-- continuum-at-least-aleph-omega
example : Prop :=
    Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum
-- continuum-power-aleph-one
example : Prop :=
    2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum
-- diamond-for-stationary-systems
example : Prop :=
    TopologyByExample.OrdinalCombinatorics.DiamondForStationarySystems
-- diamond
example : Prop :=
    TopologyByExample.OrdinalCombinatorics.Diamond
-- gch
example : Prop :=
    TopologyByExample.Cardinals.GCH.{u}
-- martins-axiom-aleph-one
example : Prop :=
    TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
-- martins-axiom-sigma-centred
example : Prop :=
    TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull
-- nsv-tower
example : Prop :=
    TopologyByExample.OrdinalCombinatorics.ExistsNSVTower
-- oca
example : Prop :=
    TopologyByExample.SetTheory.OCA
-- pfa
example : Prop :=
    TopologyByExample.SetTheory.PFA
-- power-continuum-at-least-aleph-omega
example : Prop :=
    Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum
-- pseudo-intersection-number-continuum
example : Prop :=
    TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum
-- sigma-centred-nsv-tower
example : Prop :=
    TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower
-- splitting-number-aleph-one
example : Prop :=
    TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1
-- tower-number-aleph-one
example : Prop :=
    TopologyByExample.towerNumber = Cardinal.aleph 1
-- tower-number-continuum
example : Prop :=
    TopologyByExample.towerNumber = Cardinal.continuum
-- vidnyanszky-coanalytic-induction
example : Prop :=
    TopologyByExample.VidnyanszkyCoanalyticInduction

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

-- alexandroff-duplicate
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.AlexandroffDuplicate X) :=
    inferInstance
-- attached-lines
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.AttachedLines X) :=
    inferInstance
-- closed-extension
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- cocountable-copies
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.CocountableCopies X) :=
    inferInstance
-- cofinite-point
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.CofinitePoint X) :=
    inferInstance
-- cofinite-refinement
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.CofiniteRefinement X) :=
    inferInstance
-- countable-power
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (ℕ → X) :=
    inferInstance
-- finite-support-extension
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.FiniteSupportExtension X) :=
    inferInstance
-- indiscrete-loop-blowup
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.IndiscreteLoopBlowUp X) :=
    inferInstance
-- indiscrete-tail-blowup
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.IndiscreteTailBlowUp X) :=
    inferInstance
-- interval-fan
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.IntervalFan X) :=
    inferInstance
-- one-point-compactification
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (OnePoint X) :=
    inferInstance
-- open-extension
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.OpenExtension X) :=
    inferInstance
-- pathless-cone
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.PathlessCone X) :=
    inferInstance
-- point-star
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.PointStar X) :=
    inferInstance
-- pointwise-function-space
noncomputable example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (TopologyByExample.PointwiseFunctionSpace X Y) :=
    inferInstance
-- prime-open-filters
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.OpenSpectrum X) :=
    inferInstance
-- product
noncomputable example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (X × Y) :=
    inferInstance
-- smyth-powerdomain
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.SmythPowerdomain X) :=
    inferInstance
-- sum
noncomputable example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (X ⊕ Y) :=
    inferInstance
-- two-pole-extension
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.TwoPoleExtension X) :=
    inferInstance
-- uniform-cone
noncomputable example (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (TopologyByExample.UniformCone X) :=
    inferInstance
-- wedge
noncomputable example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    TopologicalSpace (TopologyByExample.ClosedPointWedge X Y) :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Core
