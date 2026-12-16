/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.ForbiddenTriples.Generated.Rules
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcObstructions
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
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
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FactorTransfers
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamZfcHarvest
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MengerSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PengOffsets
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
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
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaBasisProduct
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteNormal
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Realizations of the signed pairs

Generated by `notes/forbidden-triples/generate.py`. Edit the input and regenerate.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

-- The generator spells out every property and retains uniform template binders.
set_option linter.style.longLine false
set_option linter.style.whitespace false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.style.nameCheck false
set_option maxRecDepth 10000

universe u

open Set Filter Topology Cardinal

namespace TopologyByExample.ForbiddenTriples

private theorem «construction_induced.subsingleton-characterisation.t1.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    T1Space X := by
  have s1 : T1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    exact v_t1
  have s2 : T1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    exact v_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.2-markov-menger-implies-strategically-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) ↦ (TopologyByExample.CoverGames.Wins.history h1 : TopologyByExample.CoverGames.Wins .point .fin .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.admits-group-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] ↦ (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] ↦ (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-implies-b-space» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (TopologyByExample.bSpace_of_alexandrovDiscrete : TopologyByExample.BSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-implies-p-space» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (TopologyByExample.alexandrov_pSpace : TopologyByExample.PSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-door» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.DoorSpace.of_almostDiscrete : TopologyByExample.DoorSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-not-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.AlmostDiscreteSpace.not_discreteTopology : ¬(DiscreteTopology X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-not-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.almostDiscrete_not_openOrbits : ¬(TopologyByExample.OpenOrbitsSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-implies-coherent» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] ↦ (TopologyByExample.coherentSpace_of_anticompactSpace : TopologyByExample.CoherentSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-t1-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-t2-implies-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.b-space-implies-c-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BSpace X] ↦ (TopologyByExample.cSpace_of_bSpace : TopologyByExample.CSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.basically-disconnected-implies-zero-set-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] ↦ (TopologyByExample.basicallyDisconnected_zeroSetF : TopologyByExample.ZeroSetFSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.biconnected-not-t0-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) ↦ (TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2 : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.bihomogeneous-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ↦ (TopologyByExample.BelowMeasurable.two_continuum h1 : TopologyByExample.BelowMeasurable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk X < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cgwh-implies-weak-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ↦ (TopologyByExample.weakHausdorff_of_cgwh h1 : TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ↦ (TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1 : ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.closed-retracts-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] ↦ (TopologyByExample.t1_of_closedRetracts : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.PolishSpaces.compact_embeddableInRealLine_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (inferInstance : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-omega-bounded» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (fun _ _ ↦ isClosed_closure.isCompact : ∀ s : Set X, s.Countable → IsCompact (closure s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (inferInstance : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] ↦ (TopologyByExample.exists_completeLinearOrder_of_compactSpace h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-sober-coherent-compact-open-basis-implies-spectral» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] ↦ (TopologyByExample.Spectral.of_coherent : SpectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-ultraconnected-implies-has-focal-point» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.HasFocalPoint.of_compact : TopologyByExample.HasFocalPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-metrizable-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] ↦ (TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] ↦ (inferInstance : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] ↦ (TopologyByExample.realcompactSpace_of_lindelofSpace : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-perfectly-normal-t1» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] ↦ (TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro : PerfectlyNormalSpace X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-regular-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-countable-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] ↦ (TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_connected : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-linearly-orderable-has-cut-point» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3 : TopologyByExample.HasCutPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-totally-disconnected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.discreteTopology_of_preconnectedSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-zero-dimensional-implies-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.indiscreteTopology_of_preconnectedSpace : IndiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.t1.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.t1.True» : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-acyclic» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.CWComplexes.contractible_acyclic : TopologyByExample.AcyclicSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-rationally-acyclic» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.CWComplexes.contractible_rationallyAcyclic : TopologyByExample.RationallyAcyclicSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-weakly-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.LocalHomotopy.weakContractible_of_contractible : TopologyByExample.LocalHomotopy.WeakContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.contractible-implies-weakly-locally-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [ContractibleSpace X] ↦ (TopologyByExample.LocalHomotopy.weak_of_contractible : TopologyByExample.LocalHomotopy.WeakLocalContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-arc-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk X < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CountableNetwork.of_countable : TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.hereditarilyLindelofSpace_of_countable : HereditarilyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-locally-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.LocallyCountableSpace.of_countable : TopologyByExample.LocallyCountableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-markov-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-k-network-implies-countable-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] ↦ (TopologyByExample.CountableKNetwork.network : TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-locally-compact-t2-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] ↦ (TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2 : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-network-implies-sigma-locally-finite-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.SigmaLocallyFiniteNetwork.of_countable : TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-not-discrete-not-cdh» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) ↦ (TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-pi-weight-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] ↦ (TopologyByExample.CountablePiWeight.separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-scott-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-limit-point-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-meta-lindelof-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] ↦ (TopologyByExample.compactSpace_of_meta : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-submetacompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] ↦ (TopologyByExample.compactSpace_of_submeta : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-compact-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_t2 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] (h5 : ¬(Subsingleton X)) ↦ (TopologyByExample.CWComplexes.cw_connected_abPi1_tfH_not_subsingleton_tfPi1 h5 : TopologyByExample.TorsionFreeFundamentalGroupSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] (h5 : ¬(Subsingleton X)) ↦ (TopologyByExample.CWComplexes.cw_connected_finite_torsionFree_not_subsingleton_simplyConnected h5 : SimplyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.d-space-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] ↦ (TopologyByExample.t0Space_of_dSpace : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.developable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] ↦ (TopologyByExample.Develop.first : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.developable-t1-implies-semimetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] ↦ (TopologyByExample.Develop.semi : TopologyByExample.Develop.Semi X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-countable-dense-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-cw-complex» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.CWComplexes.discrete_cwComplexSpace : TopologyByExample.CWComplexSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-partition-topology» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-ultrametrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-indiscrete-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] ↦ (subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩ : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dispersion-free-implies-not-has-dispersion-point» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬ TopologyByExample.HasDispersionPoint X) ↦ (‹¬ TopologyByExample.HasDispersionPoint X› : ¬(TopologyByExample.HasDispersionPoint X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dispersion-point-implies-biconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] ↦ (inferInstance : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.door-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] ↦ (TopologyByExample.DoorSpace.t0 : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.EuclideanEmbeddable.of_real_line : TopologyByExample.EuclideanEmbeddable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeddable-in-real-line-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] ↦ (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embedded-arc-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] ↦ (TopologyByExample.EmbeddedArcs.arc : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeds-in-w-group-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] ↦ (TopologyByExample.EmbedsInWGroup.completelyRegular : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeds-in-w-group-implies-w-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] ↦ (TopologyByExample.EmbedsInWGroup.wSpace : TopologyByExample.WSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.empty-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [IsEmpty X] ↦ (inferInstance : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (Finite.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-countable-endomorphisms» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.countableEndomorphisms_of_finite : TopologyByExample.CountableEndomorphisms X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-locally-finite» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.LocallyFiniteSpace.of_finite : TopologyByExample.LocallyFiniteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-scott» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.finite_scottTopologySpace : TopologyByExample.ScottTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (inferInstance : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-t0-implies-finite-cantor-bendixson-rank» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] [T0Space X] ↦ (TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space : TopologyByExample.FiniteCantorBendixsonRankSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (inferInstance : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fixed-point-property-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] ↦ (TopologyByExample.fixedPointProperty_t0Space : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-t1-implies-fully-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] ↦ (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.gdelta-diagonal-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) ↦ (TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1 : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.gdelta-points-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) ↦ (TopologyByExample.t1Space_of_gdeltaPoints h1 : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.gdelta-space-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] ↦ (TopologyByExample.GDeltaSpace.r0 : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.go-space-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] ↦ (TopologyByExample.t2_of_go : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.has-cut-point-implies-at-least-three-points» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] ↦ (TopologyByExample.SmallCardinalities.three_of_hasCutPoint : 3 ≤ Cardinal.mk X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hausdorff-path-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hemicompact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.hemi_sigma : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-realcompact-implies-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] ↦ (TopologyByExample.realcompact_of_hereditary : TopologyByExample.RealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-implies-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.homogeneous_openOrbits : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-scattered-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.PolishSpaces.homogeneous_scattered_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] ↦ (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-extremally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.extremallyDisconnected_of_preirreducibleSpace : ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-semiregular-implies-indiscrete» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.SemiregularSpace X] ↦ (TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace : IndiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.IndiscreteTopology.preconnectedSpace : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-hyperconnected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.indiscrete_noetherianSpace : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-partition-topology» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.PartitionTopologySpace.of_indiscrete : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-strongly-2-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.indiscrete_stronglyTwoHomogeneous : TopologyByExample.StronglyTwoHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-strongly-locally-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.indiscrete_stronglyLocallyHomogeneous : TopologyByExample.StronglyLocallyHomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-ultraconnected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] ↦ (TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure : TopologyByExample.AdmitsTopologicalGroupStructure X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-nontrivial-implies-not-has-closed-point» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Subsingleton X)) ↦ (TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint h2 : ¬(TopologyByExample.HasClosedPoint X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.IndiscreteTopology.perfectlyNormalSpace : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-t0-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] ↦ (subsingleton_iff_indiscreteTopology.2 inferInstance : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k-omega-1-space-implies-k1-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) ↦ (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.omega_strong h1 : TopologyByExample.CompactTests.KOmega true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k-omega-1-space-t1-implies-hemicompact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] ↦ (TopologyByExample.CompactTests.omega_hemi h1 : TopologyByExample.CompactTests.Hemicompact X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-hausdorff-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] ↦ (TopologyByExample.CompactTests.k1h_kc : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.one_hemi_omega : TopologyByExample.CompactTests.KOmega false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-hausdorff-implies-unique-sequential-limits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] ↦ (TopologyByExample.CompactTests.k2h_us : TopologyByExample.UniqueSequentialLimitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-space-implies-k1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyGeneratedSpace X] ↦ (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-implies-unique-sequential-limits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lc-one-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-implies-weakly-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-implies-locally-orderable» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.t2Space_of_exists_linearOrder h1 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2 : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-embedded-arc-connected-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] ↦ (TopologyByExample.EmbeddedArcs.local_t1 : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-finite-implies-quasi-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] ↦ (TopologyByExample.LocallyFiniteSpace.quasiSober : QuasiSober X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ↦ (TopologyByExample.LocalModels.half_fixed h1 : TopologyByExample.LocalModels.Fixed true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-hausdorff-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] ↦ (TopologyByExample.LocallyHausdorffSpace.t1 : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-metrizable-implies-locally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyMetrizableSpace.locally_hausdorff : TopologyByExample.LocallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] ↦ (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold true X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-implies-locally-euclidean» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) ↦ (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) ↦ (TopologyByExample.LocalModels.real_fixed h1 : TopologyByExample.LocalModels.Fixed false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-orderable-implies-locally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] ↦ (TopologyByExample.LocallyOrderableSpace.locally_hausdorff : TopologyByExample.LocallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-path-connected-implies-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] ↦ (inferInstance : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-pseudometrizable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] ↦ (TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-pseudometrizable-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] ↦ (TopologyByExample.LocallyPseudoMetrizableSpace.r0 : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-simply-connected-implies-lc-one» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) ↦ (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.markov-menger-implies-2-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) ↦ (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.markov-rothberger-implies-strategically-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) ↦ (TopologyByExample.CoverGames.Wins.strategic h1 : TopologyByExample.CoverGames.Wins .point .one .history X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.menger-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) ↦ (TopologyByExample.CoverGames.menger_lindelof h1 : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-developable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace : TopologyByExample.SigmaLocallyFiniteBase X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.monotonically-normal-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] ↦ (TopologyByExample.t1_of_monotoneNormal : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.noetherian-implies-compact-open-basis» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] ↦ (inferInstance : PrespectralSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-paracompact-implies-fully-t4» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] ↦ (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.omega-menger-implies-omega-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) ↦ (TopologyByExample.CoverGames.Wins.countable h1 : TopologyByExample.CoverGames.CountableSubcover .omega X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.omega-rothberger-implies-omega-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) ↦ (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (inferInstance : ((CompactSpace (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-has-countable-dispersion-set» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun _ ↦ TopologyByExample.CoreOnePointTransfers.hasCountableDispersionSet_of_onePoint : ((TopologyByExample.HasCountableDispersionSet (OnePoint X)) → (TopologyByExample.HasCountableDispersionSet X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-not-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc : ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-t2» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩ : ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-t1-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] ↦ (TopologyByExample.anticompactSpace_of_pSpace_of_t1Space : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.partition-topology-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] ↦ (TopologyByExample.PartitionTopologySpace.alexandrov : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.partition-topology-implies-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] ↦ (TopologyByExample.PartitionTopologySpace.pseudoMetrizable : TopologicalSpace.PseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.path-connected-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (inferInstance : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.path-connected-implies-open-path-components» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.paths_of_connected : TopologyByExample.LocalHomotopy.OpenPathComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.path-connected-implies-sigma-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.RadialMore.path : TopologyByExample.RadialMore.SigmaConnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (inferInstance : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-embeddable-in-euclidean-space» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.EuclideanEmbeddable.prod : ((TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.EuclideanEmbeddable Y) → (TopologyByExample.EuclideanEmbeddable (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-line-and-half-line-charts» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.LocalModels.prod_half : ((TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts Y (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (X × Y))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-metrizable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.metrizableSpace_prod_iff : (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-metrizable.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] ↦ (inferInstance : TopologicalSpace.MetrizableSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-not-has-countable-dispersion-set-left» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left (not_or.mp h').1 (not_or.mp h').2 h : ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (Countable X) ∨ (TotallyDisconnectedSpace Y)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-regular» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.regularSpace_prod_iff : (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-regular.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] ↦ (inferInstance : RegularSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-second-countable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] ↦ (inferInstance : SecondCountableTopology (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-sigma-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.sigmaCompactSpace_prod_iff : (SigmaCompactSpace (X × Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-sigma-compact.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SigmaCompactSpace X] [SigmaCompactSpace Y] ↦ (inferInstance : SigmaCompactSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-sigma-locally-finite-base» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.sigmaLocallyFiniteBase_prod_iff : (TopologyByExample.SigmaLocallyFiniteBase (X × Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-sigma-locally-finite-base.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.SigmaLocallyFiniteBase Y] ↦ (TopologyByExample.sigmaLocallyFiniteBase_prod : TopologyByExample.SigmaLocallyFiniteBase (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t1» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.t1Space_prod_iff : (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t1.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] ↦ (inferInstance : T1Space (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t2» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.t2Space_prod_iff : (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t2.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] ↦ (inferInstance : T2Space (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-unique-sequential-limits» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.Factors.Product.unique_iff : (TopologyByExample.UniqueSequentialLimitsSpace (X × Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-unique-sequential-limits.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.UniqueSequentialLimitsSpace Y] ↦ (TopologyByExample.Factors.Product.unique : TopologyByExample.UniqueSequentialLimitsSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-weakly-locally-compact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.weaklyLocallyCompactSpace_prod_iff : (WeaklyLocallyCompactSpace (X × Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-weakly-locally-compact.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y] ↦ (inferInstance : WeaklyLocallyCompactSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.proximal-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] ↦ (TopologyByExample.ProximalSpace.completelyRegular : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.proximal-implies-w-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] ↦ (TopologyByExample.ProximalSpace.wSpace : TopologyByExample.WSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pseudometrizable-implies-proximal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] ↦ (TopologyByExample.ProximalSpace.of_pseudometrizable : TopologyByExample.ProximalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.punctiform-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] ↦ (TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.quasi-sober-hyperconnected-implies-has-generic-point» :=
  fun (X : Type _) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] ↦ (TopologyByExample.HasGenericPoint.of_quasi_sober : TopologyByExample.HasGenericPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.quasi-sober-t0-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [QuasiSober X] [T0Space X] ↦ (TopologyByExample.sober_of_quasiSober : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.r0-t0-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [R0Space X] [T0Space X] ↦ (inferInstance : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.r1-t0-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [R1Space X] [T0Space X] ↦ (TopologyByExample.t2_of_r1_t0 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] ↦ (TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-implies-dieudonne-complete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] ↦ (TopologyByExample.dieudonneComplete_of_realcompact : TopologyByExample.DieudonneCompleteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-implies-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-countable-k-network-implies-aleph-zero-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableKNetwork X] ↦ (TopologyByExample.Networks.AlephZero.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-countable-network-implies-cosmic» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableNetwork X] ↦ (TopologyByExample.Networks.Cosmic.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] ↦ (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] ↦ (TopologyByExample.Networks.Sigma.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] ↦ (TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] ↦ (TopologyByExample.r0Space_of_regularSpace : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-sigma-locally-finite-base-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.rothberger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t0-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] ↦ (TopologyByExample.soberSpace_of_scatteredSpace : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-t1-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-countable-k-network» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (TopologyByExample.CountableKNetwork.of_secondCountable : TopologyByExample.CountableKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-hereditarily-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : HereditarilyLindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-t0-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] ↦ (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3 : Cardinal.mk X = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.semi-hausdorff-not-subsingleton-implies-not-hyperconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) ↦ (TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2 : ¬(PreirreducibleSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.semimetrizable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] ↦ (TopologyByExample.Develop.semi_first : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.semimetrizable-implies-symmetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] ↦ (TopologyByExample.Develop.symm : TopologyByExample.Develop.Symmetrizable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-cdh-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] ↦ (TopologyByExample.separable_cdh_t0Space : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-compression-implies-submetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] ↦ (TopologyByExample.SeparableCompression.submetrizable : TopologyByExample.SubmetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-metrizable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-implies-countable-tightness» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-implies-k2-space» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-implies-pseudoradial» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.RadialMore.pseudo_seq : TopologyByExample.RadialMore.Pseudo X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] ↦ (inferInstance : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-compact-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-locally-compact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↦ (TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1 : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ↦ (TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1 : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] ↦ (TopologyByExample.SigmaLocallyFiniteKNetwork.network : TopologyByExample.SigmaLocallyFiniteNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-relatively-compact-implies-markov-menger» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] ↦ (TopologyByExample.CoverGames.markov_of_sigmaRelative : TopologyByExample.CoverGames.Wins .point .fin .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.slh-implies-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-core-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoreCompactSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-hyperconnected-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.SpecializationContractions.sober_hyperconnected_baire : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-hyperconnected-nonempty-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] ↦ (TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-menger-implies-menger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strategically-rothberger-implies-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) ↦ (TopologyByExample.CoverGames.Wins.selection h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] ↦ (TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-basically-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.stronglyConnected_basicallyDisconnected : TopologyByExample.BasicallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (TopologyByExample.stronglyConnected_fSpace : TopologyByExample.FSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-kc-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] ↦ (TopologyByExample.kc_of_stronglyKC : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.symmetrizable-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] ↦ (TopologyByExample.Develop.t1 : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.symmetrizable-implies-weakly-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] ↦ (TopologyByExample.RadialMore.weak_symm : TopologyByExample.RadialMore.Weak X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t-d-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] ↦ (TopologyByExample.t0Space_of_tdSpace : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-has-dispersion-point-implies-has-closed-point» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] ↦ (TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint : TopologyByExample.HasClosedPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-has-dispersion-point-implies-sober» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] ↦ (TopologyByExample.t0_hasDispersionPoint_soberSpace : TopologyByExample.SoberSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-k1-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-kc» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (inferInstance : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-disconnected-implies-punctiform» :=
  fun (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] ↦ (TopologyByExample.PolishSpaces.totallyDisconnected_punctiform : TopologyByExample.PunctiformSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.tychonoff-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1 : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] ↦ (TopologyByExample.injectivelyPathConnectedSpace_of_ultraconnected_locally : TopologyByExample.InjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.unique-sequential-limits-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] ↦ (TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.urysohn-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [T25Space X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.w-space-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WSpace X] ↦ (TopologyByExample.WSpace.frechet : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weak-hausdorff-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] ↦ (TopologyByExample.t1_of_weakHausdorff : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] ↦ (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) ↦ (TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3 : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-t2-implies-k2-space» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] ↦ (TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2 : CompactlyGeneratedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weight-at-most-c-t0-implies-cardinality-at-most-2-to-c» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WeightAtMostContinuum X] ↦ (TopologyByExample.CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.well-based-countable-tightness-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] ↦ (TopologyByExample.RadialMore.tight : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] ↦ (inferInstance : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] ↦ (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-dimensional-t0-implies-totally-separated» :=
  fun (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] ↦ (inferInstance : TotallySeparatedSpace X)


private theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (¬(P3)) → (P1) → ((P2) → (¬(P3)) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 P3 P4 : Prop) : (P1) → (¬(P4)) → (¬(P2)) → ((P1) → (¬(P4)) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (¬(P3)) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (P3) → ((P2) → (P4) → (P1) → (P3) → (P5)) → (P5) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P2) → (P4) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 : Prop) : (P1) → (P1) → ((((P1) → (P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic30 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic31 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P1) → (P3) → (¬(P5)) → (¬(P4)) → ((P2) → (P1) → (P3) → (P6) → (¬(P5)) → (P4)) → (¬(P6)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 P4 P5 P6 : Prop) : (P3) → (P2) → (P1) → (¬(P4)) → (¬(P5)) → ((P3) → (P2) → (P1) → (P6) → (¬(P4)) → (P5)) → (¬(P6)) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 : Prop) : (¬(P3)) → (P2) → ((P1) → (¬(P3)) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((((P2) → (P1) ∨ (P3)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto



private theorem fact0 : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h3 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h3

private theorem fact1 : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := by
  have h4 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-partition-topology» (X := X) : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤))
  have h2 : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) fact0 h4
  exact h2

private theorem fact2 : AlexandrovDiscrete (WithTopology Bool ⊤) := by
  have h5 : (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) → (AlexandrovDiscrete (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.partition-topology-implies-alexandrov» (X := X) : AlexandrovDiscrete (WithTopology Bool ⊤))
  have h1 : AlexandrovDiscrete (WithTopology Bool ⊤) := propLogic1 (AlexandrovDiscrete (WithTopology Bool ⊤)) (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) fact1 h5
  exact h1

private theorem fact3 : CompactSpace (WithTopology Bool ⊤) := by
  have h8 : CompactSpace (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h8

private theorem fact4 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := by
  have h10 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))
  have h9 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact0 h10
  exact h9

private theorem condition5 : Nonempty (WithTopology Bool ⊤) := by
  have h12 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h12
  have h11 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h12
    exact (inferInstance))
  exact h11

private theorem fact6 : ContractibleSpace (WithTopology Bool ⊤) := by
  have h13 : Nonempty (WithTopology Bool ⊤) := condition5
  have h14 : (CompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (ContractibleSpace (WithTopology Bool ⊤)) := by
    clear * - h13
    let X : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h13
    intro h1 h2
    let : CompactSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace (WithTopology Bool ⊤))
  have h7 : ContractibleSpace (WithTopology Bool ⊤) := propLogic2 (CompactSpace (WithTopology Bool ⊤)) (ContractibleSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact3 fact4 h14
  exact h7

private theorem fact7 : TopologyByExample.LocalHomotopy.WeakContractible ((WithTopology Bool ⊤)) := by
  have h15 : (ContractibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.WeakContractible ((WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible ((WithTopology Bool ⊤)))
  have h6 : TopologyByExample.LocalHomotopy.WeakContractible ((WithTopology Bool ⊤)) := propLogic0 (ContractibleSpace (WithTopology Bool ⊤)) (TopologyByExample.LocalHomotopy.WeakContractible ((WithTopology Bool ⊤))) fact6 h15
  exact h6

private theorem fact8 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion

private theorem fact9 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := by
  have h19 : (TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) → (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤))
  have h18 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) fact8 h19
  exact h18

private theorem fact10 : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h22 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h22
  have h21 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h22
    exact (not_subsingleton X))
  exact h21

private theorem fact11 : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h23 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h20 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic3 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact0 fact10 h23
  exact h20

private theorem fact12 : Finite (WithTopology Bool ⊤) := by
  have h24 : (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) → (¬(T0Space (WithTopology Bool ⊤))) → (Finite (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.biconnected-not-t0-implies-finite» (X := X) (h2 := h2) : Finite (WithTopology Bool ⊤))
  have h17 : Finite (WithTopology Bool ⊤) := propLogic4 (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) (Finite (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact9 fact11 h24
  exact h17

private theorem fact13 : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤) := by
  have h25 : (Finite (WithTopology Bool ⊤)) → (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Finite (WithTopology Bool ⊤) := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤))
  have h16 : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) (Finite (WithTopology Bool ⊤)) fact12 h25
  exact h16

private theorem fact14 : ¬(T1Space (WithTopology Bool ⊤)) := by
  have h30 : (T1Space (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T1Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h29 : ¬(T1Space (WithTopology Bool ⊤)) := propLogic5 (T0Space (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact11 h30
  exact h29

private theorem fact15 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) := by
  have h31 : (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.unique-sequential-limits-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h28 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) := propLogic5 (T1Space (WithTopology Bool ⊤)) (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) fact14 h31
  exact h28

private theorem fact16 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) := by
  have h32 : (TopologyByExample.KCSpace (WithTopology Bool ⊤)) → (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.KCSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤))
  have h27 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.KCSpace (WithTopology Bool ⊤)) (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) fact15 h32
  exact h27

private theorem fact17 : ¬(TopologyByExample.CompactTests.KOneHausdorff (WithTopology Bool ⊤)) := by
  have h33 : (TopologyByExample.CompactTests.KOneHausdorff (WithTopology Bool ⊤)) → (TopologyByExample.KCSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.CompactTests.KOneHausdorff (WithTopology Bool ⊤) := h1
    exact («conditional_rule.k1-hausdorff-implies-kc-space» (X := X) : TopologyByExample.KCSpace (WithTopology Bool ⊤))
  have h26 : ¬(TopologyByExample.CompactTests.KOneHausdorff (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.CompactTests.KOneHausdorff (WithTopology Bool ⊤)) (TopologyByExample.KCSpace (WithTopology Bool ⊤)) fact16 h33
  exact h26

private theorem fact18 : PreirreducibleSpace (WithTopology Bool ⊤) := by
  have h37 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreirreducibleSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-hyperconnected» (X := X) : PreirreducibleSpace (WithTopology Bool ⊤))
  have h36 : PreirreducibleSpace (WithTopology Bool ⊤) := propLogic1 (PreirreducibleSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) fact0 h37
  exact h36

private theorem fact19 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := by
  have h38 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤))
  have h35 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := propLogic0 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) fact18 h38
  exact h35

private theorem fact20 : TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤) := by
  have h39 : (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤))
  have h34 : TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) fact19 h39
  exact h34

private theorem fact21 : LocallyPathConnectedSpace (WithTopology Bool ⊤) := by
  have h43 : (IndiscreteTopology (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (WithTopology Bool ⊤))
  have h42 : LocallyPathConnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) fact0 h43
  exact h42

private theorem fact22 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := by
  have h45 : (DiscreteTopology (WithTopology Bool ⊤)) → (IndiscreteTopology (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : DiscreteTopology (WithTopology Bool ⊤) := h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h2
    exact («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h44 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := propLogic7 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact0 fact10 h45
  exact h44

private theorem fact23 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := by
  have h46 : (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) → (LocallyPathConnectedSpace (WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤) := h1
    let : LocallyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology (WithTopology Bool ⊤))
  have h41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := propLogic8 (DiscreteTopology (WithTopology Bool ⊤)) (LocallyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) fact21 fact22 h46
  exact h41

private theorem fact24 : ¬(TopologyByExample.PunctiformSpace (WithTopology Bool ⊤)) := by
  have h47 : (TopologyByExample.PunctiformSpace (WithTopology Bool ⊤)) → (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.PunctiformSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.punctiform-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤))
  have h40 : ¬(TopologyByExample.PunctiformSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.PunctiformSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) fact23 h47
  exact h40

private theorem fact25 : PreconnectedSpace (WithTopology Bool ⊤) := by
  have h50 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-connected» (X := X) : PreconnectedSpace (WithTopology Bool ⊤))
  have h49 : PreconnectedSpace (WithTopology Bool ⊤) := propLogic1 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) fact0 h50
  exact h49

private theorem fact26 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := by
  have h51 : (PreconnectedSpace (WithTopology Bool ⊤)) → (TotallyDisconnectedSpace (WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : PreconnectedSpace (WithTopology Bool ⊤) := h1
    let : TotallyDisconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (WithTopology Bool ⊤))
  have h48 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := propLogic3 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) fact25 fact22 h51
  exact h48

private theorem fact27 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := by
  have h55 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤))
  have h54 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) fact0 h55
  exact h54

private theorem fact28 : Countable (WithTopology Bool ⊤) := inferInstance

private theorem fact29 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
  have h57 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : Countable (WithTopology Bool ⊤) := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h56 : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := propLogic9 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (Countable (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact28 fact10 h57
  exact h56

private theorem fact30 : ¬(T2Space (WithTopology Bool ⊤)) := by
  have h58 : (T2Space (WithTopology Bool ⊤)) → (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : T2Space (WithTopology Bool ⊤) := h1
    let : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤))
  have h53 : ¬(T2Space (WithTopology Bool ⊤)) := propLogic8 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) fact27 fact29 h58
  exact h53

private theorem fact31 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := by
  have h59 : (TotallySeparatedSpace (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TotallySeparatedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h52 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) := propLogic5 (T2Space (WithTopology Bool ⊤)) (TotallySeparatedSpace (WithTopology Bool ⊤)) fact30 h59
  exact h52

private theorem fact32 : SecondCountableTopology (WithTopology Bool ⊤) := by
  have h62 : SecondCountableTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h62

private theorem fact33 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) := by
  have h63 : (SecondCountableTopology (WithTopology Bool ⊤)) → (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SecondCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤))
  have h61 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) := propLogic0 (SecondCountableTopology (WithTopology Bool ⊤)) (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) fact32 h63
  exact h61

private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (WithTopology Bool ⊤)) := by
  have h64 : (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) → (TopologyByExample.CountableDenseHomogeneousSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.separable-cdh-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (WithTopology Bool ⊤)) := propLogic9 (TopologyByExample.CountableDenseHomogeneousSpace (WithTopology Bool ⊤)) (TopologicalSpace.SeparableSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact33 fact11 h64
  exact h60

private theorem fact35 : ¬(∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) := by
  have h66 : (∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.gdelta-points-implies-t1» (X := X) (h1 := h1) : T1Space (WithTopology Bool ⊤))
  have h65 : ¬(∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) := propLogic6 (∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) (T1Space (WithTopology Bool ⊤)) fact14 h66
  exact h65

private theorem fact36 : ¬(TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) := by
  have h69 : (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-hausdorff-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h68 : ¬(TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact14 h69
  exact h68

private theorem fact37 : ¬(TopologyByExample.LocallyOrderableSpace (WithTopology Bool ⊤)) := by
  have h70 : (TopologyByExample.LocallyOrderableSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.LocallyOrderableSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-orderable-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤))
  have h67 : ¬(TopologyByExample.LocallyOrderableSpace (WithTopology Bool ⊤)) := propLogic5 (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.LocallyOrderableSpace (WithTopology Bool ⊤)) fact36 h70
  exact h67

private theorem fact38 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := by
  have h74 : (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h73 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := propLogic9 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact19 fact10 h74
  exact h73

private theorem fact39 : ¬(TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) := by
  have h75 : (TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) → (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤))
  have h72 : ¬(TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) fact38 h75
  exact h72

private theorem fact40 : ¬(TopologyByExample.SeparableCompression (WithTopology Bool ⊤)) := by
  have h76 : (TopologyByExample.SeparableCompression (WithTopology Bool ⊤)) → (TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.SeparableCompression (WithTopology Bool ⊤) := h1
    exact («conditional_rule.separable-compression-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤))
  have h71 : ¬(TopologyByExample.SeparableCompression (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.SeparableCompression (WithTopology Bool ⊤)) (TopologyByExample.SubmetrizableSpace (WithTopology Bool ⊤)) fact39 h76
  exact h71

private theorem fact41 : ¬(TopologyByExample.SequentiallyDiscreteSpace (WithTopology Bool ⊤)) := by
  have h78 : (TopologyByExample.SequentiallyDiscreteSpace (WithTopology Bool ⊤)) → (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.SequentiallyDiscreteSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤))
  have h77 : ¬(TopologyByExample.SequentiallyDiscreteSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.SequentiallyDiscreteSpace (WithTopology Bool ⊤)) (TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) fact23 h78
  exact h77

private theorem fact42 : ¬(TopologyByExample.StronglyKCSpace (WithTopology Bool ⊤)) := by
  have h80 : (TopologyByExample.StronglyKCSpace (WithTopology Bool ⊤)) → (TopologyByExample.KCSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.StronglyKCSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.strongly-kc-implies-kc-space» (X := X) : TopologyByExample.KCSpace (WithTopology Bool ⊤))
  have h79 : ¬(TopologyByExample.StronglyKCSpace (WithTopology Bool ⊤)) := propLogic5 (TopologyByExample.KCSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyKCSpace (WithTopology Bool ⊤)) fact16 h80
  exact h79

private theorem fact43 : TopologyByExample.BSpace (WithTopology Bool ⊤) := by
  have h83 : (AlexandrovDiscrete (WithTopology Bool ⊤)) → (TopologyByExample.BSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : AlexandrovDiscrete (WithTopology Bool ⊤) := h1
    exact («conditional_rule.alexandrov-implies-b-space» (X := X) : TopologyByExample.BSpace (WithTopology Bool ⊤))
  have h82 : TopologyByExample.BSpace (WithTopology Bool ⊤) := propLogic0 (AlexandrovDiscrete (WithTopology Bool ⊤)) (TopologyByExample.BSpace (WithTopology Bool ⊤)) fact2 h83
  exact h82

private theorem fact44 : TopologyByExample.CSpace (WithTopology Bool ⊤) := by
  have h84 : (TopologyByExample.BSpace (WithTopology Bool ⊤)) → (TopologyByExample.CSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.BSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.b-space-implies-c-space» (X := X) : TopologyByExample.CSpace (WithTopology Bool ⊤))
  have h81 : TopologyByExample.CSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.BSpace (WithTopology Bool ⊤)) (TopologyByExample.CSpace (WithTopology Bool ⊤)) fact43 h84
  exact h81

private theorem fact45 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum := by
  have h86 : (Countable (WithTopology Bool ⊤)) → (Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Countable (WithTopology Bool ⊤) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum)
  have h85 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum := propLogic1 (Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum) (Countable (WithTopology Bool ⊤)) fact28 h86
  exact h85

private theorem fact46 : ¬(TopologyByExample.SemiHausdorffSpace (WithTopology Bool ⊤)) := by
  have h88 : (TopologyByExample.SemiHausdorffSpace (WithTopology Bool ⊤)) → (¬(Subsingleton (WithTopology Bool ⊤))) → (¬(PreirreducibleSpace (WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.SemiHausdorffSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.semi-hausdorff-not-subsingleton-implies-not-hyperconnected» (X := X) (h2 := h2) : ¬(PreirreducibleSpace (WithTopology Bool ⊤)))
  have h87 : ¬(TopologyByExample.SemiHausdorffSpace (WithTopology Bool ⊤)) := propLogic10 (PreirreducibleSpace (WithTopology Bool ⊤)) (TopologyByExample.SemiHausdorffSpace (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact10 fact18 h88
  exact h87

private theorem fact47 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) := by
  have h91 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤))
  have h90 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤)) fact0 h91
  exact h90

private theorem fact48 : PrespectralSpace (WithTopology Bool ⊤) := by
  have h92 : (TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤)) → (PrespectralSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.noetherian-implies-compact-open-basis» (X := X) : PrespectralSpace (WithTopology Bool ⊤))
  have h89 : PrespectralSpace (WithTopology Bool ⊤) := propLogic1 (PrespectralSpace (WithTopology Bool ⊤)) (TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤)) fact47 h92
  exact h89

private theorem fact49 : ¬(TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) := by
  have h95 : (TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤) := h1
    exact («conditional_rule.symmetrizable-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h94 : ¬(TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact14 h95
  exact h94

private theorem fact50 : ¬(TopologyByExample.Develop.Semi (WithTopology Bool ⊤)) := by
  have h96 : (TopologyByExample.Develop.Semi (WithTopology Bool ⊤)) → (TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.Develop.Semi (WithTopology Bool ⊤) := h1
    exact («conditional_rule.semimetrizable-implies-symmetrizable» (X := X) : TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤))
  have h93 : ¬(TopologyByExample.Develop.Semi (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.Develop.Semi (WithTopology Bool ⊤)) (TopologyByExample.Develop.Symmetrizable (WithTopology Bool ⊤)) fact49 h96
  exact h93

private theorem fact51 : TopologyByExample.CountableEndomorphisms (WithTopology Bool ⊤) := by
  have h98 : (Finite (WithTopology Bool ⊤)) → (TopologyByExample.CountableEndomorphisms (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Finite (WithTopology Bool ⊤) := h1
    exact («conditional_rule.finite-implies-countable-endomorphisms» (X := X) : TopologyByExample.CountableEndomorphisms (WithTopology Bool ⊤))
  have h97 : TopologyByExample.CountableEndomorphisms (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.CountableEndomorphisms (WithTopology Bool ⊤)) (Finite (WithTopology Bool ⊤)) fact12 h98
  exact h97

private theorem fact52 : ¬(3 ≤ Cardinal.mk (WithTopology Bool ⊤)) := TopologyByExample.SmallCardinalities.not_three TopologyByExample.SmallCardinalities.pair

private theorem fact53 : ¬(TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) := by
  have h102 : (TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) → (3 ≤ Cardinal.mk (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.HasCutPoint (WithTopology Bool ⊤) := h1
    exact («conditional_rule.has-cut-point-implies-at-least-three-points» (X := X) : 3 ≤ Cardinal.mk (WithTopology Bool ⊤))
  have h101 : ¬(TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) := propLogic5 (3 ≤ Cardinal.mk (WithTopology Bool ⊤)) (TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) fact52 h102
  exact h101

private theorem fact54 : ¬(∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) := by
  have h103 : (PreconnectedSpace (WithTopology Bool ⊤)) → (¬(Subsingleton (WithTopology Bool ⊤))) → (∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) → (TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2 h3
    let : PreconnectedSpace (WithTopology Bool ⊤) := h1
    first
    | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := h3) : TopologyByExample.HasCutPoint (WithTopology Bool ⊤))
    | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologyByExample.HasCutPoint (WithTopology Bool ⊤))
  have h100 : ¬(∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) := propLogic11 (PreconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.HasCutPoint (WithTopology Bool ⊤)) (∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) (Subsingleton (WithTopology Bool ⊤)) fact25 fact10 fact53 h103
  exact h100

private theorem fact55 : ¬(TopologyByExample.EmbeddableInRealLine (WithTopology Bool ⊤)) := by
  have h104 : (CompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.EmbeddableInRealLine (WithTopology Bool ⊤)) → (∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : CompactSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.EmbeddableInRealLine (WithTopology Bool ⊤) := h2
    exact («conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder)
  have h99 : ¬(TopologyByExample.EmbeddableInRealLine (WithTopology Bool ⊤)) := propLogic12 (CompactSpace (WithTopology Bool ⊤)) (TopologyByExample.EmbeddableInRealLine (WithTopology Bool ⊤)) (∃ o : LinearOrder (WithTopology Bool ⊤), @OrderTopology (WithTopology Bool ⊤) _ o.toPreorder) fact3 fact54 h104
  exact h99

private theorem fact56 : TopologyByExample.CountableKNetwork (WithTopology Bool ⊤) := by
  have h106 : (SecondCountableTopology (WithTopology Bool ⊤)) → (TopologyByExample.CountableKNetwork (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SecondCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork (WithTopology Bool ⊤))
  have h105 : TopologyByExample.CountableKNetwork (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.CountableKNetwork (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) fact32 h106
  exact h105

private theorem fact57 : ¬(IsGδ (Set.diagonal (WithTopology Bool ⊤))) := by
  have h108 : (IsGδ (Set.diagonal (WithTopology Bool ⊤))) → (∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := X) (h1 := h1) : ∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤)))
  have h107 : ¬(IsGδ (Set.diagonal (WithTopology Bool ⊤))) := propLogic6 (IsGδ (Set.diagonal (WithTopology Bool ⊤))) (∀ x : (WithTopology Bool ⊤), IsGδ ({x} : Set (WithTopology Bool ⊤))) fact35 h108
  exact h107

private theorem fact58 : TopologyByExample.CountableNetwork (WithTopology Bool ⊤) := by
  have h110 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.CountableNetwork (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Countable (WithTopology Bool ⊤) := h1
    exact («conditional_rule.countable-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork (WithTopology Bool ⊤))
  have h109 : TopologyByExample.CountableNetwork (WithTopology Bool ⊤) := propLogic0 (Countable (WithTopology Bool ⊤)) (TopologyByExample.CountableNetwork (WithTopology Bool ⊤)) fact28 h110
  exact h109

private theorem fact59 : ¬(TopologyByExample.MonotonicallyNormalSpace (WithTopology Bool ⊤)) := by
  have h112 : (TopologyByExample.MonotonicallyNormalSpace (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.monotonically-normal-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h111 : ¬(TopologyByExample.MonotonicallyNormalSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.MonotonicallyNormalSpace (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact14 h112
  exact h111

private theorem fact60 : ExtremallyDisconnected (WithTopology Bool ⊤) := by
  have h114 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (ExtremallyDisconnected (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (WithTopology Bool ⊤))
  have h113 : ExtremallyDisconnected (WithTopology Bool ⊤) := propLogic1 (ExtremallyDisconnected (WithTopology Bool ⊤)) (PreirreducibleSpace (WithTopology Bool ⊤)) fact18 h114
  exact h113

private theorem fact61 : TopologyByExample.FSpace (WithTopology Bool ⊤) := by
  have h116 : (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.FSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.strongly-connected-implies-f-space» (X := X) : TopologyByExample.FSpace (WithTopology Bool ⊤))
  have h115 : TopologyByExample.FSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.FSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤)) fact19 h116
  exact h115

private theorem fact62 : FirstCountableTopology (WithTopology Bool ⊤) := by
  have h118 : (SecondCountableTopology (WithTopology Bool ⊤)) → (FirstCountableTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SecondCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology (WithTopology Bool ⊤))
  have h117 : FirstCountableTopology (WithTopology Bool ⊤) := propLogic1 (FirstCountableTopology (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) fact32 h118
  exact h117

private theorem fact63 : ¬(TopologyByExample.SoberSpace (WithTopology Bool ⊤)) := by
  have h120 : (TopologyByExample.SoberSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.SoberSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.sober-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h119 : ¬(TopologyByExample.SoberSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.SoberSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact11 h120
  exact h119

private theorem fact64 : PerfectlyNormalSpace (WithTopology Bool ⊤) := by
  have h124 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PerfectlyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace (WithTopology Bool ⊤))
  have h123 : PerfectlyNormalSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) fact0 h124
  exact h123

private theorem fact65 : CompletelyNormalSpace (WithTopology Bool ⊤) := by
  have h125 : (PerfectlyNormalSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PerfectlyNormalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace (WithTopology Bool ⊤))
  have h122 : CompletelyNormalSpace (WithTopology Bool ⊤) := propLogic1 (CompletelyNormalSpace (WithTopology Bool ⊤)) (PerfectlyNormalSpace (WithTopology Bool ⊤)) fact64 h125
  exact h122

private theorem fact66 : TopologyByExample.HereditarilyConnectedSpace (WithTopology Bool ⊤) := by
  have h126 : (PreirreducibleSpace (WithTopology Bool ⊤)) → (CompletelyNormalSpace (WithTopology Bool ⊤)) → (TopologyByExample.HereditarilyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h1
    let : CompletelyNormalSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := X) : TopologyByExample.HereditarilyConnectedSpace (WithTopology Bool ⊤))
  have h121 : TopologyByExample.HereditarilyConnectedSpace (WithTopology Bool ⊤) := propLogic13 (CompletelyNormalSpace (WithTopology Bool ⊤)) (TopologyByExample.HereditarilyConnectedSpace (WithTopology Bool ⊤)) (PreirreducibleSpace (WithTopology Bool ⊤)) fact18 fact65 h126
  exact h121

private theorem fact67 : TopologyByExample.StronglyTwoHomogeneousSpace (WithTopology Bool ⊤) := by
  have h128 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.StronglyTwoHomogeneousSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-strongly-2-homogeneous» (X := X) : TopologyByExample.StronglyTwoHomogeneousSpace (WithTopology Bool ⊤))
  have h127 : TopologyByExample.StronglyTwoHomogeneousSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.StronglyTwoHomogeneousSpace (WithTopology Bool ⊤)) fact0 h128
  exact h127

private theorem fact68 : TopologyByExample.HasFocalPoint (WithTopology Bool ⊤) := by
  have h130 : Nonempty (WithTopology Bool ⊤) := condition5
  have h131 : (CompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.HasFocalPoint (WithTopology Bool ⊤)) := by
    clear * - h130
    let X : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h130
    intro h1 h2
    let : CompactSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.compact-ultraconnected-implies-has-focal-point» (X := X) : TopologyByExample.HasFocalPoint (WithTopology Bool ⊤))
  have h129 : TopologyByExample.HasFocalPoint (WithTopology Bool ⊤) := propLogic2 (CompactSpace (WithTopology Bool ⊤)) (TopologyByExample.HasFocalPoint (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact3 fact4 h131
  exact h129

private theorem fact69 : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := by
  have h134 : (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) → (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.partition-topology-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤))
  have h133 : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) fact1 h134
  exact h133

private theorem fact70 : TopologyByExample.ProximalSpace (WithTopology Bool ⊤) := by
  have h135 : (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) → (TopologyByExample.ProximalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.pseudometrizable-implies-proximal» (X := X) : TopologyByExample.ProximalSpace (WithTopology Bool ⊤))
  have h132 : TopologyByExample.ProximalSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.ProximalSpace (WithTopology Bool ⊤)) (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) fact69 h135
  exact h132

private theorem fact71 : TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤) := by
  have h139 : (Finite (WithTopology Bool ⊤)) → (TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Finite (WithTopology Bool ⊤) := h1
    exact («conditional_rule.finite-implies-locally-finite» (X := X) : TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤))
  have h138 : TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤) := propLogic0 (Finite (WithTopology Bool ⊤)) (TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤)) fact12 h139
  exact h138

private theorem fact72 : QuasiSober (WithTopology Bool ⊤) := by
  have h140 : (TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤)) → (QuasiSober (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-finite-implies-quasi-sober» (X := X) : QuasiSober (WithTopology Bool ⊤))
  have h137 : QuasiSober (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.LocallyFiniteSpace (WithTopology Bool ⊤)) (QuasiSober (WithTopology Bool ⊤)) fact71 h140
  exact h137

private theorem fact73 : TopologyByExample.HasGenericPoint (WithTopology Bool ⊤) := by
  have h141 : Nonempty (WithTopology Bool ⊤) := condition5
  have h142 : (QuasiSober (WithTopology Bool ⊤)) → (PreirreducibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.HasGenericPoint (WithTopology Bool ⊤)) := by
    clear * - h141
    let X : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h141
    intro h1 h2
    let : QuasiSober (WithTopology Bool ⊤) := h1
    let : PreirreducibleSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.quasi-sober-hyperconnected-implies-has-generic-point» (X := X) : TopologyByExample.HasGenericPoint (WithTopology Bool ⊤))
  have h136 : TopologyByExample.HasGenericPoint (WithTopology Bool ⊤) := propLogic14 (TopologyByExample.HasGenericPoint (WithTopology Bool ⊤)) (PreirreducibleSpace (WithTopology Bool ⊤)) (QuasiSober (WithTopology Bool ⊤)) fact72 fact18 h142
  exact h136

private theorem fact74 : ∀ s : Set (WithTopology Bool ⊤), s.Countable → IsCompact (closure s) := by
  have h144 : (CompactSpace (WithTopology Bool ⊤)) → (∀ s : Set (WithTopology Bool ⊤), s.Countable → IsCompact (closure s)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.compact-implies-omega-bounded» (X := X) : ∀ s : Set (WithTopology Bool ⊤), s.Countable → IsCompact (closure s))
  have h143 : ∀ s : Set (WithTopology Bool ⊤), s.Countable → IsCompact (closure s) := propLogic0 (CompactSpace (WithTopology Bool ⊤)) (∀ s : Set (WithTopology Bool ⊤), s.Countable → IsCompact (closure s)) fact3 h144
  exact h143

private theorem fact75 : TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤) := by
  have h147 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-strongly-locally-homogeneous» (X := X) : TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤))
  have h146 : TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤)) fact0 h147
  exact h146

private theorem fact76 : TopologyByExample.OpenOrbitsSpace (WithTopology Bool ⊤) := by
  have h148 : (TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤)) → (TopologyByExample.OpenOrbitsSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (WithTopology Bool ⊤))
  have h145 : TopologyByExample.OpenOrbitsSpace (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.OpenOrbitsSpace (WithTopology Bool ⊤)) (TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology Bool ⊤)) fact75 h148
  exact h145

private theorem fact77 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤) := by
  have h150 : (SecondCountableTopology (WithTopology Bool ⊤)) → (TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SecondCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤))
  have h149 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤) := propLogic0 (SecondCountableTopology (WithTopology Bool ⊤)) (TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤)) fact32 h150
  exact h149

private theorem fact78 : ZeroDimensionalSpace (WithTopology Bool ⊤) := by
  have h153 : (IndiscreteTopology (WithTopology Bool ⊤)) → (ZeroDimensionalSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace (WithTopology Bool ⊤))
  have h152 : ZeroDimensionalSpace (WithTopology Bool ⊤) := propLogic0 (IndiscreteTopology (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) fact0 h153
  exact h152

private theorem fact79 : LindelofSpace (WithTopology Bool ⊤) := by
  have h155 : (SecondCountableTopology (WithTopology Bool ⊤)) → (LindelofSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SecondCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace (WithTopology Bool ⊤))
  have h154 : LindelofSpace (WithTopology Bool ⊤) := propLogic1 (LindelofSpace (WithTopology Bool ⊤)) (SecondCountableTopology (WithTopology Bool ⊤)) fact32 h155
  exact h154

private theorem fact80 : TopologyByExample.UltraparacompactSpace (WithTopology Bool ⊤) := by
  have h156 : (ZeroDimensionalSpace (WithTopology Bool ⊤)) → (LindelofSpace (WithTopology Bool ⊤)) → (TopologyByExample.UltraparacompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : ZeroDimensionalSpace (WithTopology Bool ⊤) := h1
    let : LindelofSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace (WithTopology Bool ⊤))
  have h151 : TopologyByExample.UltraparacompactSpace (WithTopology Bool ⊤) := propLogic13 (LindelofSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraparacompactSpace (WithTopology Bool ⊤)) (ZeroDimensionalSpace (WithTopology Bool ⊤)) fact78 fact79 h156
  exact h151

private theorem fact81 : SimplyConnectedSpace (WithTopology Bool ⊤) := by
  have h158 : (ContractibleSpace (WithTopology Bool ⊤)) → (SimplyConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace (WithTopology Bool ⊤))
  have h157 : SimplyConnectedSpace (WithTopology Bool ⊤) := propLogic0 (ContractibleSpace (WithTopology Bool ⊤)) (SimplyConnectedSpace (WithTopology Bool ⊤)) fact6 h158
  exact h157

private theorem fact82 : TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤) := by
  have h162 : Nonempty (WithTopology Bool ⊤) := condition5
  have h163 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤)) := by
    clear * - h162
    let X : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h162
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-nonempty-implies-admits-topological-group-structure» (X := X) : TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤))
  have h161 : TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) fact0 h163
  exact h161

private theorem fact83 : TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤) := by
  have h164 : (TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤)) → (TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤))
  have h160 : TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure (WithTopology Bool ⊤)) (TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤)) fact82 h164
  exact h160

private theorem fact84 : TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤) := by
  have h165 : (TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤))
  have h159 : TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.BihomogeneousSpace (WithTopology Bool ⊤)) (TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤)) fact83 h165
  exact h159

private theorem fact85 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤)) := by
  have h168 : (ContractibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤)))
  have h167 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤)) := propLogic0 (ContractibleSpace (WithTopology Bool ⊤)) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤))) fact6 h168
  exact h167

private theorem fact86 : TopologyByExample.LocalHomotopy.SemiContractible ((WithTopology Bool ⊤)) := by
  have h169 : (TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤))) → (TopologyByExample.LocalHomotopy.SemiContractible ((WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible ((WithTopology Bool ⊤)))
  have h166 : TopologyByExample.LocalHomotopy.SemiContractible ((WithTopology Bool ⊤)) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible ((WithTopology Bool ⊤))) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((WithTopology Bool ⊤))) fact85 h169
  exact h166

private theorem fact87 : TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤) := by
  have h171 : (CompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤))
  have h170 : TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤) := propLogic0 (CompactSpace (WithTopology Bool ⊤)) (TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤)) fact3 h171
  exact h170

private theorem fact88 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
  have h173 : (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤))
  have h172 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := propLogic15 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.LocallyInjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact4 fact29 h173
  exact h172

private theorem fact89 : ¬(TopologyByExample.LocallyMetrizableSpace (WithTopology Bool ⊤)) := by
  have h175 : (TopologyByExample.LocallyMetrizableSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-metrizable-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤))
  have h174 : ¬(TopologyByExample.LocallyMetrizableSpace (WithTopology Bool ⊤)) := propLogic5 (TopologyByExample.LocallyHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.LocallyMetrizableSpace (WithTopology Bool ⊤)) fact36 h175
  exact h174

private theorem fact90 : CountablyCompactSpace (WithTopology Bool ⊤) := by
  have h178 : (CompactSpace (WithTopology Bool ⊤)) → (CountablyCompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace (WithTopology Bool ⊤))
  have h177 : CountablyCompactSpace (WithTopology Bool ⊤) := propLogic0 (CompactSpace (WithTopology Bool ⊤)) (CountablyCompactSpace (WithTopology Bool ⊤)) fact3 h178
  exact h177

private theorem fact91 : ∀ s : Set (WithTopology Bool ⊤), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h179 : (CountablyCompactSpace (WithTopology Bool ⊤)) → (∀ s : Set (WithTopology Bool ⊤), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CountablyCompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.countably-compact-implies-limit-point-compact» (X := X) : ∀ s : Set (WithTopology Bool ⊤), s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h176 : ∀ s : Set (WithTopology Bool ⊤), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic0 (CountablyCompactSpace (WithTopology Bool ⊤)) (∀ s : Set (WithTopology Bool ⊤), s.Infinite → ∃ x, AccPt x (𝓟 s)) fact90 h179
  exact h176

private theorem fact92 : TopologyByExample.LocallyCountableSpace (WithTopology Bool ⊤) := by
  have h181 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.LocallyCountableSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Countable (WithTopology Bool ⊤) := h1
    exact («conditional_rule.countable-implies-locally-countable» (X := X) : TopologyByExample.LocallyCountableSpace (WithTopology Bool ⊤))
  have h180 : TopologyByExample.LocallyCountableSpace (WithTopology Bool ⊤) := propLogic0 (Countable (WithTopology Bool ⊤)) (TopologyByExample.LocallyCountableSpace (WithTopology Bool ⊤)) fact28 h181
  exact h180

private theorem fact93 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) := by
  have h184 : (CompactSpace (WithTopology Bool ⊤)) → (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤))
  have h183 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) := propLogic0 (CompactSpace (WithTopology Bool ⊤)) (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) fact3 h184
  exact h183

private theorem fact94 : SigmaCompactSpace (WithTopology Bool ⊤) := by
  have h186 : (CompactSpace (WithTopology Bool ⊤)) → (SigmaCompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : CompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace (WithTopology Bool ⊤))
  have h185 : SigmaCompactSpace (WithTopology Bool ⊤) := propLogic0 (CompactSpace (WithTopology Bool ⊤)) (SigmaCompactSpace (WithTopology Bool ⊤)) fact3 h186
  exact h185

private theorem fact95 : TopologyByExample.CompactTests.Hemicompact (WithTopology Bool ⊤) := by
  have h187 : (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) → (SigmaCompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.CompactTests.Hemicompact (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) := h1
    let : SigmaCompactSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact (WithTopology Bool ⊤))
  have h182 : TopologyByExample.CompactTests.Hemicompact (WithTopology Bool ⊤) := propLogic14 (TopologyByExample.CompactTests.Hemicompact (WithTopology Bool ⊤)) (SigmaCompactSpace (WithTopology Bool ⊤)) (WeaklyLocallyCompactSpace (WithTopology Bool ⊤)) fact93 fact94 h187
  exact h182

private theorem fact96 : TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤) := by
  have h189 : (Countable (WithTopology Bool ⊤)) → (TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Countable (WithTopology Bool ⊤) := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤))
  have h188 : TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤) := propLogic0 (Countable (WithTopology Bool ⊤)) (TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤)) fact28 h189
  exact h188

private theorem fact97 : TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤) := by
  have h193 : (TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤)) → (TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.markov-rothberger-implies-strategically-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤))
  have h192 : TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.CoverGames.Wins .point .one .current (WithTopology Bool ⊤)) (TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤)) fact96 h193
  exact h192

private theorem fact98 : TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤) := by
  have h194 : (TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤)) → (TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.strategically-rothberger-implies-rothberger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤))
  have h191 : TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤)) (TopologyByExample.CoverGames.Wins .point .one .history (WithTopology Bool ⊤)) fact97 h194
  exact h191

private theorem fact99 : TopologyByExample.CoverGames.Wins .point .fin .sequence (WithTopology Bool ⊤) := by
  have h195 : (TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤)) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.rothberger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence (WithTopology Bool ⊤))
  have h190 : TopologyByExample.CoverGames.Wins .point .fin .sequence (WithTopology Bool ⊤) := propLogic1 (TopologyByExample.CoverGames.Wins .point .fin .sequence (WithTopology Bool ⊤)) (TopologyByExample.CoverGames.Wins .point .one .sequence (WithTopology Bool ⊤)) fact98 h195
  exact h190

private theorem fact100 : TopologyByExample.RationallyAcyclicSpace (WithTopology Bool ⊤) := by
  have h197 : (ContractibleSpace (WithTopology Bool ⊤)) → (TopologyByExample.RationallyAcyclicSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-rationally-acyclic» (X := X) : TopologyByExample.RationallyAcyclicSpace (WithTopology Bool ⊤))
  have h196 : TopologyByExample.RationallyAcyclicSpace (WithTopology Bool ⊤) := propLogic0 (ContractibleSpace (WithTopology Bool ⊤)) (TopologyByExample.RationallyAcyclicSpace (WithTopology Bool ⊤)) fact6 h197
  exact h196

private theorem fact101 : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithTopology Bool ⊤)) := by
  have h199 : (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.OpenPathComponents ((WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithTopology Bool ⊤)))
  have h198 : TopologyByExample.LocalHomotopy.OpenPathComponents ((WithTopology Bool ⊤)) := propLogic1 (TopologyByExample.LocalHomotopy.OpenPathComponents ((WithTopology Bool ⊤))) (TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤)) fact27 h199
  exact h198

private theorem fact102 : ¬(RegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) := by
  have h201 : (RegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.regular-hausdorff-implies-t2» (X := X) (h1 := h1) : T2Space (WithTopology Bool ⊤))
  have h200 : ¬(RegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) := propLogic6 (RegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) fact30 h201
  exact h200

private theorem fact103 : R0Space (WithTopology Bool ⊤) := by
  have h203 : (PerfectlyNormalSpace (WithTopology Bool ⊤)) → (R0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PerfectlyNormalSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space (WithTopology Bool ⊤))
  have h202 : R0Space (WithTopology Bool ⊤) := propLogic0 (PerfectlyNormalSpace (WithTopology Bool ⊤)) (R0Space (WithTopology Bool ⊤)) fact64 h203
  exact h202

private theorem fact104 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := by
  have h205 : (TopologyByExample.TDSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.TDSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t-d-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h204 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.TDSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact11 h205
  exact h204

private theorem fact105 : ¬(T25Space (WithTopology Bool ⊤)) := by
  have h207 : (T25Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : T25Space (WithTopology Bool ⊤) := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h206 : ¬(T25Space (WithTopology Bool ⊤)) := propLogic5 (T2Space (WithTopology Bool ⊤)) (T25Space (WithTopology Bool ⊤)) fact30 h207
  exact h206

private theorem fact106 : ¬(TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) := by
  have h210 : (TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.weak-hausdorff-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h209 : ¬(TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) := propLogic5 (T1Space (WithTopology Bool ⊤)) (TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) fact14 h210
  exact h209

private theorem fact107 : ¬(CompactlyGeneratedSpace (WithTopology Bool ⊤) ∧ TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) := by
  have h211 : (CompactlyGeneratedSpace (WithTopology Bool ⊤) ∧ TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) → (TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.cgwh-implies-weak-hausdorff» (X := X) (h1 := h1) : TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤))
  have h208 : ¬(CompactlyGeneratedSpace (WithTopology Bool ⊤) ∧ TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) := propLogic6 (CompactlyGeneratedSpace (WithTopology Bool ⊤) ∧ TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) (TopologyByExample.WeakHausdorffSpace (WithTopology Bool ⊤)) fact106 h211
  exact h208

private theorem fact108 : CompactlyCoherentSpace (WithTopology Bool ⊤) := by
  have h213 : (TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤)) → (CompactlyCoherentSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.k-omega-1-space-implies-k1-space» (X := X) (h1 := h1) : CompactlyCoherentSpace (WithTopology Bool ⊤))
  have h212 : CompactlyCoherentSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.CompactTests.KOmega false (WithTopology Bool ⊤)) (CompactlyCoherentSpace (WithTopology Bool ⊤)) fact87 h213
  exact h212

private theorem fact109 : ¬(TopologyByExample.ClosedRetracts (WithTopology Bool ⊤)) := by
  have h215 : (TopologyByExample.ClosedRetracts (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.ClosedRetracts (WithTopology Bool ⊤) := h1
    exact («conditional_rule.closed-retracts-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h214 : ¬(TopologyByExample.ClosedRetracts (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.ClosedRetracts (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact14 h215
  exact h214

private theorem fact110 : FrechetUrysohnSpace (WithTopology Bool ⊤) := by
  have h219 : (FirstCountableTopology (WithTopology Bool ⊤)) → (FrechetUrysohnSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : FirstCountableTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (WithTopology Bool ⊤))
  have h218 : FrechetUrysohnSpace (WithTopology Bool ⊤) := propLogic0 (FirstCountableTopology (WithTopology Bool ⊤)) (FrechetUrysohnSpace (WithTopology Bool ⊤)) fact62 h219
  exact h218

private theorem fact111 : SequentialSpace (WithTopology Bool ⊤) := by
  have h220 : (FrechetUrysohnSpace (WithTopology Bool ⊤)) → (SequentialSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : FrechetUrysohnSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (WithTopology Bool ⊤))
  have h217 : SequentialSpace (WithTopology Bool ⊤) := propLogic0 (FrechetUrysohnSpace (WithTopology Bool ⊤)) (SequentialSpace (WithTopology Bool ⊤)) fact110 h220
  exact h217

private theorem fact112 : CompactlyGeneratedSpace (WithTopology Bool ⊤) := by
  have h221 : (SequentialSpace (WithTopology Bool ⊤)) → (CompactlyGeneratedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : SequentialSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace (WithTopology Bool ⊤))
  have h216 : CompactlyGeneratedSpace (WithTopology Bool ⊤) := propLogic1 (CompactlyGeneratedSpace (WithTopology Bool ⊤)) (SequentialSpace (WithTopology Bool ⊤)) fact111 h221
  exact h216

private theorem fact113 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := by
  have h223 : (TopologyByExample.DSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.DSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.d-space-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h222 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.DSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact11 h223
  exact h222

private theorem fact114 : ¬(¬ TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) := by
  have h225 : (¬ TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) → (¬(TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.dispersion-free-implies-not-has-dispersion-point» (X := X) (h1 := h1) : ¬(TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)))
  have h224 : ¬(¬ TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) := propLogic16 (¬ TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) (TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) fact8 h225
  exact h224

private theorem fact115 : ¬(TopologyByExample.DoorSpace (WithTopology Bool ⊤)) := by
  have h227 : (TopologyByExample.DoorSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.DoorSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.door-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h226 : ¬(TopologyByExample.DoorSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.DoorSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact11 h227
  exact h226

private theorem fact116 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := by
  have h229 : (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.embedded-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤))
  have h228 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) := propLogic5 (TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) fact29 h229
  exact h228

private theorem fact117 : ¬(IsEmpty (WithTopology Bool ⊤)) := by
  have h231 : (IsEmpty (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IsEmpty (WithTopology Bool ⊤) := h1
    exact («conditional_rule.empty-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h230 : ¬(IsEmpty (WithTopology Bool ⊤)) := propLogic6 (IsEmpty (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact10 h231
  exact h230

private theorem fact118 : ¬(TopologyByExample.HasClosedPoint (WithTopology Bool ⊤)) := by
  have h233 : (IndiscreteTopology (WithTopology Bool ⊤)) → (¬(Subsingleton (WithTopology Bool ⊤))) → (¬(TopologyByExample.HasClosedPoint (WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-nontrivial-implies-not-has-closed-point» (X := X) (h2 := h2) : ¬(TopologyByExample.HasClosedPoint (WithTopology Bool ⊤)))
  have h232 : ¬(TopologyByExample.HasClosedPoint (WithTopology Bool ⊤)) := propLogic17 (TopologyByExample.HasClosedPoint (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact0 fact10 h233
  exact h232

private theorem fact119 : ¬(TopologyByExample.FixedPointProperty (WithTopology Bool ⊤)) := by
  have h235 : (TopologyByExample.FixedPointProperty (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.FixedPointProperty (WithTopology Bool ⊤) := h1
    exact («conditional_rule.fixed-point-property-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h234 : ¬(TopologyByExample.FixedPointProperty (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.FixedPointProperty (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact11 h235
  exact h234

private theorem fact120 : ¬(TopologyByExample.GeneralizedOrderedSpace (WithTopology Bool ⊤)) := by
  have h237 : (TopologyByExample.GeneralizedOrderedSpace (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.GeneralizedOrderedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.go-space-implies-t2» (X := X) : T2Space (WithTopology Bool ⊤))
  have h236 : ¬(TopologyByExample.GeneralizedOrderedSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.GeneralizedOrderedSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) fact30 h237
  exact h236

private theorem fact121 : ¬(TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) := by
  have h240 : (TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.RealcompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space (WithTopology Bool ⊤))
  have h239 : ¬(TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) (T2Space (WithTopology Bool ⊤)) fact30 h240
  exact h239

private theorem fact122 : ¬(TopologyByExample.HereditarilyRealcompactSpace (WithTopology Bool ⊤)) := by
  have h241 : (TopologyByExample.HereditarilyRealcompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.HereditarilyRealcompactSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.hereditarily-realcompact-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace (WithTopology Bool ⊤))
  have h238 : ¬(TopologyByExample.HereditarilyRealcompactSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.HereditarilyRealcompactSpace (WithTopology Bool ⊤)) (TopologyByExample.RealcompactSpace (WithTopology Bool ⊤)) fact121 h241
  exact h238

private theorem fact123 : TopologyByExample.LocalHomotopy.OpenComponents ((WithTopology Bool ⊤)) := by
  have h243 : (PreconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.OpenComponents ((WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : PreconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents ((WithTopology Bool ⊤)))
  have h242 : TopologyByExample.LocalHomotopy.OpenComponents ((WithTopology Bool ⊤)) := propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.LocalHomotopy.OpenComponents ((WithTopology Bool ⊤))) fact25 h243
  exact h242

private theorem fact124 : ¬(TopologyByExample.CompactTests.KTwoHausdorff (WithTopology Bool ⊤)) := by
  have h245 : (TopologyByExample.CompactTests.KTwoHausdorff (WithTopology Bool ⊤)) → (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.CompactTests.KTwoHausdorff (WithTopology Bool ⊤) := h1
    exact («conditional_rule.k2-hausdorff-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤))
  have h244 : ¬(TopologyByExample.CompactTests.KTwoHausdorff (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.CompactTests.KTwoHausdorff (WithTopology Bool ⊤)) (TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) fact15 h245
  exact h244

private theorem fact125 : TopologyByExample.PSpace (WithTopology Bool ⊤) := by
  have h247 : (AlexandrovDiscrete (WithTopology Bool ⊤)) → (TopologyByExample.PSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : AlexandrovDiscrete (WithTopology Bool ⊤) := h1
    exact («conditional_rule.alexandrov-implies-p-space» (X := X) : TopologyByExample.PSpace (WithTopology Bool ⊤))
  have h246 : TopologyByExample.PSpace (WithTopology Bool ⊤) := propLogic0 (AlexandrovDiscrete (WithTopology Bool ⊤)) (TopologyByExample.PSpace (WithTopology Bool ⊤)) fact2 h247
  exact h246

private theorem fact126 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) := by
  have h249 : (TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) → (T1Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.locally-embedded-arc-connected-implies-t1» (X := X) : T1Space (WithTopology Bool ⊤))
  have h248 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) := propLogic6 (TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) (T1Space (WithTopology Bool ⊤)) fact14 h249
  exact h248

private theorem fact127 : TopologyByExample.ZeroSetFSpace (WithTopology Bool ⊤) := by
  have h251 : (TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.ZeroSetFSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.basically-disconnected-implies-zero-set-f-space» (X := X) : TopologyByExample.ZeroSetFSpace (WithTopology Bool ⊤))
  have h250 : TopologyByExample.ZeroSetFSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.BasicallyDisconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.ZeroSetFSpace (WithTopology Bool ⊤)) fact20 h251
  exact h250

private theorem fact128 : ¬(CompletelyRegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) := by
  have h253 : (CompletelyRegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) → (T2Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.tychonoff-implies-t2» (X := X) (h1 := h1) : T2Space (WithTopology Bool ⊤))
  have h252 : ¬(CompletelyRegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) := propLogic5 (T2Space (WithTopology Bool ⊤)) (CompletelyRegularSpace (WithTopology Bool ⊤) ∧ T2Space (WithTopology Bool ⊤)) fact30 h253
  exact h252

private theorem fact129 : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost

private theorem fact130 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion

private theorem fact131 : TopologyByExample.BiconnectedSpace Prop := by
  have h255 : (TopologyByExample.HasDispersionPoint Prop) → (TopologyByExample.BiconnectedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.HasDispersionPoint Prop := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace Prop)
  have h254 : TopologyByExample.BiconnectedSpace Prop := propLogic1 (TopologyByExample.BiconnectedSpace Prop) (TopologyByExample.HasDispersionPoint Prop) fact130 h255
  exact h254

private theorem fact132 : Finite Prop := inferInstance

private theorem fact133 : SecondCountableTopology Prop := by
  have h258 : (Finite Prop) → (SecondCountableTopology Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-second-countable» (X := X) : SecondCountableTopology Prop)
  have h257 : SecondCountableTopology Prop := propLogic0 (Finite Prop) (SecondCountableTopology Prop) fact132 h258
  exact h257

private theorem fact134 : HereditarilyLindelofSpace Prop := by
  have h259 : (SecondCountableTopology Prop) → (HereditarilyLindelofSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : SecondCountableTopology Prop := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace Prop)
  have h256 : HereditarilyLindelofSpace Prop := propLogic1 (HereditarilyLindelofSpace Prop) (SecondCountableTopology Prop) fact133 h259
  exact h256

private theorem fact135 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace

private theorem fact136 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace

private theorem fact137 : PreconnectedSpace Prop := by
  have h262 : (TopologyByExample.PathPreconnectedSpace Prop) → (PreconnectedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Prop := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace Prop)
  have h261 : PreconnectedSpace Prop := propLogic1 (PreconnectedSpace Prop) (TopologyByExample.PathPreconnectedSpace Prop) fact136 h262
  exact h261

private theorem fact138 : TopologyByExample.LocalHomotopy.OpenComponents (Prop) := by
  have h263 : (PreconnectedSpace Prop) → (TopologyByExample.LocalHomotopy.OpenComponents (Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : PreconnectedSpace Prop := h1
    exact («conditional_rule.connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents (Prop))
  have h260 : TopologyByExample.LocalHomotopy.OpenComponents (Prop) := propLogic0 (PreconnectedSpace Prop) (TopologyByExample.LocalHomotopy.OpenComponents (Prop)) fact137 h263
  exact h260

private theorem fact139 : TopologyByExample.LocalHomotopy.OpenPathComponents (Prop) := by
  have h265 : (TopologyByExample.PathPreconnectedSpace Prop) → (TopologyByExample.LocalHomotopy.OpenPathComponents (Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Prop := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (Prop))
  have h264 : TopologyByExample.LocalHomotopy.OpenPathComponents (Prop) := propLogic1 (TopologyByExample.LocalHomotopy.OpenPathComponents (Prop)) (TopologyByExample.PathPreconnectedSpace Prop) fact136 h265
  exact h264

private theorem fact140 : Countable Prop := by
  have h269 : (Finite Prop) → (Countable Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable Prop)
  have h268 : Countable Prop := propLogic1 (Countable Prop) (Finite Prop) fact132 h269
  exact h268

private theorem fact141 : TopologyByExample.ScottTopologySpace Prop := by
  have h271 : (Finite Prop) → (TopologyByExample.ScottTopologySpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-scott» (X := X) : TopologyByExample.ScottTopologySpace Prop)
  have h270 : TopologyByExample.ScottTopologySpace Prop := propLogic0 (Finite Prop) (TopologyByExample.ScottTopologySpace Prop) fact132 h271
  exact h270

private theorem fact142 : SequentialSpace Prop := by
  have h272 : (Countable Prop) → (TopologyByExample.ScottTopologySpace Prop) → (SequentialSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : Countable Prop := h1
    let : TopologyByExample.ScottTopologySpace Prop := h2
    exact («conditional_rule.countable-scott-implies-sequential» (X := X) : SequentialSpace Prop)
  have h267 : SequentialSpace Prop := propLogic18 (Countable Prop) (TopologyByExample.ScottTopologySpace Prop) (SequentialSpace Prop) fact140 fact141 h272
  exact h267

private theorem fact143 : TopologyByExample.RadialMore.Pseudo Prop := by
  have h273 : (SequentialSpace Prop) → (TopologyByExample.RadialMore.Pseudo Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : SequentialSpace Prop := h1
    exact («conditional_rule.sequential-implies-pseudoradial» (X := X) : TopologyByExample.RadialMore.Pseudo Prop)
  have h266 : TopologyByExample.RadialMore.Pseudo Prop := propLogic1 (TopologyByExample.RadialMore.Pseudo Prop) (SequentialSpace Prop) fact142 h273
  exact h266

private theorem fact144 : T0Space Prop := inferInstance

private theorem fact145 : TopologyByExample.SoberSpace Prop := by
  have h278 : (T0Space Prop) → (TopologyByExample.HasDispersionPoint Prop) → (TopologyByExample.SoberSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : T0Space Prop := h1
    let : TopologyByExample.HasDispersionPoint Prop := h2
    exact («conditional_rule.t0-has-dispersion-point-implies-sober» (X := X) : TopologyByExample.SoberSpace Prop)
  have h277 : TopologyByExample.SoberSpace Prop := propLogic13 (TopologyByExample.HasDispersionPoint Prop) (TopologyByExample.SoberSpace Prop) (T0Space Prop) fact144 fact130 h278
  exact h277

private theorem condition146 : Nonempty Prop := by
  have h279 : Nonempty Prop := inferInstance
  exact h279

private theorem fact147 : ContractibleSpace Prop := by
  have h280 : Nonempty Prop := condition146
  have h281 : (TopologyByExample.SoberSpace Prop) → (PreirreducibleSpace Prop) → (ContractibleSpace Prop) := by
    clear * - h280
    let X : Type _ := Prop
    let : Nonempty Prop := h280
    intro h1 h2
    let : TopologyByExample.SoberSpace Prop := h1
    let : PreirreducibleSpace Prop := h2
    exact («conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace Prop)
  have h276 : ContractibleSpace Prop := propLogic14 (ContractibleSpace Prop) (PreirreducibleSpace Prop) (TopologyByExample.SoberSpace Prop) fact145 fact135 h281
  exact h276

private theorem fact148 : TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop) := by
  have h282 : (ContractibleSpace Prop) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : ContractibleSpace Prop := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop))
  have h275 : TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop) := propLogic0 (ContractibleSpace Prop) (TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop)) fact147 h282
  exact h275

private theorem fact149 : TopologyByExample.LocalHomotopy.SemiContractible (Prop) := by
  have h283 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop)) → (TopologyByExample.LocalHomotopy.SemiContractible (Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (Prop))
  have h274 : TopologyByExample.LocalHomotopy.SemiContractible (Prop) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible (Prop)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (Prop)) fact148 h283
  exact h274

private theorem fact150 : TopologyByExample.RadialMore.SigmaConnected Prop := by
  have h285 : (TopologyByExample.PathPreconnectedSpace Prop) → (TopologyByExample.RadialMore.SigmaConnected Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.PathPreconnectedSpace Prop := h1
    exact («conditional_rule.path-connected-implies-sigma-connected» (X := X) : TopologyByExample.RadialMore.SigmaConnected Prop)
  have h284 : TopologyByExample.RadialMore.SigmaConnected Prop := propLogic0 (TopologyByExample.PathPreconnectedSpace Prop) (TopologyByExample.RadialMore.SigmaConnected Prop) fact136 h285
  exact h284

private theorem fact151 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space

private theorem fact152 : ¬(TopologyByExample.MonotonicallyNormalSpace Prop) := by
  have h287 : (TopologyByExample.MonotonicallyNormalSpace Prop) → (T1Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.MonotonicallyNormalSpace Prop := h1
    exact («conditional_rule.monotonically-normal-implies-t1» (X := X) : T1Space Prop)
  have h286 : ¬(TopologyByExample.MonotonicallyNormalSpace Prop) := propLogic6 (TopologyByExample.MonotonicallyNormalSpace Prop) (T1Space Prop) fact151 h287
  exact h286

private theorem fact153 : ¬(R0Space Prop) := by
  have h290 : (R0Space Prop) → (T0Space Prop) → (T1Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : R0Space Prop := h1
    let : T0Space Prop := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space Prop)
  have h289 : ¬(R0Space Prop) := propLogic7 (R0Space Prop) (T0Space Prop) (T1Space Prop) fact144 fact151 h290
  exact h289

private theorem fact154 : ¬(PerfectlyNormalSpace Prop) := by
  have h291 : (PerfectlyNormalSpace Prop) → (R0Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : PerfectlyNormalSpace Prop := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space Prop)
  have h288 : ¬(PerfectlyNormalSpace Prop) := propLogic6 (PerfectlyNormalSpace Prop) (R0Space Prop) fact153 h291
  exact h288

private theorem fact155 : TopologyByExample.StronglyConnectedSpace Prop := by
  have h295 : (PreirreducibleSpace Prop) → (TopologyByExample.StronglyConnectedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : PreirreducibleSpace Prop := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace Prop)
  have h294 : TopologyByExample.StronglyConnectedSpace Prop := propLogic0 (PreirreducibleSpace Prop) (TopologyByExample.StronglyConnectedSpace Prop) fact135 h295
  exact h294

private theorem fact156 : ¬(Subsingleton Prop) := by
  have h297 : (Subsingleton Prop) → (T1Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Subsingleton Prop := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.t1.True» (X := X) : T1Space Prop)
  have h296 : ¬(Subsingleton Prop) := propLogic6 (Subsingleton Prop) (T1Space Prop) fact151 h297
  exact h296

private theorem fact157 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) := by
  have h298 : (TopologyByExample.StronglyConnectedSpace Prop) → (TopologyByExample.FunctionallyHausdorffSpace Prop) → (Subsingleton Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace Prop := h1
    let : TopologyByExample.FunctionallyHausdorffSpace Prop := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton Prop)
  have h293 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) := propLogic9 (TopologyByExample.FunctionallyHausdorffSpace Prop) (TopologyByExample.StronglyConnectedSpace Prop) (Subsingleton Prop) fact155 fact156 h298
  exact h293

private theorem fact158 : ¬(TopologyByExample.SubmetrizableSpace Prop) := by
  have h299 : (TopologyByExample.SubmetrizableSpace Prop) → (TopologyByExample.FunctionallyHausdorffSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.SubmetrizableSpace Prop := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace Prop)
  have h292 : ¬(TopologyByExample.SubmetrizableSpace Prop) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace Prop) (TopologyByExample.SubmetrizableSpace Prop) fact157 h299
  exact h292

private theorem fact159 : TopologyByExample.BasicallyDisconnectedSpace Prop := by
  have h301 : (TopologyByExample.StronglyConnectedSpace Prop) → (TopologyByExample.BasicallyDisconnectedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.StronglyConnectedSpace Prop := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace Prop)
  have h300 : TopologyByExample.BasicallyDisconnectedSpace Prop := propLogic1 (TopologyByExample.BasicallyDisconnectedSpace Prop) (TopologyByExample.StronglyConnectedSpace Prop) fact155 h301
  exact h300

private theorem fact160 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace Prop) := by
  have h303 : (TopologyByExample.LocallyPseudoMetrizableSpace Prop) → (R0Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.LocallyPseudoMetrizableSpace Prop := h1
    exact («conditional_rule.locally-pseudometrizable-implies-r0» (X := X) : R0Space Prop)
  have h302 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace Prop) := propLogic6 (TopologyByExample.LocallyPseudoMetrizableSpace Prop) (R0Space Prop) fact153 h303
  exact h302

private theorem fact161 : ¬(T2Space Prop) := by
  have h307 : (T2Space Prop) → (T1Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : T2Space Prop := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space Prop)
  have h306 : ¬(T2Space Prop) := propLogic5 (T1Space Prop) (T2Space Prop) fact151 h307
  exact h306

private theorem fact162 : ¬(TotallySeparatedSpace Prop) := by
  have h308 : (TotallySeparatedSpace Prop) → (T2Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TotallySeparatedSpace Prop := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space Prop)
  have h305 : ¬(TotallySeparatedSpace Prop) := propLogic5 (T2Space Prop) (TotallySeparatedSpace Prop) fact161 h308
  exact h305

private theorem fact163 : ¬(ZeroDimensionalSpace Prop) := by
  have h309 : (ZeroDimensionalSpace Prop) → (T0Space Prop) → (TotallySeparatedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : ZeroDimensionalSpace Prop := h1
    let : T0Space Prop := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace Prop)
  have h304 : ¬(ZeroDimensionalSpace Prop) := propLogic19 (T0Space Prop) (TotallySeparatedSpace Prop) (ZeroDimensionalSpace Prop) fact144 fact162 h309
  exact h304

private theorem fact164 : ¬(TopologyByExample.GDeltaSpace Prop) := by
  have h311 : (TopologyByExample.GDeltaSpace Prop) → (R0Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.GDeltaSpace Prop := h1
    exact («conditional_rule.gdelta-space-implies-r0» (X := X) : R0Space Prop)
  have h310 : ¬(TopologyByExample.GDeltaSpace Prop) := propLogic6 (TopologyByExample.GDeltaSpace Prop) (R0Space Prop) fact153 h311
  exact h310

private theorem fact165 : ¬(TopologyByExample.OpenOrbitsSpace Prop) := by
  have h314 : (TopologyByExample.AlmostDiscreteSpace Prop) → (¬(TopologyByExample.OpenOrbitsSpace Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace Prop := h1
    exact («conditional_rule.almost-discrete-implies-not-open-orbits» (X := X) : ¬(TopologyByExample.OpenOrbitsSpace Prop))
  have h313 : ¬(TopologyByExample.OpenOrbitsSpace Prop) := propLogic20 (TopologyByExample.AlmostDiscreteSpace Prop) (TopologyByExample.OpenOrbitsSpace Prop) fact129 h314
  exact h313

private theorem fact166 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) := by
  have h315 : (TopologyByExample.StronglyLocallyHomogeneousSpace Prop) → (TopologyByExample.OpenOrbitsSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace Prop := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace Prop)
  have h312 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) := propLogic5 (TopologyByExample.OpenOrbitsSpace Prop) (TopologyByExample.StronglyLocallyHomogeneousSpace Prop) fact165 h315
  exact h312

private theorem fact167 : TopologicalSpace.NoetherianSpace Prop := by
  have h318 : (Finite Prop) → (TopologicalSpace.NoetherianSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace Prop)
  have h317 : TopologicalSpace.NoetherianSpace Prop := propLogic0 (Finite Prop) (TopologicalSpace.NoetherianSpace Prop) fact132 h318
  exact h317

private theorem fact168 : PrespectralSpace Prop := by
  have h319 : (TopologicalSpace.NoetherianSpace Prop) → (PrespectralSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologicalSpace.NoetherianSpace Prop := h1
    exact («conditional_rule.noetherian-implies-compact-open-basis» (X := X) : PrespectralSpace Prop)
  have h316 : PrespectralSpace Prop := propLogic1 (PrespectralSpace Prop) (TopologicalSpace.NoetherianSpace Prop) fact167 h319
  exact h316

private theorem fact169 : ¬(RegularSpace Prop) := by
  have h323 : (RegularSpace Prop) → (R0Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : RegularSpace Prop := h1
    exact («conditional_rule.regular-implies-r0» (X := X) : R0Space Prop)
  have h322 : ¬(RegularSpace Prop) := propLogic5 (R0Space Prop) (RegularSpace Prop) fact153 h323
  exact h322

private theorem fact170 : ¬(CompletelyRegularSpace Prop) := by
  have h324 : (CompletelyRegularSpace Prop) → (RegularSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : CompletelyRegularSpace Prop := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace Prop)
  have h321 : ¬(CompletelyRegularSpace Prop) := propLogic6 (CompletelyRegularSpace Prop) (RegularSpace Prop) fact169 h324
  exact h321

private theorem fact171 : ¬(TopologyByExample.EmbedsInWGroup Prop) := by
  have h325 : (TopologyByExample.EmbedsInWGroup Prop) → (CompletelyRegularSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.EmbedsInWGroup Prop := h1
    exact («conditional_rule.embeds-in-w-group-implies-completely-regular» (X := X) : CompletelyRegularSpace Prop)
  have h320 : ¬(TopologyByExample.EmbedsInWGroup Prop) := propLogic5 (CompletelyRegularSpace Prop) (TopologyByExample.EmbedsInWGroup Prop) fact170 h325
  exact h320

private theorem fact172 : TopologyByExample.DoorSpace Prop := by
  have h327 : (TopologyByExample.AlmostDiscreteSpace Prop) → (TopologyByExample.DoorSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace Prop := h1
    exact («conditional_rule.almost-discrete-implies-door» (X := X) : TopologyByExample.DoorSpace Prop)
  have h326 : TopologyByExample.DoorSpace Prop := propLogic0 (TopologyByExample.AlmostDiscreteSpace Prop) (TopologyByExample.DoorSpace Prop) fact129 h327
  exact h326

private theorem fact173 : TopologyByExample.FiniteCantorBendixsonRankSpace Prop := by
  have h329 : (Finite Prop) → (T0Space Prop) → (TopologyByExample.FiniteCantorBendixsonRankSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : Finite Prop := h1
    let : T0Space Prop := h2
    exact («conditional_rule.finite-t0-implies-finite-cantor-bendixson-rank» (X := X) : TopologyByExample.FiniteCantorBendixsonRankSpace Prop)
  have h328 : TopologyByExample.FiniteCantorBendixsonRankSpace Prop := propLogic2 (Finite Prop) (TopologyByExample.FiniteCantorBendixsonRankSpace Prop) (T0Space Prop) fact132 fact144 h329
  exact h328

private theorem fact174 : TopologyByExample.HasClosedPoint Prop := by
  have h331 : (T0Space Prop) → (TopologyByExample.HasDispersionPoint Prop) → (TopologyByExample.HasClosedPoint Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : T0Space Prop := h1
    let : TopologyByExample.HasDispersionPoint Prop := h2
    exact («conditional_rule.t0-has-dispersion-point-implies-has-closed-point» (X := X) : TopologyByExample.HasClosedPoint Prop)
  have h330 : TopologyByExample.HasClosedPoint Prop := propLogic14 (TopologyByExample.HasClosedPoint Prop) (TopologyByExample.HasDispersionPoint Prop) (T0Space Prop) fact144 fact130 h331
  exact h330

private theorem fact175 : CompactSpace Prop := by
  have h334 : (Finite Prop) → (CompactSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace Prop)
  have h333 : CompactSpace Prop := propLogic1 (CompactSpace Prop) (Finite Prop) fact132 h334
  exact h333

private theorem fact176 : TopologyByExample.CompactTests.KOmega false Prop := by
  have h335 : (CompactSpace Prop) → (TopologyByExample.CompactTests.KOmega false Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : CompactSpace Prop := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false Prop)
  have h332 : TopologyByExample.CompactTests.KOmega false Prop := propLogic0 (CompactSpace Prop) (TopologyByExample.CompactTests.KOmega false Prop) fact175 h335
  exact h332

private theorem fact177 : ¬(IndiscreteTopology Prop) := by
  have h338 : (IndiscreteTopology Prop) → (T0Space Prop) → (Subsingleton Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : IndiscreteTopology Prop := h1
    let : T0Space Prop := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton Prop)
  have h337 : ¬(IndiscreteTopology Prop) := propLogic21 (IndiscreteTopology Prop) (Subsingleton Prop) (T0Space Prop) fact144 fact156 h338
  exact h337

private theorem fact178 : ¬(TopologyByExample.SemiregularSpace Prop) := by
  have h339 : (PreirreducibleSpace Prop) → (TopologyByExample.SemiregularSpace Prop) → (IndiscreteTopology Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : PreirreducibleSpace Prop := h1
    let : TopologyByExample.SemiregularSpace Prop := h2
    exact («conditional_rule.hyperconnected-semiregular-implies-indiscrete» (X := X) : IndiscreteTopology Prop)
  have h336 : ¬(TopologyByExample.SemiregularSpace Prop) := propLogic3 (PreirreducibleSpace Prop) (IndiscreteTopology Prop) (TopologyByExample.SemiregularSpace Prop) fact135 fact177 h339
  exact h336

private theorem fact179 : CompletelyNormalSpace Prop := inferInstance

private theorem fact180 : TopologyByExample.HereditarilyConnectedSpace Prop := by
  have h341 : (PreirreducibleSpace Prop) → (CompletelyNormalSpace Prop) → (TopologyByExample.HereditarilyConnectedSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : PreirreducibleSpace Prop := h1
    let : CompletelyNormalSpace Prop := h2
    exact («conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := X) : TopologyByExample.HereditarilyConnectedSpace Prop)
  have h340 : TopologyByExample.HereditarilyConnectedSpace Prop := propLogic13 (CompletelyNormalSpace Prop) (TopologyByExample.HereditarilyConnectedSpace Prop) (PreirreducibleSpace Prop) fact135 fact179 h341
  exact h340

private theorem fact181 : ¬(TopologyByExample.ProximalSpace Prop) := by
  have h343 : (TopologyByExample.ProximalSpace Prop) → (CompletelyRegularSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.ProximalSpace Prop := h1
    exact («conditional_rule.proximal-implies-completely-regular» (X := X) : CompletelyRegularSpace Prop)
  have h342 : ¬(TopologyByExample.ProximalSpace Prop) := propLogic5 (CompletelyRegularSpace Prop) (TopologyByExample.ProximalSpace Prop) fact170 h343
  exact h342

private theorem fact182 : TopologyByExample.CoverGames.Wins .point .one .current Prop := by
  have h345 : (Countable Prop) → (TopologyByExample.CoverGames.Wins .point .one .current Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Countable Prop := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current Prop)
  have h344 : TopologyByExample.CoverGames.Wins .point .one .current Prop := propLogic0 (Countable Prop) (TopologyByExample.CoverGames.Wins .point .one .current Prop) fact140 h345
  exact h344

private theorem fact183 : Cardinal.mk Prop < Cardinal.continuum := by
  have h348 : (Countable Prop) → (Cardinal.mk Prop < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Countable Prop := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk Prop < Cardinal.continuum)
  have h347 : Cardinal.mk Prop < Cardinal.continuum := propLogic1 (Cardinal.mk Prop < Cardinal.continuum) (Countable Prop) fact140 h348
  exact h347

private theorem fact184 : ¬(Cardinal.mk Prop = Cardinal.continuum) := by
  have h349 : (Cardinal.mk Prop = Cardinal.continuum) → (¬(Cardinal.mk Prop < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk Prop < Cardinal.continuum))
  have h346 : ¬(Cardinal.mk Prop = Cardinal.continuum) := propLogic16 (Cardinal.mk Prop = Cardinal.continuum) (Cardinal.mk Prop < Cardinal.continuum) fact183 h349
  exact h346

private theorem fact185 : TopologyByExample.UltraparacompactSpace Prop := TopologyByExample.sierpinski_ultra

private theorem fact186 : CountablyCompactSpace Prop := by
  have h352 : (CompactSpace Prop) → (CountablyCompactSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : CompactSpace Prop := h1
    exact («conditional_rule.compact-implies-countably-compact» (X := X) : CountablyCompactSpace Prop)
  have h351 : CountablyCompactSpace Prop := propLogic0 (CompactSpace Prop) (CountablyCompactSpace Prop) fact175 h352
  exact h351

private theorem fact187 : ∀ s : Set Prop, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h353 : (CountablyCompactSpace Prop) → (∀ s : Set Prop, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : CountablyCompactSpace Prop := h1
    exact («conditional_rule.countably-compact-implies-limit-point-compact» (X := X) : ∀ s : Set Prop, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h350 : ∀ s : Set Prop, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic0 (CountablyCompactSpace Prop) (∀ s : Set Prop, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact186 h353
  exact h350

private theorem fact188 : TopologyByExample.ScatteredSpace Prop := by
  have h356 : (TopologyByExample.AlmostDiscreteSpace Prop) → (TopologyByExample.ScatteredSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace Prop := h1
    exact («conditional_rule.almost-discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace Prop)
  have h355 : TopologyByExample.ScatteredSpace Prop := propLogic0 (TopologyByExample.AlmostDiscreteSpace Prop) (TopologyByExample.ScatteredSpace Prop) fact129 h356
  exact h355

private theorem fact189 : ¬(DiscreteTopology Prop) := by
  have h358 : (TopologyByExample.AlmostDiscreteSpace Prop) → (¬(DiscreteTopology Prop)) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace Prop := h1
    exact («conditional_rule.almost-discrete-implies-not-discrete» (X := X) : ¬(DiscreteTopology Prop))
  have h357 : ¬(DiscreteTopology Prop) := propLogic20 (TopologyByExample.AlmostDiscreteSpace Prop) (DiscreteTopology Prop) fact129 h358
  exact h357

private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace Prop) := by
  have h359 : (TopologyByExample.HomogeneousSpace Prop) → (TopologyByExample.ScatteredSpace Prop) → (DiscreteTopology Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace Prop := h1
    let : TopologyByExample.ScatteredSpace Prop := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology Prop)
  have h354 : ¬(TopologyByExample.HomogeneousSpace Prop) := propLogic22 (DiscreteTopology Prop) (TopologyByExample.HomogeneousSpace Prop) (TopologyByExample.ScatteredSpace Prop) fact188 fact189 h359
  exact h354

private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace Prop) := by
  have h361 : (TopologicalSpace.MetrizableSpace Prop) → (T2Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologicalSpace.MetrizableSpace Prop := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space Prop)
  have h360 : ¬(TopologicalSpace.MetrizableSpace Prop) := propLogic6 (TopologicalSpace.MetrizableSpace Prop) (T2Space Prop) fact161 h361
  exact h360

private theorem fact192 : TopologyByExample.AnticompactSpace Prop := by
  have h365 : (Finite Prop) → (TopologyByExample.AnticompactSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : Finite Prop := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace Prop)
  have h364 : TopologyByExample.AnticompactSpace Prop := propLogic1 (TopologyByExample.AnticompactSpace Prop) (Finite Prop) fact132 h365
  exact h364

private theorem fact193 : TopologyByExample.CoherentSpace Prop := by
  have h366 : (TopologyByExample.AnticompactSpace Prop) → (TopologyByExample.CoherentSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1
    let : TopologyByExample.AnticompactSpace Prop := h1
    exact («conditional_rule.anticompact-implies-coherent» (X := X) : TopologyByExample.CoherentSpace Prop)
  have h363 : TopologyByExample.CoherentSpace Prop := propLogic0 (TopologyByExample.AnticompactSpace Prop) (TopologyByExample.CoherentSpace Prop) fact192 h366
  exact h363

private theorem fact194 : SpectralSpace Prop := by
  have h367 : (CompactSpace Prop) → (TopologyByExample.SoberSpace Prop) → (TopologyByExample.CoherentSpace Prop) → (PrespectralSpace Prop) → (SpectralSpace Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2 h3 h4
    let : CompactSpace Prop := h1
    let : TopologyByExample.SoberSpace Prop := h2
    let : TopologyByExample.CoherentSpace Prop := h3
    let : PrespectralSpace Prop := h4
    exact («conditional_rule.compact-sober-coherent-compact-open-basis-implies-spectral» (X := X) : SpectralSpace Prop)
  have h362 : SpectralSpace Prop := propLogic23 (TopologyByExample.CoherentSpace Prop) (CompactSpace Prop) (PrespectralSpace Prop) (TopologyByExample.SoberSpace Prop) (SpectralSpace Prop) fact175 fact145 fact193 fact168 h367
  exact h362

private theorem fact195 : ¬(R1Space Prop) := by
  have h369 : (R1Space Prop) → (T0Space Prop) → (T2Space Prop) := by
    clear * -
    let X : Type _ := Prop
    intro h1 h2
    let : R1Space Prop := h1
    let : T0Space Prop := h2
    exact («conditional_rule.r1-t0-implies-t2» (X := X) : T2Space Prop)
  have h368 : ¬(R1Space Prop) := propLogic7 (R1Space Prop) (T0Space Prop) (T2Space Prop) fact144 fact161 h369
  exact h368

private theorem fact196 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace

private theorem fact197 : CompletelyRegularSpace TopologyByExample.ArensSpace := by
  have h374 : (ZeroDimensionalSpace TopologyByExample.ArensSpace) → (CompletelyRegularSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : ZeroDimensionalSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.zero-dimensional-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.ArensSpace)
  have h373 : CompletelyRegularSpace TopologyByExample.ArensSpace := propLogic1 (CompletelyRegularSpace TopologyByExample.ArensSpace) (ZeroDimensionalSpace TopologyByExample.ArensSpace) fact196 h374
  exact h373

private theorem fact198 : RegularSpace TopologyByExample.ArensSpace := by
  have h375 : (CompletelyRegularSpace TopologyByExample.ArensSpace) → (RegularSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : CompletelyRegularSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.ArensSpace)
  have h372 : RegularSpace TopologyByExample.ArensSpace := propLogic0 (CompletelyRegularSpace TopologyByExample.ArensSpace) (RegularSpace TopologyByExample.ArensSpace) fact197 h375
  exact h372

private theorem fact199 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace

private theorem fact200 : T0Space TopologyByExample.ArensSpace := by
  have h379 : (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) → (T0Space TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.ArensSpace)
  have h378 : T0Space TopologyByExample.ArensSpace := propLogic0 (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) (T0Space TopologyByExample.ArensSpace) fact199 h379
  exact h378

private theorem fact201 : TotallySeparatedSpace TopologyByExample.ArensSpace := by
  have h380 : (ZeroDimensionalSpace TopologyByExample.ArensSpace) → (T0Space TopologyByExample.ArensSpace) → (TotallySeparatedSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.ArensSpace := h1
    let : T0Space TopologyByExample.ArensSpace := h2
    exact («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := X) : TotallySeparatedSpace TopologyByExample.ArensSpace)
  have h377 : TotallySeparatedSpace TopologyByExample.ArensSpace := propLogic13 (T0Space TopologyByExample.ArensSpace) (TotallySeparatedSpace TopologyByExample.ArensSpace) (ZeroDimensionalSpace TopologyByExample.ArensSpace) fact196 fact200 h380
  exact h377

private theorem fact202 : T2Space TopologyByExample.ArensSpace := by
  have h381 : (TotallySeparatedSpace TopologyByExample.ArensSpace) → (T2Space TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TotallySeparatedSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.ArensSpace)
  have h376 : T2Space TopologyByExample.ArensSpace := propLogic1 (T2Space TopologyByExample.ArensSpace) (TotallySeparatedSpace TopologyByExample.ArensSpace) fact201 h381
  exact h376

private theorem fact203 : RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace := by
  have h382 : (RegularSpace TopologyByExample.ArensSpace) → (T2Space TopologyByExample.ArensSpace) → (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : RegularSpace TopologyByExample.ArensSpace := h1
    let : T2Space TopologyByExample.ArensSpace := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace)
  have h371 : RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace := propLogic2 (RegularSpace TopologyByExample.ArensSpace) (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) (T2Space TopologyByExample.ArensSpace) fact198 fact202 h382
  exact h371

private theorem fact204 : TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.countableKNetwork

private theorem fact205 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace := by
  have h383 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) → (TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace) → ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace := h2
    exact («conditional_rule.regular-hausdorff-countable-k-network-implies-aleph-zero-space» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace)
  have h370 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace := propLogic14 ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace) (TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace) (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) fact203 fact204 h383
  exact h370

private theorem fact206 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace

private theorem fact207 : ¬(TopologyByExample.WSpace TopologyByExample.ArensSpace) := by
  have h386 : (TopologyByExample.WSpace TopologyByExample.ArensSpace) → (FrechetUrysohnSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.WSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.ArensSpace)
  have h385 : ¬(TopologyByExample.WSpace TopologyByExample.ArensSpace) := propLogic5 (FrechetUrysohnSpace TopologyByExample.ArensSpace) (TopologyByExample.WSpace TopologyByExample.ArensSpace) fact206 h386
  exact h385

private theorem fact208 : ¬(TopologyByExample.EmbedsInWGroup TopologyByExample.ArensSpace) := by
  have h387 : (TopologyByExample.EmbedsInWGroup TopologyByExample.ArensSpace) → (TopologyByExample.WSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.EmbedsInWGroup TopologyByExample.ArensSpace := h1
    exact («conditional_rule.embeds-in-w-group-implies-w-space» (X := X) : TopologyByExample.WSpace TopologyByExample.ArensSpace)
  have h384 : ¬(TopologyByExample.EmbedsInWGroup TopologyByExample.ArensSpace) := propLogic6 (TopologyByExample.EmbedsInWGroup TopologyByExample.ArensSpace) (TopologyByExample.WSpace TopologyByExample.ArensSpace) fact207 h387
  exact h384

private theorem fact209 : Countable TopologyByExample.ArensSpace := inferInstance

private theorem fact210 : TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := by
  have h390 : (Countable TopologyByExample.ArensSpace) → (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : Countable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.countable-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork TopologyByExample.ArensSpace)
  have h389 : TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := propLogic0 (Countable TopologyByExample.ArensSpace) (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) fact209 h390
  exact h389

private theorem fact211 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := by
  have h391 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) → (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) → ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := h2
    exact («conditional_rule.regular-hausdorff-countable-network-implies-cosmic» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableNetwork TopologyByExample.ArensSpace)
  have h388 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := propLogic14 ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) fact203 fact210 h391
  exact h388

private theorem fact212 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) := by
  have h394 : (FirstCountableTopology TopologyByExample.ArensSpace) → (FrechetUrysohnSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : FirstCountableTopology TopologyByExample.ArensSpace := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.ArensSpace)
  have h393 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) := propLogic6 (FirstCountableTopology TopologyByExample.ArensSpace) (FrechetUrysohnSpace TopologyByExample.ArensSpace) fact206 h394
  exact h393

private theorem fact213 : ¬(TopologyByExample.Develop.Semi TopologyByExample.ArensSpace) := by
  have h395 : (TopologyByExample.Develop.Semi TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.Develop.Semi TopologyByExample.ArensSpace := h1
    exact («conditional_rule.semimetrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h392 : ¬(TopologyByExample.Develop.Semi TopologyByExample.ArensSpace) := propLogic5 (FirstCountableTopology TopologyByExample.ArensSpace) (TopologyByExample.Develop.Semi TopologyByExample.ArensSpace) fact212 h395
  exact h392

private theorem fact214 : TopologyByExample.CompactTests.KOmega false TopologyByExample.ArensSpace := TopologyByExample.CompactTests.arens

private theorem fact215 : HereditarilyLindelofSpace TopologyByExample.ArensSpace := by
  have h400 : (Countable TopologyByExample.ArensSpace) → (HereditarilyLindelofSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : Countable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace TopologyByExample.ArensSpace)
  have h399 : HereditarilyLindelofSpace TopologyByExample.ArensSpace := propLogic0 (Countable TopologyByExample.ArensSpace) (HereditarilyLindelofSpace TopologyByExample.ArensSpace) fact209 h400
  exact h399

private theorem fact216 : PerfectlyNormalSpace TopologyByExample.ArensSpace := by
  have h401 : (RegularSpace TopologyByExample.ArensSpace) → (HereditarilyLindelofSpace TopologyByExample.ArensSpace) → (PerfectlyNormalSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : RegularSpace TopologyByExample.ArensSpace := h1
    let : HereditarilyLindelofSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.ArensSpace)
  have h398 : PerfectlyNormalSpace TopologyByExample.ArensSpace := propLogic13 (HereditarilyLindelofSpace TopologyByExample.ArensSpace) (PerfectlyNormalSpace TopologyByExample.ArensSpace) (RegularSpace TopologyByExample.ArensSpace) fact198 fact215 h401
  exact h398

private theorem fact217 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) := by
  have h402 : (WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) → (PerfectlyNormalSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.ArensSpace := h1
    let : PerfectlyNormalSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h397 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) := propLogic8 (FirstCountableTopology TopologyByExample.ArensSpace) (PerfectlyNormalSpace TopologyByExample.ArensSpace) (WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) fact216 fact212 h402
  exact h397

private theorem fact218 : ¬(SigmaCompactSpace TopologyByExample.ArensSpace ∧ WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) := by
  have h403 : (SigmaCompactSpace TopologyByExample.ArensSpace ∧ WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) → (WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace TopologyByExample.ArensSpace)
  have h396 : ¬(SigmaCompactSpace TopologyByExample.ArensSpace ∧ WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) := propLogic6 (SigmaCompactSpace TopologyByExample.ArensSpace ∧ WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) (WeaklyLocallyCompactSpace TopologyByExample.ArensSpace) fact217 h403
  exact h396

private theorem fact219 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace := by
  have h406 : (T2Space TopologyByExample.ArensSpace) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : T2Space TopologyByExample.ArensSpace := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace)
  have h405 : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace) (T2Space TopologyByExample.ArensSpace) fact202 h406
  exact h405

private theorem fact220 : TopologyByExample.CompactTests.KOmega true TopologyByExample.ArensSpace := by
  have h407 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.ArensSpace) → (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace) → (TopologyByExample.CompactTests.KOmega true TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true TopologyByExample.ArensSpace)
  have h404 : TopologyByExample.CompactTests.KOmega true TopologyByExample.ArensSpace := propLogic2 (TopologyByExample.CompactTests.KOmega false TopologyByExample.ArensSpace) (TopologyByExample.CompactTests.KOmega true TopologyByExample.ArensSpace) (TopologyByExample.CompactTests.KOneHausdorff TopologyByExample.ArensSpace) fact214 fact219 h407
  exact h404

private theorem fact221 : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace := TopologyByExample.Develop.arens

private theorem fact222 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace

private theorem fact223 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := by
  have h410 : (SequentialSpace TopologyByExample.ArensSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : SequentialSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace)
  have h409 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := propLogic1 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (SequentialSpace TopologyByExample.ArensSpace) fact222 h410
  exact h409

private theorem fact224 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.ArensSpace) := by
  have h411 : (TopologyByExample.RadialMore.WellBased TopologyByExample.ArensSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.ArensSpace := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h408 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.ArensSpace) := propLogic19 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (TopologyByExample.RadialMore.WellBased TopologyByExample.ArensSpace) fact223 fact212 h411
  exact h408

private theorem fact225 : TopologyByExample.RadialMore.Weak TopologyByExample.ArensSpace := by
  have h413 : (TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace) → (TopologyByExample.RadialMore.Weak TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.symmetrizable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak TopologyByExample.ArensSpace)
  have h412 : TopologyByExample.RadialMore.Weak TopologyByExample.ArensSpace := propLogic0 (TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace) (TopologyByExample.RadialMore.Weak TopologyByExample.ArensSpace) fact221 h413
  exact h412

private theorem fact226 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace := by
  have h416 : (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) → (T0Space TopologyByExample.ArensSpace) → (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := h1
    let : T0Space TopologyByExample.ArensSpace := h2
    exact («conditional_rule.scattered-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.ArensSpace)
  have h415 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace := propLogic2 (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) (T0Space TopologyByExample.ArensSpace) fact199 fact200 h416
  exact h415

private theorem fact227 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) := by
  have h419 : (SecondCountableTopology TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : SecondCountableTopology TopologyByExample.ArensSpace := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h418 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) := propLogic5 (FirstCountableTopology TopologyByExample.ArensSpace) (SecondCountableTopology TopologyByExample.ArensSpace) fact212 h419
  exact h418

private theorem fact228 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) := by
  have h420 : (Countable TopologyByExample.ArensSpace) → (LocallyCompactSpace TopologyByExample.ArensSpace) → (T2Space TopologyByExample.ArensSpace) → (SecondCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2 h3
    let : Countable TopologyByExample.ArensSpace := h1
    let : LocallyCompactSpace TopologyByExample.ArensSpace := h2
    let : T2Space TopologyByExample.ArensSpace := h3
    exact («conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.ArensSpace)
  have h417 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) := propLogic24 (Countable TopologyByExample.ArensSpace) (LocallyCompactSpace TopologyByExample.ArensSpace) (SecondCountableTopology TopologyByExample.ArensSpace) (T2Space TopologyByExample.ArensSpace) fact209 fact202 fact227 h420
  exact h417

private theorem fact229 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) := by
  have h421 : (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) → (TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) → (LocallyCompactSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.ArensSpace := h1
    let : TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.sober-core-compact-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ArensSpace)
  have h414 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) := propLogic25 (TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) (LocallyCompactSpace TopologyByExample.ArensSpace) (TopologyByExample.SoberSpace TopologyByExample.ArensSpace) fact226 fact228 h421
  exact h414

private theorem fact230 : ¬(TopologyByExample.Develop.Developable TopologyByExample.ArensSpace) := by
  have h423 : (TopologyByExample.Develop.Developable TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.Develop.Developable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h422 : ¬(TopologyByExample.Develop.Developable TopologyByExample.ArensSpace) := propLogic6 (TopologyByExample.Develop.Developable TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) fact212 h423
  exact h422

private theorem fact231 : LindelofSpace TopologyByExample.ArensSpace := by
  have h426 : (Countable TopologyByExample.ArensSpace) → (LindelofSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : Countable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.ArensSpace)
  have h425 : LindelofSpace TopologyByExample.ArensSpace := propLogic0 (Countable TopologyByExample.ArensSpace) (LindelofSpace TopologyByExample.ArensSpace) fact209 h426
  exact h425

private theorem fact232 : TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace := by
  have h427 : (ZeroDimensionalSpace TopologyByExample.ArensSpace) → (LindelofSpace TopologyByExample.ArensSpace) → (TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.ArensSpace := h1
    let : LindelofSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace)
  have h424 : TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace := propLogic13 (LindelofSpace TopologyByExample.ArensSpace) (TopologyByExample.UltraparacompactSpace TopologyByExample.ArensSpace) (ZeroDimensionalSpace TopologyByExample.ArensSpace) fact196 fact231 h427
  exact h424

private theorem fact233 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.ArensSpace) := by
  have h429 : (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.locally-pseudometrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h428 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.ArensSpace) := propLogic5 (FirstCountableTopology TopologyByExample.ArensSpace) (TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.ArensSpace) fact212 h429
  exact h428

private theorem fact234 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace := by
  have h432 : (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.CountableNetwork TopologyByExample.ArensSpace := h1
    exact («conditional_rule.countable-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace)
  have h431 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace := propLogic0 (TopologyByExample.CountableNetwork TopologyByExample.ArensSpace) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) fact210 h432
  exact h431

private theorem fact235 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace := by
  have h433 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) → ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-network-implies-sigma-space» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace)
  have h430 : (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace := propLogic18 (RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) ((RegularSpace TopologyByExample.ArensSpace ∧ T2Space TopologyByExample.ArensSpace) ∧ TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.ArensSpace) fact203 fact234 h433
  exact h430

private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSpace) := by
  have h435 : (TopologicalSpace.MetrizableSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h434 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSpace) := propLogic5 (FirstCountableTopology TopologyByExample.ArensSpace) (TopologicalSpace.MetrizableSpace TopologyByExample.ArensSpace) fact212 h435
  exact h434

private theorem fact237 : ¬(TopologyByExample.ProximalSpace TopologyByExample.ArensSpace) := by
  have h437 : (TopologyByExample.ProximalSpace TopologyByExample.ArensSpace) → (TopologyByExample.WSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.ProximalSpace TopologyByExample.ArensSpace := h1
    exact («conditional_rule.proximal-implies-w-space» (X := X) : TopologyByExample.WSpace TopologyByExample.ArensSpace)
  have h436 : ¬(TopologyByExample.ProximalSpace TopologyByExample.ArensSpace) := propLogic6 (TopologyByExample.ProximalSpace TopologyByExample.ArensSpace) (TopologyByExample.WSpace TopologyByExample.ArensSpace) fact207 h437
  exact h436

private theorem fact238 : ¬(TopologyByExample.RadialSpace TopologyByExample.ArensSpace) := by
  have h439 : (TopologyByExample.RadialSpace TopologyByExample.ArensSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FrechetUrysohnSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.RadialSpace TopologyByExample.ArensSpace := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    exact («conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.ArensSpace)
  have h438 : ¬(TopologyByExample.RadialSpace TopologyByExample.ArensSpace) := propLogic19 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FrechetUrysohnSpace TopologyByExample.ArensSpace) (TopologyByExample.RadialSpace TopologyByExample.ArensSpace) fact223 fact206 h439
  exact h438

private theorem fact239 : T1Space TopologyByExample.ArensSpace := by
  have h442 : (TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace) → (T1Space TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1
    let : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace := h1
    exact («conditional_rule.symmetrizable-implies-t1» (X := X) : T1Space TopologyByExample.ArensSpace)
  have h441 : T1Space TopologyByExample.ArensSpace := propLogic0 (TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace) (T1Space TopologyByExample.ArensSpace) fact221 h442
  exact h441

private theorem fact240 : TotallyDisconnectedSpace TopologyByExample.ArensSpace := by
  have h443 : (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) → (T1Space TopologyByExample.ArensSpace) → (TotallyDisconnectedSpace TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := h1
    let : T1Space TopologyByExample.ArensSpace := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.ArensSpace)
  have h440 : TotallyDisconnectedSpace TopologyByExample.ArensSpace := propLogic18 (TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace) (T1Space TopologyByExample.ArensSpace) (TotallyDisconnectedSpace TopologyByExample.ArensSpace) fact199 fact239 h443
  exact h440

private theorem fact241 : TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ := TopologyByExample.LocalModels.long_line

private theorem fact242 : TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine := by
  have h446 : (TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ) → (TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine)
  have h445 : TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine := propLogic1 (TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine) (TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ) fact241 h446
  exact h445

private theorem fact243 : TopologyByExample.LocalModels.Variable false TopologyByExample.LongLine := by
  have h447 : (TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine) → (TopologyByExample.LocalModels.Variable false TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false TopologyByExample.LongLine)
  have h444 : TopologyByExample.LocalModels.Variable false TopologyByExample.LongLine := propLogic1 (TopologyByExample.LocalModels.Variable false TopologyByExample.LongLine) (TopologyByExample.LocalModels.Fixed false TopologyByExample.LongLine) fact242 h447
  exact h444

private theorem fact244 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace

private theorem fact245 : CountablyCompactSpace TopologyByExample.LongLine := by
  have h450 : (SeqCompactSpace TopologyByExample.LongLine) → (CountablyCompactSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : SeqCompactSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.sequentially-compact-implies-countably-compact» (X := X) : CountablyCompactSpace TopologyByExample.LongLine)
  have h449 : CountablyCompactSpace TopologyByExample.LongLine := propLogic1 (CountablyCompactSpace TopologyByExample.LongLine) (SeqCompactSpace TopologyByExample.LongLine) fact244 h450
  exact h449

private theorem fact246 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace

private theorem fact247 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LongLine) := by
  have h451 : (CountablyCompactSpace TopologyByExample.LongLine) → (TopologyByExample.MetaLindelofSpace TopologyByExample.LongLine) → (CompactSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LongLine := h1
    let : TopologyByExample.MetaLindelofSpace TopologyByExample.LongLine := h2
    exact («conditional_rule.countably-compact-meta-lindelof-implies-compact» (X := X) : CompactSpace TopologyByExample.LongLine)
  have h448 : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.LongLine) := propLogic26 (CompactSpace TopologyByExample.LongLine) (CountablyCompactSpace TopologyByExample.LongLine) (TopologyByExample.MetaLindelofSpace TopologyByExample.LongLine) fact245 fact246 h451
  exact h448

private theorem fact248 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)

private theorem fact249 : ¬(LindelofSpace TopologyByExample.LongLine) := by
  have h453 : (LindelofSpace TopologyByExample.LongLine) → (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : LindelofSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.lindelof-implies-weakly-lindelof» (X := X) : TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine)
  have h452 : ¬(LindelofSpace TopologyByExample.LongLine) := propLogic6 (LindelofSpace TopologyByExample.LongLine) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) fact248 h453
  exact h452

private theorem fact250 : ¬(SigmaCompactSpace TopologyByExample.LongLine) := by
  have h455 : (SigmaCompactSpace TopologyByExample.LongLine) → (LindelofSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : SigmaCompactSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.LongLine)
  have h454 : ¬(SigmaCompactSpace TopologyByExample.LongLine) := propLogic5 (LindelofSpace TopologyByExample.LongLine) (SigmaCompactSpace TopologyByExample.LongLine) fact249 h455
  exact h454

private theorem fact251 : ¬(SigmaCompactSpace TopologyByExample.LongLine ∧ WeaklyLocallyCompactSpace TopologyByExample.LongLine) := by
  have h457 : (SigmaCompactSpace TopologyByExample.LongLine ∧ WeaklyLocallyCompactSpace TopologyByExample.LongLine) → (SigmaCompactSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace TopologyByExample.LongLine)
  have h456 : ¬(SigmaCompactSpace TopologyByExample.LongLine ∧ WeaklyLocallyCompactSpace TopologyByExample.LongLine) := propLogic5 (SigmaCompactSpace TopologyByExample.LongLine) (SigmaCompactSpace TopologyByExample.LongLine ∧ WeaklyLocallyCompactSpace TopologyByExample.LongLine) fact250 h457
  exact h456

private theorem fact252 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) := by
  have h463 : (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) → (LindelofSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.menger-implies-lindelof» (X := X) (h1 := h1) : LindelofSpace TopologyByExample.LongLine)
  have h462 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) := propLogic5 (LindelofSpace TopologyByExample.LongLine) (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) fact249 h463
  exact h462

private theorem fact253 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) := by
  have h464 : (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) → (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.strategically-menger-implies-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine)
  have h461 : ¬(TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.LongLine) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) fact252 h464
  exact h461

private theorem fact254 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) := by
  have h465 : (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) → (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.2-markov-menger-implies-strategically-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine)
  have h460 : ¬(TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) := propLogic6 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) (TopologyByExample.CoverGames.Wins .point .fin .history TopologyByExample.LongLine) fact253 h465
  exact h460

private theorem fact255 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) := by
  have h466 : (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) → (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    exact («conditional_rule.markov-menger-implies-2-markov-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine)
  have h459 : ¬(TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .two TopologyByExample.LongLine) (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) fact254 h466
  exact h459

private theorem fact256 : ¬(TopologyByExample.CoverGames.SigmaRelative TopologyByExample.LongLine) := by
  have h467 : (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.LongLine) → (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.LongLine := h1
    exact («conditional_rule.sigma-relatively-compact-implies-markov-menger» (X := X) : TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine)
  have h458 : ¬(TopologyByExample.CoverGames.SigmaRelative TopologyByExample.LongLine) := propLogic5 (TopologyByExample.CoverGames.Wins .point .fin .current TopologyByExample.LongLine) (TopologyByExample.CoverGames.SigmaRelative TopologyByExample.LongLine) fact255 h467
  exact h458

private theorem fact257 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LongLine) := by
  have h469 : (CountablyCompactSpace TopologyByExample.LongLine) → (TopologyByExample.SubmetacompactSpace TopologyByExample.LongLine) → (CompactSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.LongLine := h1
    let : TopologyByExample.SubmetacompactSpace TopologyByExample.LongLine := h2
    exact («conditional_rule.countably-compact-submetacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.LongLine)
  have h468 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.LongLine) := propLogic26 (CompactSpace TopologyByExample.LongLine) (CountablyCompactSpace TopologyByExample.LongLine) (TopologyByExample.SubmetacompactSpace TopologyByExample.LongLine) fact245 fact246 h469
  exact h468

private theorem fact258 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition

private theorem fact259 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) := by
  have h472 : (TopologicalSpace.SeparableSpace TopologyByExample.LongLine) → (∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.LongLine := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h471 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) := propLogic5 (∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongLine) fact258 h472
  exact h471

private theorem fact260 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.LongLine) := by
  have h473 : (TopologyByExample.CountablePiWeight TopologyByExample.LongLine) → (TopologicalSpace.SeparableSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologyByExample.CountablePiWeight TopologyByExample.LongLine := h1
    exact («conditional_rule.countable-pi-weight-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.LongLine)
  have h470 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.LongLine) := propLogic6 (TopologyByExample.CountablePiWeight TopologyByExample.LongLine) (TopologicalSpace.SeparableSpace TopologyByExample.LongLine) fact259 h473
  exact h470

private theorem fact261 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology

private theorem fact262 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h477 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h476 : T2Space TopologyByExample.LongLine := propLogic0 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact261 h477
    exact h476

private theorem fact263 : T1Space TopologyByExample.LongLine := by
  have h478 : (T2Space TopologyByExample.LongLine) → (T1Space TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : T2Space TopologyByExample.LongLine := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.LongLine)
  have h475 : T1Space TopologyByExample.LongLine := propLogic1 (T1Space TopologyByExample.LongLine) (T2Space TopologyByExample.LongLine) fact262 h478
  exact h475

private theorem fact264 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) := by
  have h480 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) → (SigmaCompactSpace TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.LongLine)
  have h479 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) := propLogic6 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) (SigmaCompactSpace TopologyByExample.LongLine) fact250 h480
  exact h479

private theorem fact265 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.LongLine) := by
  have h481 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.LongLine) → (T1Space TopologyByExample.LongLine) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) := by
    clear * -
    let X : Type _ := TopologyByExample.LongLine
    intro h1 h2
    let : T1Space TopologyByExample.LongLine := h2
    exact («conditional_rule.k-omega-1-space-t1-implies-hemicompact» (X := X) (h1 := h1) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine)
  have h474 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.LongLine) := propLogic22 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.LongLine) (TopologyByExample.CompactTests.KOmega false TopologyByExample.LongLine) (T1Space TopologyByExample.LongLine) fact263 fact264 h481
  exact h474

private theorem fact266 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure

private theorem fact267 : CompletelyRegularSpace ℝ := by
  have h487 : (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) → (CompletelyRegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace ℝ)
  have h486 : CompletelyRegularSpace ℝ := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) (CompletelyRegularSpace ℝ) fact266 h487
  exact h486

private theorem fact268 : RegularSpace ℝ := by
  have h488 : (CompletelyRegularSpace ℝ) → (RegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CompletelyRegularSpace ℝ := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace ℝ)
  have h485 : RegularSpace ℝ := propLogic0 (CompletelyRegularSpace ℝ) (RegularSpace ℝ) fact267 h488
  exact h485

private theorem fact269 : RegularSpace (ℝ × ℝ) := by
  have h489 : (RegularSpace ℝ) → (RegularSpace ℝ) → (RegularSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : RegularSpace ℝ := h1
    let : RegularSpace ℝ := h2
    exact («conditional_rule.product-regular.forward» (X := X) (Y := Y) : RegularSpace (ℝ × ℝ))
  have h484 : RegularSpace (ℝ × ℝ) := propLogic27 (RegularSpace ℝ) (RegularSpace (ℝ × ℝ)) fact268 fact268 h489
  exact h484

private theorem fact270 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace

private theorem fact271 : T2Space ℝ := by
  have h492 : (TopologyByExample.CWComplexSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space ℝ)
  have h491 : T2Space ℝ := propLogic0 (TopologyByExample.CWComplexSpace ℝ) (T2Space ℝ) fact270 h492
  exact h491

private theorem fact272 : T2Space (ℝ × ℝ) := by
  have h493 : (T2Space ℝ) → (T2Space ℝ) → (T2Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T2Space ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (ℝ × ℝ))
  have h490 : T2Space (ℝ × ℝ) := propLogic27 (T2Space ℝ) (T2Space (ℝ × ℝ)) fact271 fact271 h493
  exact h490

private theorem fact273 : RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ) := by
  have h494 : (RegularSpace (ℝ × ℝ)) → (T2Space (ℝ × ℝ)) → (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : RegularSpace (ℝ × ℝ) := h1
    let : T2Space (ℝ × ℝ) := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ))
  have h483 : RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ) := propLogic2 (RegularSpace (ℝ × ℝ)) (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) (T2Space (ℝ × ℝ)) fact269 fact272 h494
  exact h483

private theorem fact274 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine

private theorem fact275 : SecondCountableTopology ℝ := by
  have h499 : (TopologyByExample.EmbeddableInRealLine ℝ) → (SecondCountableTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology ℝ)
  have h498 : SecondCountableTopology ℝ := propLogic0 (TopologyByExample.EmbeddableInRealLine ℝ) (SecondCountableTopology ℝ) fact274 h499
  exact h498

private theorem fact276 : SecondCountableTopology (ℝ × ℝ) := by
  have h500 : (SecondCountableTopology ℝ) → (SecondCountableTopology ℝ) → (SecondCountableTopology (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : SecondCountableTopology ℝ := h1
    let : SecondCountableTopology ℝ := h2
    exact («conditional_rule.product-second-countable» (X := X) (Y := Y) : SecondCountableTopology (ℝ × ℝ))
  have h497 : SecondCountableTopology (ℝ × ℝ) := propLogic27 (SecondCountableTopology ℝ) (SecondCountableTopology (ℝ × ℝ)) fact275 fact275 h500
  exact h497

private theorem fact277 : TopologyByExample.CountableKNetwork (ℝ × ℝ) := by
  have h501 : (SecondCountableTopology (ℝ × ℝ)) → (TopologyByExample.CountableKNetwork (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : SecondCountableTopology (ℝ × ℝ) := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork (ℝ × ℝ))
  have h496 : TopologyByExample.CountableKNetwork (ℝ × ℝ) := propLogic1 (TopologyByExample.CountableKNetwork (ℝ × ℝ)) (SecondCountableTopology (ℝ × ℝ)) fact276 h501
  exact h496

private theorem fact278 : TopologyByExample.CountableNetwork (ℝ × ℝ) := by
  have h502 : (TopologyByExample.CountableKNetwork (ℝ × ℝ)) → (TopologyByExample.CountableNetwork (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologyByExample.CountableKNetwork (ℝ × ℝ) := h1
    exact («conditional_rule.countable-k-network-implies-countable-network» (X := X) : TopologyByExample.CountableNetwork (ℝ × ℝ))
  have h495 : TopologyByExample.CountableNetwork (ℝ × ℝ) := propLogic0 (TopologyByExample.CountableKNetwork (ℝ × ℝ)) (TopologyByExample.CountableNetwork (ℝ × ℝ)) fact277 h502
  exact h495

private theorem fact279 : (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) ∧ TopologyByExample.CountableNetwork (ℝ × ℝ) := by
  have h503 : (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) → (TopologyByExample.CountableNetwork (ℝ × ℝ)) → ((RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) ∧ TopologyByExample.CountableNetwork (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : TopologyByExample.CountableNetwork (ℝ × ℝ) := h2
    exact («conditional_rule.regular-hausdorff-countable-network-implies-cosmic» (X := X) (h1 := h1) : (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) ∧ TopologyByExample.CountableNetwork (ℝ × ℝ))
  have h482 : (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) ∧ TopologyByExample.CountableNetwork (ℝ × ℝ) := propLogic14 ((RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) ∧ TopologyByExample.CountableNetwork (ℝ × ℝ)) (TopologyByExample.CountableNetwork (ℝ × ℝ)) (RegularSpace (ℝ × ℝ) ∧ T2Space (ℝ × ℝ)) fact273 fact278 h503
  exact h482

private theorem fact280 : ¬(TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) := TopologyByExample.LocalOrder.plane

private theorem fact281 : TopologyByExample.EuclideanEmbeddable ℝ := by
  have h506 : (TopologyByExample.EmbeddableInRealLine ℝ) → (TopologyByExample.EuclideanEmbeddable ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» (X := X) : TopologyByExample.EuclideanEmbeddable ℝ)
  have h505 : TopologyByExample.EuclideanEmbeddable ℝ := propLogic1 (TopologyByExample.EuclideanEmbeddable ℝ) (TopologyByExample.EmbeddableInRealLine ℝ) fact274 h506
  exact h505

private theorem fact282 : TopologyByExample.EuclideanEmbeddable (ℝ × ℝ) := by
  have h507 : (((TopologyByExample.EuclideanEmbeddable ℝ) → (TopologyByExample.EuclideanEmbeddable ℝ) → (TopologyByExample.EuclideanEmbeddable (ℝ × ℝ)))) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    exact («conditional_rule.product-embeddable-in-euclidean-space» (X := X) (Y := Y) : ((TopologyByExample.EuclideanEmbeddable ℝ) → (TopologyByExample.EuclideanEmbeddable ℝ) → (TopologyByExample.EuclideanEmbeddable (ℝ × ℝ))))
  have h504 : TopologyByExample.EuclideanEmbeddable (ℝ × ℝ) := propLogic28 (TopologyByExample.EuclideanEmbeddable ℝ) (TopologyByExample.EuclideanEmbeddable (ℝ × ℝ)) fact281 fact281 h507
  exact h504

private theorem fact283 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := by
  have h509 : (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (ℝ × ℝ))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (ℝ × ℝ))
  have h508 : ¬(∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) := propLogic6 (∃ o : LinearOrder (ℝ × ℝ), @OrderTopology (ℝ × ℝ) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (ℝ × ℝ)) fact280 h509
  exact h508

private theorem fact284 : TopologyByExample.SigmaLocallyFiniteBase ℝ := by
  have h515 : (SecondCountableTopology ℝ) → (TopologyByExample.SigmaLocallyFiniteBase ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SecondCountableTopology ℝ := h1
    exact («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase ℝ)
  have h514 : TopologyByExample.SigmaLocallyFiniteBase ℝ := propLogic0 (SecondCountableTopology ℝ) (TopologyByExample.SigmaLocallyFiniteBase ℝ) fact275 h515
  exact h514

private theorem fact285 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := by
  have h516 : (TopologyByExample.SigmaLocallyFiniteBase ℝ) → (TopologyByExample.SigmaLocallyFiniteBase ℝ) → (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteBase ℝ := h1
    let : TopologyByExample.SigmaLocallyFiniteBase ℝ := h2
    exact («conditional_rule.product-sigma-locally-finite-base.forward» (X := X) (Y := Y) : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ))
  have h513 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := propLogic27 (TopologyByExample.SigmaLocallyFiniteBase ℝ) (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) fact284 fact284 h516
  exact h513

private theorem fact286 : NormalSpace (ℝ × ℝ) := by
  have h517 : (RegularSpace (ℝ × ℝ)) → (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) → (NormalSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : RegularSpace (ℝ × ℝ) := h1
    let : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := h2
    exact («conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := X) : NormalSpace (ℝ × ℝ))
  have h512 : NormalSpace (ℝ × ℝ) := propLogic29 (NormalSpace (ℝ × ℝ)) (RegularSpace (ℝ × ℝ)) (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) fact269 fact285 h517
  exact h512

private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace

private theorem fact288 : TopologicalSpace.MetrizableSpace ℝ := by
  have h521 : (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℝ)
  have h520 : TopologicalSpace.MetrizableSpace ℝ := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace ℝ) fact287 h521
  exact h520

private theorem fact289 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) := by
  have h522 : (TopologicalSpace.MetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace ℝ := h1
    let : TopologicalSpace.MetrizableSpace ℝ := h2
    exact («conditional_rule.product-metrizable.forward» (X := X) (Y := Y) : TopologicalSpace.MetrizableSpace (ℝ × ℝ))
  have h519 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) := propLogic27 (TopologicalSpace.MetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) fact288 fact288 h522
  exact h519

private theorem fact290 : ParacompactSpace (ℝ × ℝ) := by
  have h523 : (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) → (ParacompactSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℝ × ℝ) := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace (ℝ × ℝ))
  have h518 : ParacompactSpace (ℝ × ℝ) := propLogic0 (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) (ParacompactSpace (ℝ × ℝ)) fact289 h523
  exact h518

private theorem fact291 : TopologyByExample.FullyT4Space (ℝ × ℝ) := by
  have h524 : (NormalSpace (ℝ × ℝ)) → (ParacompactSpace (ℝ × ℝ)) → (TopologyByExample.FullyT4Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : NormalSpace (ℝ × ℝ) := h1
    let : ParacompactSpace (ℝ × ℝ) := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space (ℝ × ℝ))
  have h511 : TopologyByExample.FullyT4Space (ℝ × ℝ) := propLogic29 (TopologyByExample.FullyT4Space (ℝ × ℝ)) (NormalSpace (ℝ × ℝ)) (ParacompactSpace (ℝ × ℝ)) fact286 fact290 h524
  exact h511

private theorem fact292 : T1Space ℝ := by
  have h527 : (T2Space ℝ) → (T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℝ)
  have h526 : T1Space ℝ := propLogic1 (T1Space ℝ) (T2Space ℝ) fact271 h527
  exact h526

private theorem fact293 : T1Space (ℝ × ℝ) := by
  have h528 : (T1Space ℝ) → (T1Space ℝ) → (T1Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : T1Space ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.product-t1.forward» (X := X) (Y := Y) : T1Space (ℝ × ℝ))
  have h525 : T1Space (ℝ × ℝ) := propLogic27 (T1Space ℝ) (T1Space (ℝ × ℝ)) fact292 fact292 h528
  exact h525

private theorem fact294 : TopologyByExample.FullyT4Space (ℝ × ℝ) ∧ T1Space (ℝ × ℝ) := by
  have h529 : (TopologyByExample.FullyT4Space (ℝ × ℝ)) → (T1Space (ℝ × ℝ)) → (TopologyByExample.FullyT4Space (ℝ × ℝ) ∧ T1Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : TopologyByExample.FullyT4Space (ℝ × ℝ) := h1
    let : T1Space (ℝ × ℝ) := h2
    exact («conditional_rule.fully-t4-t1-implies-fully-normal» (X := X) : TopologyByExample.FullyT4Space (ℝ × ℝ) ∧ T1Space (ℝ × ℝ))
  have h510 : TopologyByExample.FullyT4Space (ℝ × ℝ) ∧ T1Space (ℝ × ℝ) := propLogic29 (TopologyByExample.FullyT4Space (ℝ × ℝ) ∧ T1Space (ℝ × ℝ)) (TopologyByExample.FullyT4Space (ℝ × ℝ)) (T1Space (ℝ × ℝ)) fact291 fact293 h529
  exact h510

private theorem fact295 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet

private theorem fact296 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact

private theorem fact297 : WeaklyLocallyCompactSpace ℝ := by
  have h536 : (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) → (WeaklyLocallyCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace ℝ)
  have h535 : WeaklyLocallyCompactSpace ℝ := propLogic0 (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) (WeaklyLocallyCompactSpace ℝ) fact296 h536
  exact h535

private theorem fact298 : WeaklyLocallyCompactSpace (ℝ × ℝ) := by
  have h537 : (WeaklyLocallyCompactSpace ℝ) → (WeaklyLocallyCompactSpace ℝ) → (WeaklyLocallyCompactSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : WeaklyLocallyCompactSpace ℝ := h1
    let : WeaklyLocallyCompactSpace ℝ := h2
    exact («conditional_rule.product-weakly-locally-compact.forward» (X := X) (Y := Y) : WeaklyLocallyCompactSpace (ℝ × ℝ))
  have h534 : WeaklyLocallyCompactSpace (ℝ × ℝ) := propLogic27 (WeaklyLocallyCompactSpace ℝ) (WeaklyLocallyCompactSpace (ℝ × ℝ)) fact297 fact297 h537
  exact h534

private theorem fact299 : CompactlyGeneratedSpace (ℝ × ℝ) := by
  have h538 : (WeaklyLocallyCompactSpace (ℝ × ℝ)) → (T2Space (ℝ × ℝ)) → (CompactlyGeneratedSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : WeaklyLocallyCompactSpace (ℝ × ℝ) := h1
    let : T2Space (ℝ × ℝ) := h2
    exact («conditional_rule.weakly-locally-compact-t2-implies-k2-space» (X := X) : CompactlyGeneratedSpace (ℝ × ℝ))
  have h533 : CompactlyGeneratedSpace (ℝ × ℝ) := propLogic14 (CompactlyGeneratedSpace (ℝ × ℝ)) (T2Space (ℝ × ℝ)) (WeaklyLocallyCompactSpace (ℝ × ℝ)) fact298 fact272 h538
  exact h533

private theorem fact300 : CompactlyCoherentSpace (ℝ × ℝ) := by
  have h539 : (CompactlyGeneratedSpace (ℝ × ℝ)) → (CompactlyCoherentSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : CompactlyGeneratedSpace (ℝ × ℝ) := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace (ℝ × ℝ))
  have h532 : CompactlyCoherentSpace (ℝ × ℝ) := propLogic1 (CompactlyCoherentSpace (ℝ × ℝ)) (CompactlyGeneratedSpace (ℝ × ℝ)) fact299 h539
  exact h532

private theorem fact301 : SigmaCompactSpace ℝ := by
  have h543 : (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) → (SigmaCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace ℝ)
  have h542 : SigmaCompactSpace ℝ := propLogic1 (SigmaCompactSpace ℝ) (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) fact296 h543
  exact h542

private theorem fact302 : SigmaCompactSpace (ℝ × ℝ) := by
  have h544 : (SigmaCompactSpace ℝ) → (SigmaCompactSpace ℝ) → (SigmaCompactSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : SigmaCompactSpace ℝ := h1
    let : SigmaCompactSpace ℝ := h2
    exact («conditional_rule.product-sigma-compact.forward» (X := X) (Y := Y) : SigmaCompactSpace (ℝ × ℝ))
  have h541 : SigmaCompactSpace (ℝ × ℝ) := propLogic27 (SigmaCompactSpace ℝ) (SigmaCompactSpace (ℝ × ℝ)) fact301 fact301 h544
  exact h541

private theorem fact303 : TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ) := by
  have h545 : (WeaklyLocallyCompactSpace (ℝ × ℝ)) → (SigmaCompactSpace (ℝ × ℝ)) → (TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : WeaklyLocallyCompactSpace (ℝ × ℝ) := h1
    let : SigmaCompactSpace (ℝ × ℝ) := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ))
  have h540 : TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ) := propLogic14 (TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ)) (SigmaCompactSpace (ℝ × ℝ)) (WeaklyLocallyCompactSpace (ℝ × ℝ)) fact298 fact302 h545
  exact h540

private theorem fact304 : TopologyByExample.CompactTests.KOmega false (ℝ × ℝ) := by
  have h546 : (CompactlyCoherentSpace (ℝ × ℝ)) → (TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ)) → (TopologyByExample.CompactTests.KOmega false (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : CompactlyCoherentSpace (ℝ × ℝ) := h1
    let : TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ) := h2
    exact («conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (ℝ × ℝ))
  have h531 : TopologyByExample.CompactTests.KOmega false (ℝ × ℝ) := propLogic13 (TopologyByExample.CompactTests.Hemicompact (ℝ × ℝ)) (TopologyByExample.CompactTests.KOmega false (ℝ × ℝ)) (CompactlyCoherentSpace (ℝ × ℝ)) fact300 fact303 h546
  exact h531

private theorem fact305 : TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ) := by
  have h548 : (T2Space (ℝ × ℝ)) → (TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : T2Space (ℝ × ℝ) := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ))
  have h547 : TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ) := propLogic1 (TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ)) (T2Space (ℝ × ℝ)) fact272 h548
  exact h547

private theorem fact306 : TopologyByExample.CompactTests.KOmega true (ℝ × ℝ) := by
  have h549 : (TopologyByExample.CompactTests.KOmega false (ℝ × ℝ)) → (TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ)) → (TopologyByExample.CompactTests.KOmega true (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ) := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true (ℝ × ℝ))
  have h530 : TopologyByExample.CompactTests.KOmega true (ℝ × ℝ) := propLogic2 (TopologyByExample.CompactTests.KOmega false (ℝ × ℝ)) (TopologyByExample.CompactTests.KOmega true (ℝ × ℝ)) (TopologyByExample.CompactTests.KOneHausdorff (ℝ × ℝ)) fact304 fact305 h549
  exact h530

private theorem fact307 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane

private theorem fact308 : PerfectlyNormalSpace (ℝ × ℝ) := by
  have h552 : (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) → (PerfectlyNormalSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℝ × ℝ) := h1
    exact («conditional_rule.metrizable-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace (ℝ × ℝ))
  have h551 : PerfectlyNormalSpace (ℝ × ℝ) := propLogic0 (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) (PerfectlyNormalSpace (ℝ × ℝ)) fact289 h552
  exact h551

private theorem fact309 : PerfectlyNormalSpace (ℝ × ℝ) ∧ T1Space (ℝ × ℝ) := by
  have h553 : (PerfectlyNormalSpace (ℝ × ℝ)) → (T1Space (ℝ × ℝ)) → (PerfectlyNormalSpace (ℝ × ℝ) ∧ T1Space (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : PerfectlyNormalSpace (ℝ × ℝ) := h1
    let : T1Space (ℝ × ℝ) := h2
    exact («conditional_rule.conditions-imply-perfectly-normal-t1» (X := X) : PerfectlyNormalSpace (ℝ × ℝ) ∧ T1Space (ℝ × ℝ))
  have h550 : PerfectlyNormalSpace (ℝ × ℝ) ∧ T1Space (ℝ × ℝ) := propLogic2 (PerfectlyNormalSpace (ℝ × ℝ)) (PerfectlyNormalSpace (ℝ × ℝ) ∧ T1Space (ℝ × ℝ)) (T1Space (ℝ × ℝ)) fact308 fact293 h553
  exact h550

private theorem fact310 : TopologyByExample.Develop.Developable (ℝ × ℝ) := by
  have h556 : (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) → (TopologyByExample.Develop.Developable (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (ℝ × ℝ) := h1
    exact («conditional_rule.metrizable-implies-developable» (X := X) : TopologyByExample.Develop.Developable (ℝ × ℝ))
  have h555 : TopologyByExample.Develop.Developable (ℝ × ℝ) := propLogic1 (TopologyByExample.Develop.Developable (ℝ × ℝ)) (TopologicalSpace.MetrizableSpace (ℝ × ℝ)) fact289 h556
  exact h555

private theorem fact311 : TopologyByExample.Develop.Semi (ℝ × ℝ) := by
  have h557 : (TopologyByExample.Develop.Developable (ℝ × ℝ)) → (T1Space (ℝ × ℝ)) → (TopologyByExample.Develop.Semi (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1 h2
    let : TopologyByExample.Develop.Developable (ℝ × ℝ) := h1
    let : T1Space (ℝ × ℝ) := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi (ℝ × ℝ))
  have h554 : TopologyByExample.Develop.Semi (ℝ × ℝ) := propLogic2 (TopologyByExample.Develop.Developable (ℝ × ℝ)) (TopologyByExample.Develop.Semi (ℝ × ℝ)) (T1Space (ℝ × ℝ)) fact310 fact293 h557
  exact h554

private theorem fact312 : TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ) := by
  have h560 : (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) → (TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ))
  have h559 : TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ) := propLogic0 (TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ)) (TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ)) fact285 h560
  exact h559

private theorem fact313 : TopologyByExample.SigmaLocallyFiniteNetwork (ℝ × ℝ) := by
  have h561 : (TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ)) → (TopologyByExample.SigmaLocallyFiniteNetwork (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ × ℝ
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ) := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork (ℝ × ℝ))
  have h558 : TopologyByExample.SigmaLocallyFiniteNetwork (ℝ × ℝ) := propLogic0 (TopologyByExample.SigmaLocallyFiniteKNetwork (ℝ × ℝ)) (TopologyByExample.SigmaLocallyFiniteNetwork (ℝ × ℝ)) fact312 h561
  exact h558

private theorem fact314 : TopologyByExample.KCSpace ℝ := by
  have h565 : (T2Space ℝ) → (TopologyByExample.KCSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace ℝ)
  have h564 : TopologyByExample.KCSpace ℝ := propLogic1 (TopologyByExample.KCSpace ℝ) (T2Space ℝ) fact271 h565
  exact h564

private theorem fact315 : TopologyByExample.UniqueSequentialLimitsSpace ℝ := by
  have h566 : (TopologyByExample.KCSpace ℝ) → (TopologyByExample.UniqueSequentialLimitsSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.KCSpace ℝ := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace ℝ)
  have h563 : TopologyByExample.UniqueSequentialLimitsSpace ℝ := propLogic0 (TopologyByExample.KCSpace ℝ) (TopologyByExample.UniqueSequentialLimitsSpace ℝ) fact314 h566
  exact h563

private theorem fact316 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) := by
  have h567 : (TopologyByExample.UniqueSequentialLimitsSpace ℝ) → (TopologyByExample.UniqueSequentialLimitsSpace ℝ) → (TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    let Y : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.UniqueSequentialLimitsSpace ℝ := h1
    let : TopologyByExample.UniqueSequentialLimitsSpace ℝ := h2
    exact («conditional_rule.product-unique-sequential-limits.forward» (X := X) (Y := Y) : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ))
  have h562 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) := propLogic27 (TopologyByExample.UniqueSequentialLimitsSpace ℝ) (TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ)) fact315 fact315 h567
  exact h562

private theorem fact317 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible

private theorem fact318 : TopologyByExample.AcyclicSpace TopologyByExample.CombSpace := by
  have h569 : (ContractibleSpace TopologyByExample.CombSpace) → (TopologyByExample.AcyclicSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    let : ContractibleSpace TopologyByExample.CombSpace := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace TopologyByExample.CombSpace)
  have h568 : TopologyByExample.AcyclicSpace TopologyByExample.CombSpace := propLogic1 (TopologyByExample.AcyclicSpace TopologyByExample.CombSpace) (ContractibleSpace TopologyByExample.CombSpace) fact317 h569
  exact h568

private theorem fact319 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace

private theorem fact320 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) := by
  have h572 : (LocallyPathConnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.CombSpace := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h571 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) := propLogic5 (LocallyConnectedSpace TopologyByExample.CombSpace) (LocallyPathConnectedSpace TopologyByExample.CombSpace) fact319 h572
  exact h571

private theorem fact321 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) := by
  have h573 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) → (LocallyPathConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.CombSpace)
  have h570 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) := propLogic6 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) (LocallyPathConnectedSpace TopologyByExample.CombSpace) fact320 h573
  exact h570

private theorem fact322 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.injectivelyPathConnectedSpace

private theorem fact323 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.CombSpace)) := by
  have h575 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.CombSpace)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace))
  have h574 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.CombSpace)) := propLogic5 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.CombSpace)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.CombSpace)) fact321 h575
  exact h574

private theorem fact324 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace

private theorem fact325 : T2Space TopologyByExample.CombSpace := by
  have h578 : (TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace) → (T2Space TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.CombSpace)
  have h577 : T2Space TopologyByExample.CombSpace := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace) (T2Space TopologyByExample.CombSpace) fact324 h578
  exact h577

private theorem fact326 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := by
  have h579 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CombSpace) → (T2Space TopologyByExample.CombSpace) → (TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CombSpace := h1
    let : T2Space TopologyByExample.CombSpace := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace)
  have h576 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := propLogic2 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CombSpace) (TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace) (T2Space TopologyByExample.CombSpace) fact322 fact325 h579
  exact h576

private theorem fact327 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace) := by
  have h581 : (ContractibleSpace TopologyByExample.CombSpace) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1
    let : ContractibleSpace TopologyByExample.CombSpace := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace))
  have h580 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace) := propLogic0 (ContractibleSpace TopologyByExample.CombSpace) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.CombSpace)) fact317 h581
  exact h580

private theorem fact328 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space := TopologyByExample.PengWu.group

private theorem fact329 : CompletelyRegularSpace TopologyByExample.PengWu.Space := by
  have h585 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space) → (CompletelyRegularSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.PengWu.Space)
  have h584 : CompletelyRegularSpace TopologyByExample.PengWu.Space := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space) (CompletelyRegularSpace TopologyByExample.PengWu.Space) fact328 h585
  exact h584

private theorem fact330 : RegularSpace TopologyByExample.PengWu.Space ∧ T2Space TopologyByExample.PengWu.Space := TopologyByExample.PengWu.regular

private theorem fact331 : T2Space TopologyByExample.PengWu.Space := by
  have h589 : (RegularSpace TopologyByExample.PengWu.Space ∧ T2Space TopologyByExample.PengWu.Space) → (T2Space TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    exact («conditional_rule.regular-hausdorff-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.PengWu.Space)
  have h588 : T2Space TopologyByExample.PengWu.Space := propLogic0 (RegularSpace TopologyByExample.PengWu.Space ∧ T2Space TopologyByExample.PengWu.Space) (T2Space TopologyByExample.PengWu.Space) fact330 h589
  exact h588

private theorem fact332 : T1Space TopologyByExample.PengWu.Space := by
  have h590 : (T2Space TopologyByExample.PengWu.Space) → (T1Space TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : T2Space TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.PengWu.Space)
  have h587 : T1Space TopologyByExample.PengWu.Space := propLogic1 (T1Space TopologyByExample.PengWu.Space) (T2Space TopologyByExample.PengWu.Space) fact331 h590
  exact h587

private theorem fact333 : T0Space TopologyByExample.PengWu.Space := by
  have h591 : (T1Space TopologyByExample.PengWu.Space) → (T0Space TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : T1Space TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.PengWu.Space)
  have h586 : T0Space TopologyByExample.PengWu.Space := propLogic1 (T0Space TopologyByExample.PengWu.Space) (T1Space TopologyByExample.PengWu.Space) fact332 h591
  exact h586

private theorem fact334 : HereditarilyLindelofSpace TopologyByExample.PengWu.Space := TopologyByExample.PengWu.hereditary

private theorem fact335 : LindelofSpace TopologyByExample.PengWu.Space := by
  have h593 : (HereditarilyLindelofSpace TopologyByExample.PengWu.Space) → (LindelofSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : HereditarilyLindelofSpace TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.hereditarily-lindelof-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.PengWu.Space)
  have h592 : LindelofSpace TopologyByExample.PengWu.Space := propLogic0 (HereditarilyLindelofSpace TopologyByExample.PengWu.Space) (LindelofSpace TopologyByExample.PengWu.Space) fact334 h593
  exact h592

private theorem fact336 : TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space := by
  have h594 : (CompletelyRegularSpace TopologyByExample.PengWu.Space) → (T0Space TopologyByExample.PengWu.Space) → (LindelofSpace TopologyByExample.PengWu.Space) → (TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.PengWu.Space := h1
    let : T0Space TopologyByExample.PengWu.Space := h2
    let : LindelofSpace TopologyByExample.PengWu.Space := h3
    exact («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space)
  have h583 : TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space := propLogic30 (CompletelyRegularSpace TopologyByExample.PengWu.Space) (LindelofSpace TopologyByExample.PengWu.Space) (TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space) (T0Space TopologyByExample.PengWu.Space) fact329 fact333 fact335 h594
  exact h583

private theorem fact337 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.PengWu.Space := by
  have h595 : (TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space) → (TopologyByExample.DieudonneCompleteSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.realcompact-implies-dieudonne-complete» (X := X) : TopologyByExample.DieudonneCompleteSpace TopologyByExample.PengWu.Space)
  have h582 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.PengWu.Space := propLogic1 (TopologyByExample.DieudonneCompleteSpace TopologyByExample.PengWu.Space) (TopologyByExample.RealcompactSpace TopologyByExample.PengWu.Space) fact336 h595
  exact h582

private theorem fact338 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space) := TopologyByExample.PengWu.not_omega

private theorem fact339 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PengWu.Space) := by
  have h597 : (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PengWu.Space) → (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    exact («conditional_rule.omega-menger-implies-omega-lindelof» (X := X) (h1 := h1) : TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space)
  have h596 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PengWu.Space) := propLogic5 (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PengWu.Space) (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PengWu.Space) fact338 h597
  exact h596

private theorem fact340 : TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space := by
  have h601 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space) → (TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space)
  have h600 : TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PengWu.Space) (TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space) fact328 h601
  exact h600

private theorem fact341 : TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space := by
  have h602 : (TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space) → (TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space)
  have h599 : TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space := propLogic0 (TopologyByExample.BihomogeneousSpace TopologyByExample.PengWu.Space) (TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space) fact340 h602
  exact h599

private theorem fact342 : TopologyByExample.OpenOrbitsSpace TopologyByExample.PengWu.Space := by
  have h603 : (TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.PengWu.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.PengWu.Space
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.PengWu.Space)
  have h598 : TopologyByExample.OpenOrbitsSpace TopologyByExample.PengWu.Space := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.PengWu.Space) (TopologyByExample.OpenOrbitsSpace TopologyByExample.PengWu.Space) fact341 h603
  exact h598

private theorem fact343 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_admitsTopologicalGroupStructure

private theorem fact344 : CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h608 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h607 : CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact343 h608
  exact h607

private theorem fact345 : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h609 : (CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h606 : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (CompletelyRegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact344 h609
  exact h606

private theorem fact346 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_completelyMetrizable

private theorem fact347 : TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h612 : (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h611 : TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact346 h612
  exact h611

private theorem fact348 : T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h613 : (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h610 : T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact347 h613
  exact h610

private theorem fact349 : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h614 : (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1 h2
    let : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    let : T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h605 : RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic2 (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact345 fact348 h614
  exact h605

private theorem fact350 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h617 : (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h616 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact347 h617
  exact h616

private theorem fact351 : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h618 : (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h615 : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact350 h618
  exact h615

private theorem fact352 : (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h619 : (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → ((RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» (X := X) (h1 := h1) : (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h604 : (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic29 ((RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (RegularSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ∧ T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact349 fact351 h619
  exact h604

private theorem fact353 : ¬(Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum) := TopologyByExample.SizeThreeGapResolutions.l1SuperContinuum_not_cardinalityAtMostTwoToC

private theorem fact354 : T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h623 : (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h622 : T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic1 (T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (T2Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact348 h623
  exact h622

private theorem fact355 : T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h624 : (T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h621 : T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic1 (T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (T1Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact354 h624
  exact h621

private theorem fact356 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
  have h625 : (T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1 h2
    let : T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    let : TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h2
    exact («conditional_rule.weight-at-most-c-t0-implies-cardinality-at-most-2-to-c» (X := X) : Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum)
  have h620 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := propLogic26 (Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum ≤ 2 ^ Cardinal.continuum) (T0Space TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact355 fact353 h625
  exact h620

private theorem fact357 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := by
  have h627 : (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.sigma-locally-finite-k-network-implies-sigma-locally-finite-network» (X := X) : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)
  have h626 : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := propLogic0 (TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) fact351 h627
  exact h626

private theorem fact358 : ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := TopologyByExample.SampleTrivialResolutions.l1SuperContinuum_contractible

private theorem fact359 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
  have h630 : (ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    let : ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum))
  have h629 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := propLogic0 (ContractibleSpace TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) fact358 h630
  exact h629

private theorem fact360 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := by
  have h631 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum))
  have h628 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) := propLogic1 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum)) fact359 h631
  exact h628

private theorem fact361 : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = 2 ^ Cardinal.continuum := TopologyByExample.DiscreteSourceCardinalities.powerSetReals_cardinal

private theorem fact362 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := by
  have h633 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
    exact (inferInstance))
  exact h633

private theorem fact363 : TopologyByExample.CWComplexSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := by
  have h634 : (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) → (TopologyByExample.CWComplexSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := h1
    exact («conditional_rule.discrete-implies-cw-complex» (X := X) : TopologyByExample.CWComplexSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals)
  have h632 : TopologyByExample.CWComplexSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := propLogic1 (TopologyByExample.CWComplexSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) fact362 h634
  exact h632

private theorem fact364 : TopologyByExample.PartitionTopologySpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := by
  have h636 : (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) → (TopologyByExample.PartitionTopologySpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := h1
    exact («conditional_rule.discrete-implies-partition-topology» (X := X) : TopologyByExample.PartitionTopologySpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals)
  have h635 : TopologyByExample.PartitionTopologySpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := propLogic0 (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) (TopologyByExample.PartitionTopologySpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) fact362 h636
  exact h635

private theorem fact365 : TopologyByExample.UltrametrizableSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := by
  have h638 : (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) → (TopologyByExample.UltrametrizableSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := h1
    exact («conditional_rule.discrete-implies-ultrametrizable» (X := X) : TopologyByExample.UltrametrizableSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals)
  have h637 : TopologyByExample.UltrametrizableSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := propLogic0 (DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) (TopologyByExample.UltrametrizableSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals) fact362 h638
  exact h637

private theorem fact366 : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace

private theorem fact367 : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology

private theorem fact368 : ¬(IndiscreteTopology TopologyByExample.SorgenfreyLine) := by
  have h641 : (IndiscreteTopology TopologyByExample.SorgenfreyLine) → (SecondCountableTopology TopologyByExample.SorgenfreyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.SorgenfreyLine
    intro h1
    let : IndiscreteTopology TopologyByExample.SorgenfreyLine := h1
    exact («conditional_rule.indiscrete-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.SorgenfreyLine)
  have h640 : ¬(IndiscreteTopology TopologyByExample.SorgenfreyLine) := propLogic6 (IndiscreteTopology TopologyByExample.SorgenfreyLine) (SecondCountableTopology TopologyByExample.SorgenfreyLine) fact367 h641
  exact h640

private theorem fact369 : ¬(PreconnectedSpace TopologyByExample.SorgenfreyLine) := by
  have h642 : (PreconnectedSpace TopologyByExample.SorgenfreyLine) → (ZeroDimensionalSpace TopologyByExample.SorgenfreyLine) → (IndiscreteTopology TopologyByExample.SorgenfreyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.SorgenfreyLine
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SorgenfreyLine := h1
    let : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.SorgenfreyLine)
  have h639 : ¬(PreconnectedSpace TopologyByExample.SorgenfreyLine) := propLogic21 (PreconnectedSpace TopologyByExample.SorgenfreyLine) (IndiscreteTopology TopologyByExample.SorgenfreyLine) (ZeroDimensionalSpace TopologyByExample.SorgenfreyLine) fact366 fact368 h642
  exact h639

private theorem fact370 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine) := TopologyByExample.MengerMore.sorgenfrey_omega

private theorem fact371 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) := by
  have h645 : (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) → (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.SorgenfreyLine
    intro h1
    exact («conditional_rule.omega-menger-implies-omega-lindelof» (X := X) (h1 := h1) : TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine)
  have h644 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) := propLogic5 (TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.SorgenfreyLine) (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) fact370 h645
  exact h644

private theorem fact372 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.SorgenfreyLine) := by
  have h646 : (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.SorgenfreyLine) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.SorgenfreyLine
    intro h1
    exact («conditional_rule.omega-rothberger-implies-omega-menger» (X := X) (h1 := h1) : TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine)
  have h643 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.SorgenfreyLine) := propLogic5 (TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SorgenfreyLine) (TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.SorgenfreyLine) fact371 h646
  exact h643

private theorem fact373 : LindelofSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instLindelofSpace

private theorem fact374 : TopologyByExample.UltraparacompactSpace TopologyByExample.SorgenfreyLine := by
  have h648 : (ZeroDimensionalSpace TopologyByExample.SorgenfreyLine) → (LindelofSpace TopologyByExample.SorgenfreyLine) → (TopologyByExample.UltraparacompactSpace TopologyByExample.SorgenfreyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.SorgenfreyLine
    intro h1 h2
    let : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := h1
    let : LindelofSpace TopologyByExample.SorgenfreyLine := h2
    exact («conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := X) : TopologyByExample.UltraparacompactSpace TopologyByExample.SorgenfreyLine)
  have h647 : TopologyByExample.UltraparacompactSpace TopologyByExample.SorgenfreyLine := propLogic13 (LindelofSpace TopologyByExample.SorgenfreyLine) (TopologyByExample.UltraparacompactSpace TopologyByExample.SorgenfreyLine) (ZeroDimensionalSpace TopologyByExample.SorgenfreyLine) fact366 fact373 h648
  exact h647

private theorem fact375 : CompactSpace (OnePoint TopologyByExample.LongRay) := by
  have h651 : (((CompactSpace (OnePoint TopologyByExample.LongRay)))) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    exact («conditional_rule.one-point-compactification-compact» (X := X) : ((CompactSpace (OnePoint TopologyByExample.LongRay))))
  have h650 : CompactSpace (OnePoint TopologyByExample.LongRay) := propLogic31 (CompactSpace (OnePoint TopologyByExample.LongRay)) h651
  exact h650

private theorem fact376 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable

private theorem condition377 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h652 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h652

private theorem fact378 : ∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h653 : Nonempty (OnePoint TopologyByExample.LongRay) := condition377
    have h654 : (CompactSpace (OnePoint TopologyByExample.LongRay)) → (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h653
      let X : Type _ := OnePoint TopologyByExample.LongRay
      let : Nonempty (OnePoint TopologyByExample.LongRay) := h653
      intro h1 h2
      let : CompactSpace (OnePoint TopologyByExample.LongRay) := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h649 : ∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogic2 (CompactSpace (OnePoint TopologyByExample.LongRay)) (∃ o : CompleteLinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) fact375 fact376 h654
    exact h649

private theorem fact379 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet

private theorem fact380 : ¬(TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) := by
  have h656 : (((TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay))) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    exact («conditional_rule.one-point-compactification-has-countable-dispersion-set» (X := X) : ((TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay)))
  have h655 : ¬(TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) := propLogic32 (TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) (TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) fact379 h656
  exact h655

private theorem fact381 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) := by
  have h660 : (CompactSpace (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1
    let : CompactSpace (OnePoint TopologyByExample.LongRay) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay))
  have h659 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) := propLogic0 (CompactSpace (OnePoint TopologyByExample.LongRay)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay)) fact375 h660
  exact h659

private theorem fact382 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology

private theorem fact383 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h663 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h662 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact382 h663
    exact h662

private theorem fact384 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace

private theorem fact385 : T2Space (OnePoint TopologyByExample.LongRay) := by
  have h664 : (((T2Space (OnePoint TopologyByExample.LongRay)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (OnePoint TopologyByExample.LongRay)))) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    exact («conditional_rule.one-point-compactification-t2» (X := X) : ((T2Space (OnePoint TopologyByExample.LongRay)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (OnePoint TopologyByExample.LongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (OnePoint TopologyByExample.LongRay))))
  have h661 : T2Space (OnePoint TopologyByExample.LongRay) := propLogic33 (T2Space (OnePoint TopologyByExample.LongRay)) (T2Space TopologyByExample.LongRay) (WeaklyLocallyCompactSpace TopologyByExample.LongRay) fact383 fact384 h664
  exact h661

private theorem fact386 : T1Space TopologyByExample.LongRay := by
  have h667 : (T2Space TopologyByExample.LongRay) → (T1Space TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : T2Space TopologyByExample.LongRay := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.LongRay)
  have h666 : T1Space TopologyByExample.LongRay := propLogic1 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) fact383 h667
  exact h666

private theorem fact387 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable

private theorem fact388 : ¬(LindelofSpace TopologyByExample.LongRay) := by
  have h669 : (LindelofSpace TopologyByExample.LongRay) → (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    intro h1
    let : LindelofSpace TopologyByExample.LongRay := h1
    exact («conditional_rule.lindelof-implies-weakly-lindelof» (X := X) : TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay)
  have h668 : ¬(LindelofSpace TopologyByExample.LongRay) := propLogic6 (LindelofSpace TopologyByExample.LongRay) (TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) fact387 h669
  exact h668

private theorem fact389 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
  have h670 : (((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (LindelofSpace TopologyByExample.LongRay))) := by
    clear * -
    let X : Type _ := TopologyByExample.LongRay
    exact («conditional_rule.one-point-compactification-not-first-countable» (X := X) : ((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) → (LindelofSpace TopologyByExample.LongRay)))
  have h665 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := propLogic34 (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (LindelofSpace TopologyByExample.LongRay) (T1Space TopologyByExample.LongRay) fact386 fact388 h670
  exact h665

private theorem fact390 : ¬(∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) := by
  have h671 : (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay)) → (T2Space (OnePoint TopologyByExample.LongRay)) → (∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) → (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1 h2 h3
    let : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) := h1
    let : T2Space (OnePoint TopologyByExample.LongRay) := h2
    exact («conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» (X := X) (h3 := h3) : FirstCountableTopology (OnePoint TopologyByExample.LongRay))
  have h658 : ¬(∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) := propLogic35 (FirstCountableTopology (OnePoint TopologyByExample.LongRay)) (∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) (T2Space (OnePoint TopologyByExample.LongRay)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay)) fact381 fact385 fact389 h671
  exact h658

private theorem fact391 : ¬(IsGδ (Set.diagonal (OnePoint TopologyByExample.LongRay))) := by
  have h672 : (IsGδ (Set.diagonal (OnePoint TopologyByExample.LongRay))) → (∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.LongRay
    intro h1
    exact («conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := X) (h1 := h1) : ∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay)))
  have h657 : ¬(IsGδ (Set.diagonal (OnePoint TopologyByExample.LongRay))) := propLogic6 (IsGδ (Set.diagonal (OnePoint TopologyByExample.LongRay))) (∀ x : (OnePoint TopologyByExample.LongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.LongRay))) fact390 h672
  exact h657

private theorem fact392 : TopologyByExample.CutPointSpace TopologyByExample.KTopology := TopologyByExample.KTopology.cutPointSpace

private theorem fact393 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pathPreconnectedSpace

private theorem fact394 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.KTopology := TopologyByExample.RadialMore.kTopology

private theorem fact395 : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_cwComplexSpace

private theorem fact396 : T2Space TopologyByExample.RP3Stick := by
  have h674 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (T2Space TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space TopologyByExample.RP3Stick)
  have h673 : T2Space TopologyByExample.RP3Stick := propLogic0 (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (T2Space TopologyByExample.RP3Stick) fact395 h674
  exact h673

private theorem fact397 : PreconnectedSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_preconnectedSpace

private theorem fact398 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finiteFundamentalGroup

private theorem fact399 : ¬(Subsingleton TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_subsingleton

private theorem fact400 : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_simplyConnected

private theorem fact401 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := by
  have h676 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (PreconnectedSpace TopologyByExample.RP3Stick) → (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) → (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) → (¬(Subsingleton TopologyByExample.RP3Stick)) → (SimplyConnectedSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2 h3 h4 h5
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : PreconnectedSpace TopologyByExample.RP3Stick := h2
    let : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := h3
    let : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick := h4
    exact («conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» (X := X) (h5 := h5) : SimplyConnectedSpace TopologyByExample.RP3Stick)
  have h675 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := propLogic36 (PreconnectedSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) (SimplyConnectedSpace TopologyByExample.RP3Stick) (Subsingleton TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) fact395 fact397 fact398 fact399 fact400 h676
  exact h675

private theorem fact402 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_abelianFundamentalGroup

private theorem fact403 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) := by
  have h678 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (PreconnectedSpace TopologyByExample.RP3Stick) → (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) → (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) → (¬(Subsingleton TopologyByExample.RP3Stick)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2 h3 h4 h5
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : PreconnectedSpace TopologyByExample.RP3Stick := h2
    let : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := h3
    let : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick := h4
    exact («conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := X) (h5 := h5) : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick)
  have h677 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) := propLogic37 (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) (PreconnectedSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (Subsingleton TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) fact395 fact397 fact402 fact399 fact401 h678
  exact h677

private theorem fact404 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine

private theorem fact405 : SecondCountableTopology unitInterval := by
  have h681 : (TopologyByExample.EmbeddableInRealLine unitInterval) → (SecondCountableTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.EmbeddableInRealLine unitInterval := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology unitInterval)
  have h680 : SecondCountableTopology unitInterval := propLogic0 (TopologyByExample.EmbeddableInRealLine unitInterval) (SecondCountableTopology unitInterval) fact404 h681
  exact h680

private theorem fact406 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty

private theorem fact407 : T0Space unitInterval := by
  have h683 : (TopologyByExample.FixedPointProperty unitInterval) → (T0Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologyByExample.FixedPointProperty unitInterval := h1
    exact («conditional_rule.fixed-point-property-implies-t0» (X := X) : T0Space unitInterval)
  have h682 : T0Space unitInterval := propLogic0 (TopologyByExample.FixedPointProperty unitInterval) (T0Space unitInterval) fact406 h683
  exact h682

private theorem fact408 : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval

private theorem fact409 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous

private theorem fact410 : ¬(DiscreteTopology unitInterval) := by
  have h686 : (DiscreteTopology unitInterval) → (TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : DiscreteTopology unitInterval := h1
    exact («conditional_rule.discrete-implies-countable-dense-homogeneous» (X := X) : TopologyByExample.CountableDenseHomogeneousSpace unitInterval)
  have h685 : ¬(DiscreteTopology unitInterval) := propLogic5 (TopologyByExample.CountableDenseHomogeneousSpace unitInterval) (DiscreteTopology unitInterval) fact409 h686
  exact h685

private theorem fact411 : ¬(Cardinal.mk unitInterval < Cardinal.continuum) := by
  have h687 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval) → (Cardinal.mk unitInterval < Cardinal.continuum) → (DiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology unitInterval)
  have h684 : ¬(Cardinal.mk unitInterval < Cardinal.continuum) := propLogic25 (Cardinal.mk unitInterval < Cardinal.continuum) (DiscreteTopology unitInterval) (TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval) fact408 fact410 h687
  exact h684

private theorem fact412 : Cardinal.mk unitInterval = Cardinal.continuum := by
  have h688 : (SecondCountableTopology unitInterval) → (T0Space unitInterval) → (¬(Cardinal.mk unitInterval < Cardinal.continuum)) → (Cardinal.mk unitInterval = Cardinal.continuum) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2 h3
    let : SecondCountableTopology unitInterval := h1
    let : T0Space unitInterval := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk unitInterval = Cardinal.continuum)
  have h679 : Cardinal.mk unitInterval = Cardinal.continuum := propLogic38 (Cardinal.mk unitInterval = Cardinal.continuum) (Cardinal.mk unitInterval < Cardinal.continuum) (SecondCountableTopology unitInterval) (T0Space unitInterval) fact405 fact407 fact411 h688
  exact h679

private theorem fact413 : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval

private theorem fact414 : TopologyByExample.LocalModels.Fixed true unitInterval := by
  have h691 : (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.locally-half-line-implies-locally-n-euclidean-half-space» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed true unitInterval)
  have h690 : TopologyByExample.LocalModels.Fixed true unitInterval := propLogic0 (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true unitInterval) fact413 h691
  exact h690

private theorem fact415 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace

private theorem fact416 : T2Space unitInterval := by
  have h693 : (TopologicalSpace.MetrizableSpace unitInterval) → (T2Space unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TopologicalSpace.MetrizableSpace unitInterval := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space unitInterval)
  have h692 : T2Space unitInterval := propLogic0 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) fact415 h693
  exact h692

private theorem fact417 : TopologyByExample.LocalModels.Manifold true unitInterval := by
  have h694 : (TopologyByExample.LocalModels.Fixed true unitInterval) → (T2Space unitInterval) → (SecondCountableTopology unitInterval) → (TopologyByExample.LocalModels.Manifold true unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2 h3
    let : T2Space unitInterval := h2
    let : SecondCountableTopology unitInterval := h3
    exact («conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold true unitInterval)
  have h689 : TopologyByExample.LocalModels.Manifold true unitInterval := propLogic39 (TopologyByExample.LocalModels.Fixed true unitInterval) (SecondCountableTopology unitInterval) (T2Space unitInterval) (TopologyByExample.LocalModels.Manifold true unitInterval) fact414 fact416 fact405 h694
  exact h689

private theorem fact418 : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum := by
  have h697 : (SecondCountableTopology unitInterval) → (T0Space unitInterval) → (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : SecondCountableTopology unitInterval := h1
    let : T0Space unitInterval := h2
    exact («conditional_rule.second-countable-t0-implies-cardinality-at-most-2-to-c» (X := X) : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum)
  have h696 : Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum := propLogic29 (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) (SecondCountableTopology unitInterval) (T0Space unitInterval) fact405 fact407 h697
  exact h696

private theorem fact419 : TopologyByExample.BelowMeasurable unitInterval := by
  have h698 : (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.BelowMeasurable unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    exact («conditional_rule.cardinality-at-most-2-to-c-implies-below-measurable» (X := X) (h1 := h1) : TopologyByExample.BelowMeasurable unitInterval)
  have h695 : TopologyByExample.BelowMeasurable unitInterval := propLogic1 (TopologyByExample.BelowMeasurable unitInterval) (Cardinal.mk unitInterval ≤ 2 ^ Cardinal.continuum) fact418 h698
  exact h695

private theorem fact420 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable

private theorem fact421 : ¬(DiscreteTopology Circle) := by
  have h702 : (DiscreteTopology Circle) → (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : DiscreteTopology Circle := h1
    exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)
  have h701 : ¬(DiscreteTopology Circle) := propLogic6 (DiscreteTopology Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) fact420 h702
  exact h701

private theorem fact422 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous

private theorem fact423 : ¬(Countable Circle) := by
  have h703 : (Countable Circle) → (¬(DiscreteTopology Circle)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace Circle)) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : Countable Circle := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace Circle))
  have h700 : ¬(Countable Circle) := propLogic40 (Countable Circle) (TopologyByExample.CountableDenseHomogeneousSpace Circle) (DiscreteTopology Circle) fact421 fact422 h703
  exact h700

private theorem fact424 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform

private theorem fact425 : ¬(TotallyDisconnectedSpace unitInterval) := by
  have h705 : (TotallyDisconnectedSpace unitInterval) → (TopologyByExample.PunctiformSpace unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1
    let : TotallyDisconnectedSpace unitInterval := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace unitInterval)
  have h704 : ¬(TotallyDisconnectedSpace unitInterval) := propLogic5 (TopologyByExample.PunctiformSpace unitInterval) (TotallyDisconnectedSpace unitInterval) fact424 h705
  exact h704

private theorem fact426 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) := by
  have h706 : (((TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) → (Countable Circle) ∨ (TotallyDisconnectedSpace unitInterval))) := by
    clear * -
    let X : Type _ := Circle
    let Y : Type _ := unitInterval
    exact («conditional_rule.product-not-has-countable-dispersion-set-left» (X := X) (Y := Y) : ((TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) → (Countable Circle) ∨ (TotallyDisconnectedSpace unitInterval)))
  have h699 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) := propLogic41 (Countable Circle) (TopologyByExample.HasCountableDispersionSet (Circle × unitInterval)) (TotallyDisconnectedSpace unitInterval) fact423 fact425 h706
  exact h699

private theorem fact427 : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle

private theorem fact428 : TopologyByExample.LocalModels.Fixed true (Circle × unitInterval) := by
  have h709 : (((TopologyByExample.LocalModels.Charts Circle ℝ) → (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (Circle × unitInterval)))) := by
    clear * -
    let X : Type _ := Circle
    let Y : Type _ := unitInterval
    exact («conditional_rule.product-line-and-half-line-charts» (X := X) (Y := Y) : ((TopologyByExample.LocalModels.Charts Circle ℝ) → (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (Circle × unitInterval))))
  have h708 : TopologyByExample.LocalModels.Fixed true (Circle × unitInterval) := propLogic42 (TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ))) (TopologyByExample.LocalModels.Fixed true (Circle × unitInterval)) (TopologyByExample.LocalModels.Charts Circle ℝ) fact427 fact413 h709
  exact h708

private theorem fact429 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace

private theorem fact430 : T2Space Circle := by
  have h712 : (TopologicalSpace.MetrizableSpace Circle) → (T2Space Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1
    let : TopologicalSpace.MetrizableSpace Circle := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space Circle)
  have h711 : T2Space Circle := propLogic0 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) fact429 h712
  exact h711

private theorem fact431 : T2Space (Circle × unitInterval) := by
  have h713 : (T2Space Circle) → (T2Space unitInterval) → (T2Space (Circle × unitInterval)) := by
    clear * -
    let X : Type _ := Circle
    let Y : Type _ := unitInterval
    intro h1 h2
    let : T2Space Circle := h1
    let : T2Space unitInterval := h2
    exact («conditional_rule.product-t2.forward» (X := X) (Y := Y) : T2Space (Circle × unitInterval))
  have h710 : T2Space (Circle × unitInterval) := propLogic2 (T2Space Circle) (T2Space (Circle × unitInterval)) (T2Space unitInterval) fact430 fact416 h713
  exact h710

private theorem fact432 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace

private theorem fact433 : CompactSpace Circle := TopologyByExample.Circle.compactSpace

private theorem fact434 : TopologicalSpace.SeparableSpace Circle := by
  have h717 : (TopologyByExample.CWComplexSpace Circle) → (CompactSpace Circle) → (TopologicalSpace.SeparableSpace Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologyByExample.CWComplexSpace Circle := h1
    let : CompactSpace Circle := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace Circle)
  have h716 : TopologicalSpace.SeparableSpace Circle := propLogic43 (CompactSpace Circle) (TopologyByExample.CWComplexSpace Circle) (TopologicalSpace.SeparableSpace Circle) fact432 fact433 h717
  exact h716

private theorem fact435 : SecondCountableTopology Circle := by
  have h718 : (TopologicalSpace.MetrizableSpace Circle) → (TopologicalSpace.SeparableSpace Circle) → (SecondCountableTopology Circle) := by
    clear * -
    let X : Type _ := Circle
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace Circle := h1
    let : TopologicalSpace.SeparableSpace Circle := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology Circle)
  have h715 : SecondCountableTopology Circle := propLogic2 (TopologicalSpace.MetrizableSpace Circle) (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) fact429 fact434 h718
  exact h715

private theorem fact436 : SecondCountableTopology (Circle × unitInterval) := by
  have h719 : (SecondCountableTopology Circle) → (SecondCountableTopology unitInterval) → (SecondCountableTopology (Circle × unitInterval)) := by
    clear * -
    let X : Type _ := Circle
    let Y : Type _ := unitInterval
    intro h1 h2
    let : SecondCountableTopology Circle := h1
    let : SecondCountableTopology unitInterval := h2
    exact («conditional_rule.product-second-countable» (X := X) (Y := Y) : SecondCountableTopology (Circle × unitInterval))
  have h714 : SecondCountableTopology (Circle × unitInterval) := propLogic2 (SecondCountableTopology Circle) (SecondCountableTopology (Circle × unitInterval)) (SecondCountableTopology unitInterval) fact435 fact405 h719
  exact h714

private theorem fact437 : TopologyByExample.LocalModels.Manifold true (Circle × unitInterval) := by
  have h720 : (TopologyByExample.LocalModels.Fixed true (Circle × unitInterval)) → (T2Space (Circle × unitInterval)) → (SecondCountableTopology (Circle × unitInterval)) → (TopologyByExample.LocalModels.Manifold true (Circle × unitInterval)) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    intro h1 h2 h3
    let : T2Space (Circle × unitInterval) := h2
    let : SecondCountableTopology (Circle × unitInterval) := h3
    exact («conditional_rule.locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold true (Circle × unitInterval))
  have h707 : TopologyByExample.LocalModels.Manifold true (Circle × unitInterval) := propLogic39 (TopologyByExample.LocalModels.Fixed true (Circle × unitInterval)) (SecondCountableTopology (Circle × unitInterval)) (T2Space (Circle × unitInterval)) (TopologyByExample.LocalModels.Manifold true (Circle × unitInterval)) fact428 fact431 fact436 h720
  exact h707

private theorem fact438 : ¬(T2Space TopologyByExample.DoubleNovak.Space) := TopologyByExample.DoubleNovak.not_t2Space

private theorem fact439 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.DoubleNovak.Space) := by
  have h722 : (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.DoubleNovak.Space) → (T2Space TopologyByExample.DoubleNovak.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleNovak.Space
    intro h1
    let : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.DoubleNovak.Space := h1
    exact («conditional_rule.go-space-implies-t2» (X := X) : T2Space TopologyByExample.DoubleNovak.Space)
  have h721 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.DoubleNovak.Space) := propLogic6 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.DoubleNovak.Space) (T2Space TopologyByExample.DoubleNovak.Space) fact438 h722
  exact h721

private theorem fact440 : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.anticompactSpace

private theorem fact441 : T1Space TopologyByExample.DoubleNovak.Space := TopologyByExample.DoubleNovak.t1Space

private theorem fact442 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space := by
  have h724 : (TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space) → (T1Space TopologyByExample.DoubleNovak.Space) → (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleNovak.Space
    intro h1 h2
    let : TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space := h1
    let : T1Space TopologyByExample.DoubleNovak.Space := h2
    exact («conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space)
  have h723 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space := propLogic2 (TopologyByExample.AnticompactSpace TopologyByExample.DoubleNovak.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleNovak.Space) (T1Space TopologyByExample.DoubleNovak.Space) fact440 fact441 h724
  exact h723

private theorem fact443 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace

private theorem fact444 : Countable TopologyByExample.KhalimskyLine := inferInstance

private theorem fact445 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine := by
  have h727 : (PreconnectedSpace TopologyByExample.KhalimskyLine) → (Countable TopologyByExample.KhalimskyLine) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.KhalimskyLine
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KhalimskyLine := h1
    let : Countable TopologyByExample.KhalimskyLine := h2
    exact («conditional_rule.connected-countable-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine)
  have h726 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine := propLogic18 (PreconnectedSpace TopologyByExample.KhalimskyLine) (Countable TopologyByExample.KhalimskyLine) (TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine) fact443 fact444 h727
  exact h726

private theorem fact446 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.KhalimskyLine := by
  have h728 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine) → (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.KhalimskyLine) := by
    clear * -
    let X : Type _ := TopologyByExample.KhalimskyLine
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine := h1
    exact («conditional_rule.strongly-connected-implies-basically-disconnected» (X := X) : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.KhalimskyLine)
  have h725 : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.KhalimskyLine := propLogic1 (TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.KhalimskyLine) (TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine) fact445 h728
  exact h725

private theorem fact447 : TopologyByExample.CutPointSpace TopologyByExample.KhalimskyLine := TopologyByExample.CutMore.khalimsky

private theorem fact448 : CompactSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h732 : (((CompactSpace (OnePoint TopologyByExample.OmegaOne)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-compact» (X := X) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne))))
  have h731 : CompactSpace (OnePoint TopologyByExample.OmegaOne) := propLogic31 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) h732
  exact h731

private theorem fact449 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h733 : (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1
    let : CompactSpace (OnePoint TopologyByExample.OmegaOne) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne))
  have h730 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) := propLogic0 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne)) fact448 h733
  exact h730

private theorem fact450 : SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne) := by
  have h735 : (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1
    let : CompactSpace (OnePoint TopologyByExample.OmegaOne) := h1
    exact («conditional_rule.compact-implies-sigma-compact» (X := X) : SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne))
  have h734 : SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne) := propLogic0 (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne)) fact448 h735
  exact h734

private theorem fact451 : TopologyByExample.CompactTests.Hemicompact (OnePoint TopologyByExample.OmegaOne) := by
  have h736 : (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne)) → (SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.CompactTests.Hemicompact (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) := h1
    let : SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne) := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact (OnePoint TopologyByExample.OmegaOne))
  have h729 : TopologyByExample.CompactTests.Hemicompact (OnePoint TopologyByExample.OmegaOne) := propLogic14 (TopologyByExample.CompactTests.Hemicompact (OnePoint TopologyByExample.OmegaOne)) (SigmaCompactSpace (OnePoint TopologyByExample.OmegaOne)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne)) fact449 fact450 h736
  exact h729

private theorem fact452 : TopologyByExample.OrdinalTopologySpace (OnePoint TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePlusOne.ordinalTopology

private theorem fact453 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace

private theorem fact454 : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le

private theorem fact455 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h739 : (∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := by
    clear * -
    let X : Type _ := TopologyByExample.PostOfficeMetric
    intro h1
    exact («conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := X) (h1 := h1) : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)))
  have h738 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic20 (∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) fact454 h739
  exact h738

private theorem fact456 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) := by
  have h740 : (LindelofSpace TopologyByExample.PostOfficeMetric) → (∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.PostOfficeMetric
    intro h1
    let : LindelofSpace TopologyByExample.PostOfficeMetric := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h737 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) := propLogic5 (∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace TopologyByExample.PostOfficeMetric) fact455 h740
  exact h737

private theorem fact457 : TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X := TopologyByExample.Spaces.OrderedTree.pSpace

private theorem fact458 : ∃ o : LinearOrder TopologyByExample.Spaces.OrderedTree.X, @OrderTopology TopologyByExample.Spaces.OrderedTree.X _ o.toPreorder := TopologyByExample.Spaces.OrderedTree.linearlyOrderable

private theorem fact459 : T2Space TopologyByExample.Spaces.OrderedTree.X := by
  first
  | infer_instance
  |
    have h744 : (∃ o : LinearOrder TopologyByExample.Spaces.OrderedTree.X, @OrderTopology TopologyByExample.Spaces.OrderedTree.X _ o.toPreorder) → (T2Space TopologyByExample.Spaces.OrderedTree.X) := by
      clear * -
      let X : Type _ := TopologyByExample.Spaces.OrderedTree.X
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.Spaces.OrderedTree.X)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.Spaces.OrderedTree.X)
    have h743 : T2Space TopologyByExample.Spaces.OrderedTree.X := propLogic0 (∃ o : LinearOrder TopologyByExample.Spaces.OrderedTree.X, @OrderTopology TopologyByExample.Spaces.OrderedTree.X _ o.toPreorder) (T2Space TopologyByExample.Spaces.OrderedTree.X) fact458 h744
    exact h743

private theorem fact460 : T1Space TopologyByExample.Spaces.OrderedTree.X := by
  have h745 : (T2Space TopologyByExample.Spaces.OrderedTree.X) → (T1Space TopologyByExample.Spaces.OrderedTree.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.OrderedTree.X
    intro h1
    let : T2Space TopologyByExample.Spaces.OrderedTree.X := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.OrderedTree.X)
  have h742 : T1Space TopologyByExample.Spaces.OrderedTree.X := propLogic1 (T1Space TopologyByExample.Spaces.OrderedTree.X) (T2Space TopologyByExample.Spaces.OrderedTree.X) fact459 h745
  exact h742

private theorem fact461 : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.OrderedTree.X := by
  have h746 : (TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X) → (T1Space TopologyByExample.Spaces.OrderedTree.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.OrderedTree.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.OrderedTree.X
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X := h1
    let : T1Space TopologyByExample.Spaces.OrderedTree.X := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.OrderedTree.X)
  have h741 : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.OrderedTree.X := propLogic29 (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.OrderedTree.X) (TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X) (T1Space TopologyByExample.Spaces.OrderedTree.X) fact457 fact460 h746
  exact h741

private theorem fact462 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.OrderedTree.X) := TopologyByExample.Spaces.OrderedTree.notWeight

private theorem fact463 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterRudinDowker := TopologyByExample.UltrafilterRudinDowker.biconnectedSpace

private theorem fact464 : T1Space TopologyByExample.UltrafilterRudinDowker := TopologyByExample.UltrafilterRudinDowker.t1Space

private theorem fact465 : T0Space TopologyByExample.UltrafilterRudinDowker := by
  have h749 : (T1Space TopologyByExample.UltrafilterRudinDowker) → (T0Space TopologyByExample.UltrafilterRudinDowker) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterRudinDowker
    intro h1
    let : T1Space TopologyByExample.UltrafilterRudinDowker := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.UltrafilterRudinDowker)
  have h748 : T0Space TopologyByExample.UltrafilterRudinDowker := propLogic1 (T0Space TopologyByExample.UltrafilterRudinDowker) (T1Space TopologyByExample.UltrafilterRudinDowker) fact464 h749
  exact h748

private theorem fact466 : PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker := TopologyByExample.UltrafilterRudinDowker.preirreducibleSpace

private theorem fact467 : ¬(BaireSpace TopologyByExample.UltrafilterRudinDowker) := TopologyByExample.UltrafilterRudinDowker.not_baireSpace

private theorem fact468 : ¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) := by
  have h751 : (TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) → (PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker) → (BaireSpace TopologyByExample.UltrafilterRudinDowker) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterRudinDowker
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker := h1
    let : PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker := h2
    exact («conditional_rule.sober-hyperconnected-implies-baire» (X := X) : BaireSpace TopologyByExample.UltrafilterRudinDowker)
  have h750 : ¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) := propLogic8 (BaireSpace TopologyByExample.UltrafilterRudinDowker) (PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker) (TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) fact466 fact467 h751
  exact h750

private theorem fact469 : ¬(QuasiSober TopologyByExample.UltrafilterRudinDowker) := by
  have h752 : (QuasiSober TopologyByExample.UltrafilterRudinDowker) → (T0Space TopologyByExample.UltrafilterRudinDowker) → (TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterRudinDowker
    intro h1 h2
    let : QuasiSober TopologyByExample.UltrafilterRudinDowker := h1
    let : T0Space TopologyByExample.UltrafilterRudinDowker := h2
    exact («conditional_rule.quasi-sober-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker)
  have h747 : ¬(QuasiSober TopologyByExample.UltrafilterRudinDowker) := propLogic21 (QuasiSober TopologyByExample.UltrafilterRudinDowker) (TopologyByExample.SoberSpace TopologyByExample.UltrafilterRudinDowker) (T0Space TopologyByExample.UltrafilterRudinDowker) fact465 fact468 h752
  exact h747

/-- `indiscrete-pair` realizes `alexandrov weakly-contractible`. -/
theorem face0038 : ∃ (X : Type) (_ : TopologicalSpace X), (AlexandrovDiscrete X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact2, fact7⟩
assert_standard_axioms face0038

/-- `indiscrete-pair` realizes `anticompact ~k1-hausdorff`. -/
theorem face0079 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CompactTests.KOneHausdorff X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact13, fact17⟩
assert_standard_axioms face0079

/-- `indiscrete-pair` realizes `basically-disconnected ~punctiform`. -/
theorem face0116 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.PunctiformSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact20, fact24⟩
assert_standard_axioms face0116

/-- `indiscrete-pair` realizes `basically-disconnected ~totally-disconnected`. -/
theorem face0117 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact20, fact26⟩
assert_standard_axioms face0117

/-- `indiscrete-pair` realizes `basically-disconnected ~totally-separated`. -/
theorem face0118 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact20, fact31⟩
assert_standard_axioms face0118

/-- `indiscrete-pair` realizes `biconnected contractible`. -/
theorem face0124 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (ContractibleSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact6⟩
assert_standard_axioms face0124

/-- `indiscrete-pair` realizes `biconnected weakly-contractible`. -/
theorem face0133 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact7⟩
assert_standard_axioms face0133

/-- `indiscrete-pair` realizes `biconnected ~countable-dense-homogeneous`. -/
theorem face0138 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact34⟩
assert_standard_axioms face0138

/-- `indiscrete-pair` realizes `biconnected ~gdelta-points`. -/
theorem face0144 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(∀ x : X, IsGδ ({x} : Set X))) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact35⟩
assert_standard_axioms face0144

/-- `indiscrete-pair` realizes `biconnected ~locally-orderable`. -/
theorem face0152 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.LocallyOrderableSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact37⟩
assert_standard_axioms face0152

/-- `indiscrete-pair` realizes `biconnected ~separable-compression`. -/
theorem face0159 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.SeparableCompression X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact40⟩
assert_standard_axioms face0159

/-- `indiscrete-pair` realizes `biconnected ~sequentially-discrete`. -/
theorem face0160 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact41⟩
assert_standard_axioms face0160

/-- `indiscrete-pair` realizes `biconnected ~strongly-kc`. -/
theorem face0164 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.StronglyKCSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact42⟩
assert_standard_axioms face0164

/-- `indiscrete-pair` realizes `biconnected ~t0`. -/
theorem face0167 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(T0Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact9, fact11⟩
assert_standard_axioms face0167

/-- `indiscrete-pair` realizes `c-space ~van-douwen-d-space`. -/
theorem face0174 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CSpace X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact44, indiscrete_pair_not_d⟩
assert_standard_axioms face0174

/-- `indiscrete-pair` realizes `cardinality-less-than-c weakly-contractible`. -/
theorem face0215 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X < Cardinal.continuum) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact45, fact7⟩
assert_standard_axioms face0215

/-- `indiscrete-pair` realizes `cardinality-less-than-c ~totally-disconnected`. -/
theorem face0218 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X < Cardinal.continuum) ∧ (¬(TotallyDisconnectedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact45, fact26⟩
assert_standard_axioms face0218

/-- `indiscrete-pair` realizes `compact ~semi-hausdorff`. -/
theorem face0252 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X) ∧ (¬(TopologyByExample.SemiHausdorffSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact3, fact46⟩
assert_standard_axioms face0252

/-- `indiscrete-pair` realizes `compact-open-basis ~locally-orderable`. -/
theorem face0256 : ∃ (X : Type) (_ : TopologicalSpace X), (PrespectralSpace X) ∧ (¬(TopologyByExample.LocallyOrderableSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact48, fact37⟩
assert_standard_axioms face0256

/-- `indiscrete-pair` realizes `compact-open-basis ~semimetrizable`. -/
theorem face0257 : ∃ (X : Type) (_ : TopologicalSpace X), (PrespectralSpace X) ∧ (¬(TopologyByExample.Develop.Semi X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact48, fact50⟩
assert_standard_axioms face0257

/-- `indiscrete-pair` realizes `countable-endomorphisms ~embeddable-in-real-line`. -/
theorem face0331 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(TopologyByExample.EmbeddableInRealLine X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact51, fact55⟩
assert_standard_axioms face0331

/-- `indiscrete-pair` realizes `countable-endomorphisms ~punctiform`. -/
theorem face0334 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(TopologyByExample.PunctiformSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact51, fact24⟩
assert_standard_axioms face0334

/-- `indiscrete-pair` realizes `countable-endomorphisms ~t0`. -/
theorem face0335 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableEndomorphisms X) ∧ (¬(T0Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact51, fact11⟩
assert_standard_axioms face0335

/-- `indiscrete-pair` realizes `countable-k-network ~gdelta-diagonal`. -/
theorem face0344 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (¬(IsGδ (Set.diagonal X))) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact56, fact57⟩
assert_standard_axioms face0344

/-- `indiscrete-pair` realizes `countable-k-network ~semimetrizable`. -/
theorem face0346 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.Develop.Semi X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact56, fact50⟩
assert_standard_axioms face0346

/-- `indiscrete-pair` realizes `countable-k-network ~separable-compression`. -/
theorem face0347 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.SeparableCompression X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact56, fact40⟩
assert_standard_axioms face0347

/-- `indiscrete-pair` realizes `countable-network ~gdelta-diagonal`. -/
theorem face0351 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (¬(IsGδ (Set.diagonal X))) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact58, fact57⟩
assert_standard_axioms face0351

/-- `indiscrete-pair` realizes `countable-network ~monotonically-normal`. -/
theorem face0352 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.MonotonicallyNormalSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact58, fact59⟩
assert_standard_axioms face0352

/-- `indiscrete-pair` realizes `countable-network ~symmetrizable`. -/
theorem face0353 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.Develop.Symmetrizable X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact58, fact49⟩
assert_standard_axioms face0353

/-- `indiscrete-pair` realizes `extremally-disconnected weakly-contractible`. -/
theorem face0495 : ∃ (X : Type) (_ : TopologicalSpace X), (ExtremallyDisconnected X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact60, fact7⟩
assert_standard_axioms face0495

/-- `indiscrete-pair` realizes `f-space ~sequentially-discrete`. -/
theorem face0506 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FSpace X) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact61, fact41⟩
assert_standard_axioms face0506

/-- `indiscrete-pair` realizes `first-countable ~semi-hausdorff`. -/
theorem face0523 : ∃ (X : Type) (_ : TopologicalSpace X), (FirstCountableTopology X) ∧ (¬(TopologyByExample.SemiHausdorffSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact62, fact46⟩
assert_standard_axioms face0523

/-- `indiscrete-pair` realizes `first-countable ~sober`. -/
theorem face0524 : ∃ (X : Type) (_ : TopologicalSpace X), (FirstCountableTopology X) ∧ (¬(TopologyByExample.SoberSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact62, fact63⟩
assert_standard_axioms face0524

/-- `indiscrete-pair` realizes `has-dispersion-point lc`. -/
theorem face0568 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((WithTopology Bool ⊤)) := Classical.byContradiction (fun hx ↦ (@a8_3 (WithTopology Bool ⊤) inferInstance fact66 hx))
  have d1 : LocallyContractibleSpace ((WithTopology Bool ⊤)) := (@imp0392 (WithTopology Bool ⊤) inferInstance d0)
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact8, d1⟩
assert_standard_axioms face0568

/-- `indiscrete-pair` realizes `has-dispersion-point strongly-2-homogeneous`. -/
theorem face0569 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasDispersionPoint X) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact8, fact67⟩
assert_standard_axioms face0569

/-- `indiscrete-pair` realizes `has-focal-point proximal`. -/
theorem face0574 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasFocalPoint X) ∧ (TopologyByExample.ProximalSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact68, fact70⟩
assert_standard_axioms face0574

/-- `indiscrete-pair` realizes `has-generic-point omega-bounded`. -/
theorem face0577 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (∀ s : Set X, s.Countable → IsCompact (closure s)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact73, fact74⟩
assert_standard_axioms face0577

/-- `indiscrete-pair` realizes `has-generic-point open-orbits`. -/
theorem face0578 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (TopologyByExample.OpenOrbitsSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact73, fact76⟩
assert_standard_axioms face0578

/-- `indiscrete-pair` realizes `has-generic-point sigma-locally-finite-base`. -/
theorem face0579 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (TopologyByExample.SigmaLocallyFiniteBase X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact73, fact77⟩
assert_standard_axioms face0579

/-- `indiscrete-pair` realizes `has-generic-point ultraparacompact`. -/
theorem face0580 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasGenericPoint X) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact73, fact80⟩
assert_standard_axioms face0580

/-- `indiscrete-pair` realizes `hereditarily-connected simply-connected`. -/
theorem face0596 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyConnectedSpace X) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact66, fact81⟩
assert_standard_axioms face0596

/-- `indiscrete-pair` realizes `homogeneous ~t1`. -/
theorem face0610 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HomogeneousSpace X) ∧ (¬(T1Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact84, fact14⟩
assert_standard_axioms face0610

/-- `indiscrete-pair` realizes `hyperconnected semilocally-contractible`. -/
theorem face0612 : ∃ (X : Type) (_ : TopologicalSpace X), (PreirreducibleSpace X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact18, fact86⟩
assert_standard_axioms face0612

/-- `indiscrete-pair` realizes `k-omega-1-space ~locally-hausdorff`. -/
theorem face0635 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.LocallyHausdorffSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact87, fact36⟩
assert_standard_axioms face0635

/-- `indiscrete-pair` realizes `k-omega-1-space ~semi-hausdorff`. -/
theorem face0640 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.SemiHausdorffSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact87, fact46⟩
assert_standard_axioms face0640

/-- `indiscrete-pair` realizes `lc ~locally-arc-connected`. -/
theorem face0723 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((WithTopology Bool ⊤)) := Classical.byContradiction (fun hx ↦ (@a8_3 (WithTopology Bool ⊤) inferInstance fact66 hx))
  have d1 : LocallyContractibleSpace ((WithTopology Bool ⊤)) := (@imp0392 (WithTopology Bool ⊤) inferInstance d0)
  exact ⟨(WithTopology Bool ⊤), inferInstance, d1, fact88⟩
assert_standard_axioms face0723

/-- `indiscrete-pair` realizes `lc ~locally-metrizable`. -/
theorem face0725 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.LocallyMetrizableSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((WithTopology Bool ⊤)) := Classical.byContradiction (fun hx ↦ (@a8_3 (WithTopology Bool ⊤) inferInstance fact66 hx))
  have d1 : LocallyContractibleSpace ((WithTopology Bool ⊤)) := (@imp0392 (WithTopology Bool ⊤) inferInstance d0)
  exact ⟨(WithTopology Bool ⊤), inferInstance, d1, fact89⟩
assert_standard_axioms face0725

/-- `indiscrete-pair` realizes `lc ~submetrizable`. -/
theorem face0735 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.SubmetrizableSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible ((WithTopology Bool ⊤)) := Classical.byContradiction (fun hx ↦ (@a8_3 (WithTopology Bool ⊤) inferInstance fact66 hx))
  have d1 : LocallyContractibleSpace ((WithTopology Bool ⊤)) := (@imp0392 (WithTopology Bool ⊤) inferInstance d0)
  exact ⟨(WithTopology Bool ⊤), inferInstance, d1, fact39⟩
assert_standard_axioms face0735

/-- `indiscrete-pair` realizes `limit-point-compact ~semimetrizable`. -/
theorem face0739 : ∃ (X : Type) (_ : TopologicalSpace X), (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧ (¬(TopologyByExample.Develop.Semi X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact91, fact50⟩
assert_standard_axioms face0739

/-- `indiscrete-pair` realizes `locally-countable ~totally-path-disconnected`. -/
theorem face0750 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyCountableSpace X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact92, fact23⟩
assert_standard_axioms face0750

/-- `indiscrete-pair` realizes `markov-k-rothberger ~van-douwen-d-space`. -/
theorem face0830 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .one .current X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (WithTopology Bool ⊤) := Classical.byContradiction (fun hx ↦ (@k1_1 (WithTopology Bool ⊤) inferInstance fact95 hx))
  exact ⟨(WithTopology Bool ⊤), inferInstance, d0, indiscrete_pair_not_d⟩
assert_standard_axioms face0830

/-- `indiscrete-pair` realizes `markov-rothberger ~t2`. -/
theorem face0838 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(T2Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact96, fact30⟩
assert_standard_axioms face0838

/-- `indiscrete-pair` realizes `menger ~van-douwen-d-space`. -/
theorem face0845 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .fin .sequence X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact99, indiscrete_pair_not_d⟩
assert_standard_axioms face0845

/-- `indiscrete-pair` realizes `omega-rothberger rationally-acyclic`. -/
theorem face0868 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (TopologyByExample.RationallyAcyclicSpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence (WithTopology Bool ⊤) := Classical.byContradiction (fun hx ↦ (@k3_1 (WithTopology Bool ⊤) inferInstance fact28 hx))
  exact ⟨(WithTopology Bool ⊤), inferInstance, d0, fact100⟩
assert_standard_axioms face0868

/-- `indiscrete-pair` realizes `omega-rothberger ~totally-path-disconnected`. -/
theorem face0876 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence (WithTopology Bool ⊤) := Classical.byContradiction (fun hx ↦ (@k3_1 (WithTopology Bool ⊤) inferInstance fact28 hx))
  exact ⟨(WithTopology Bool ⊤), inferInstance, d0, fact23⟩
assert_standard_axioms face0876

/-- `indiscrete-pair` realizes `omega-rothberger ~van-douwen-d-space`. -/
theorem face0877 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .omega .one .sequence X) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence (WithTopology Bool ⊤) := Classical.byContradiction (fun hx ↦ (@k3_1 (WithTopology Bool ⊤) inferInstance fact28 hx))
  exact ⟨(WithTopology Bool ⊤), inferInstance, d0, indiscrete_pair_not_d⟩
assert_standard_axioms face0877

/-- `indiscrete-pair` realizes `open-path-components ~regular-hausdorff`. -/
theorem face0895 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(RegularSpace X ∧ T2Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact101, fact102⟩
assert_standard_axioms face0895

/-- `indiscrete-pair` realizes `open-path-components ~van-douwen-d-space`. -/
theorem face0900 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.VanDouwenDSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact101, indiscrete_pair_not_d⟩
assert_standard_axioms face0900

/-- `indiscrete-pair` realizes `partition-topology weakly-contractible`. -/
theorem face0906 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.PartitionTopologySpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact1, fact7⟩
assert_standard_axioms face0906

/-- `indiscrete-pair` realizes `r0 ~t1`. -/
theorem face0935 : ∃ (X : Type) (_ : TopologicalSpace X), (R0Space X) ∧ (¬(T1Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact103, fact14⟩
assert_standard_axioms face0935

/-- `indiscrete-pair` realizes `rothberger ~totally-path-disconnected`. -/
theorem face0949 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .sequence X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact98, fact23⟩
assert_standard_axioms face0949

/-- `indiscrete-pair` realizes `semilocally-contractible ~unique-sequential-limits`. -/
theorem face0967 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (¬(TopologyByExample.UniqueSequentialLimitsSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact86, fact15⟩
assert_standard_axioms face0967

/-- `indiscrete-pair` realizes `strategically-rothberger ~totally-path-disconnected`. -/
theorem face0996 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .history X) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact97, fact23⟩
assert_standard_axioms face0996

/-- `indiscrete-pair` realizes `strongly-2-homogeneous ~t-d`. -/
theorem face0999 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyTwoHomogeneousSpace X) ∧ (¬(TopologyByExample.TDSpace X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact67, fact104⟩
assert_standard_axioms face0999

/-- `indiscrete-pair` realizes `strongly-2-homogeneous ~t1`. -/
theorem face1000 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyTwoHomogeneousSpace X) ∧ (¬(T1Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact67, fact14⟩
assert_standard_axioms face1000

/-- `indiscrete-pair` realizes `strongly-2-homogeneous ~t2`. -/
theorem face1001 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyTwoHomogeneousSpace X) ∧ (¬(T2Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact67, fact30⟩
assert_standard_axioms face1001

/-- `indiscrete-pair` realizes `strongly-connected ~subsingleton`. -/
theorem face1005 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.StronglyConnectedSpace X) ∧ (¬(Subsingleton X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact19, fact10⟩
assert_standard_axioms face1005

/-- `indiscrete-pair` realizes `ultraparacompact ~urysohn`. -/
theorem face1040 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.UltraparacompactSpace X) ∧ (¬(T25Space X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact80, fact105⟩
assert_standard_axioms face1040

/-- `indiscrete-pair` realizes `weakly-contractible zero-dimensional`. -/
theorem face1044 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact7, fact78⟩
assert_standard_axioms face1044

/-- `indiscrete-pair` realizes `~arc-connected weakly-contractible`. -/
theorem face1102 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact29, fact7⟩
assert_standard_axioms face1102

/-- `indiscrete-pair` realizes `~at-least-three-points weakly-contractible`. -/
theorem face1110 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(3 ≤ Cardinal.mk X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact52, fact7⟩
assert_standard_axioms face1110

/-- `indiscrete-pair` realizes `~cgwh k-omega-1-space`. -/
theorem face1159 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact107, fact87⟩
assert_standard_axioms face1159

/-- `indiscrete-pair` realizes `~cgwh k1-space`. -/
theorem face1160 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)) ∧ (CompactlyCoherentSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact107, fact108⟩
assert_standard_axioms face1160

/-- `indiscrete-pair` realizes `~closed-retracts first-countable`. -/
theorem face1162 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (FirstCountableTopology X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact109, fact62⟩
assert_standard_axioms face1162

/-- `indiscrete-pair` realizes `~closed-retracts k-omega-1-space`. -/
theorem face1163 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact109, fact87⟩
assert_standard_axioms face1163

/-- `indiscrete-pair` realizes `~closed-retracts k1-space`. -/
theorem face1165 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (CompactlyCoherentSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact109, fact108⟩
assert_standard_axioms face1165

/-- `indiscrete-pair` realizes `~closed-retracts k2-space`. -/
theorem face1166 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ClosedRetracts X)) ∧ (CompactlyGeneratedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact109, fact112⟩
assert_standard_axioms face1166

/-- `indiscrete-pair` realizes `~d-space ~dispersion-free`. -/
theorem face1299 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DSpace X)) ∧ (¬(¬ TopologyByExample.HasDispersionPoint X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact113, fact114⟩
assert_standard_axioms face1299

/-- `indiscrete-pair` realizes `~dispersion-free weakly-contractible`. -/
theorem face1318 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(¬ TopologyByExample.HasDispersionPoint X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact114, fact7⟩
assert_standard_axioms face1318

/-- `indiscrete-pair` realizes `~door noetherian`. -/
theorem face1322 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DoorSpace X)) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact115, fact47⟩
assert_standard_axioms face1322

/-- `indiscrete-pair` realizes `~embeddable-in-real-line rothberger`. -/
theorem face1326 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbeddableInRealLine X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .sequence X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact55, fact98⟩
assert_standard_axioms face1326

/-- `indiscrete-pair` realizes `~embeddable-in-real-line ultraparacompact`. -/
theorem face1328 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbeddableInRealLine X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact55, fact80⟩
assert_standard_axioms face1328

/-- `indiscrete-pair` realizes `~embedded-arc-connected has-dispersion-point`. -/
theorem face1329 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ArcConnectedSpace X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact116, fact8⟩
assert_standard_axioms face1329

/-- `indiscrete-pair` realizes `~embedded-arc-connected simply-connected`. -/
theorem face1331 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ArcConnectedSpace X)) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact116, fact81⟩
assert_standard_axioms face1331

/-- `indiscrete-pair` realizes `~empty-space-property hereditarily-connected`. -/
theorem face1336 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsEmpty X)) ∧ (TopologyByExample.HereditarilyConnectedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact117, fact66⟩
assert_standard_axioms face1336

/-- `indiscrete-pair` realizes `~empty-space-property ~has-closed-point`. -/
theorem face1339 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsEmpty X)) ∧ (¬(TopologyByExample.HasClosedPoint X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact117, fact118⟩
assert_standard_axioms face1339

/-- `indiscrete-pair` realizes `~fixed-point-property has-dispersion-point`. -/
theorem face1371 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FixedPointProperty X)) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact119, fact8⟩
assert_standard_axioms face1371

/-- `indiscrete-pair` realizes `~functionally-hausdorff k-omega-1-space`. -/
theorem face1380 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FunctionallyHausdorffSpace X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact38, fact87⟩
assert_standard_axioms face1380

/-- `indiscrete-pair` realizes `~functionally-hausdorff ultraparacompact`. -/
theorem face1384 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FunctionallyHausdorffSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact38, fact80⟩
assert_standard_axioms face1384

/-- `indiscrete-pair` realizes `~go-space semilocally-contractible`. -/
theorem face1390 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GeneralizedOrderedSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact120, fact86⟩
assert_standard_axioms face1390

/-- `indiscrete-pair` realizes `~go-space weakly-contractible`. -/
theorem face1393 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GeneralizedOrderedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact120, fact7⟩
assert_standard_axioms face1393

/-- `indiscrete-pair` realizes `~go-space weakly-locally-contractible`. -/
theorem face1394 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GeneralizedOrderedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact120, fact85⟩
assert_standard_axioms face1394

/-- `indiscrete-pair` realizes `~hereditarily-realcompact open-components`. -/
theorem face1423 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyRealcompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact122, fact123⟩
assert_standard_axioms face1423

/-- `indiscrete-pair` realizes `~hereditarily-realcompact semilocally-contractible`. -/
theorem face1424 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyRealcompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact122, fact86⟩
assert_standard_axioms face1424

/-- `indiscrete-pair` realizes `~k1-hausdorff open-path-components`. -/
theorem face1458 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOneHausdorff X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact17, fact101⟩
assert_standard_axioms face1458

/-- `indiscrete-pair` realizes `~k2-hausdorff p-space`. -/
theorem face1462 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ (TopologyByExample.PSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact124, fact125⟩
assert_standard_axioms face1462

/-- `indiscrete-pair` realizes `~k2-hausdorff ultraparacompact`. -/
theorem face1464 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact124, fact80⟩
assert_standard_axioms face1464

/-- `indiscrete-pair` realizes `~k2-hausdorff weakly-locally-contractible`. -/
theorem face1465 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact124, fact85⟩
assert_standard_axioms face1465

/-- `indiscrete-pair` realizes `~kc-space ultraparacompact`. -/
theorem face1475 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.KCSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact16, fact80⟩
assert_standard_axioms face1475

/-- `indiscrete-pair` realizes `~kc-space weakly-locally-contractible`. -/
theorem face1476 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.KCSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact16, fact85⟩
assert_standard_axioms face1476

/-- `indiscrete-pair` realizes `~linearly-orderable ultraparacompact`. -/
theorem face1486 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact54, fact80⟩
assert_standard_axioms face1486

/-- `indiscrete-pair` realizes `~locally-arc-connected noetherian`. -/
theorem face1489 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact88, fact47⟩
assert_standard_axioms face1489

/-- `indiscrete-pair` realizes `~locally-embedded-arc-connected locally-path-connected`. -/
theorem face1505 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyArcConnectedSpace X)) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact126, fact21⟩
assert_standard_axioms face1505

/-- `indiscrete-pair` realizes `~locally-hausdorff semilocally-contractible`. -/
theorem face1507 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyHausdorffSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact36, fact86⟩
assert_standard_axioms face1507

/-- `indiscrete-pair` realizes `~locally-hausdorff weakly-locally-compact`. -/
theorem face1508 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyHausdorffSpace X)) ∧ (WeaklyLocallyCompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact36, fact93⟩
assert_standard_axioms face1508

/-- `indiscrete-pair` realizes `~punctiform strongly-connected`. -/
theorem face1579 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PunctiformSpace X)) ∧ (TopologyByExample.StronglyConnectedSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact24, fact19⟩
assert_standard_axioms face1579

/-- `indiscrete-pair` realizes `~realcompact weakly-contractible`. -/
theorem face1591 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RealcompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact121, fact7⟩
assert_standard_axioms face1591

/-- `indiscrete-pair` realizes `~regular-hausdorff semilocally-contractible`. -/
theorem face1592 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(RegularSpace X ∧ T2Space X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact102, fact86⟩
assert_standard_axioms face1592

/-- `indiscrete-pair` realizes `~regular-hausdorff weakly-locally-contractible`. -/
theorem face1595 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(RegularSpace X ∧ T2Space X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact102, fact85⟩
assert_standard_axioms face1595

/-- `indiscrete-pair` realizes `~semi-hausdorff semilocally-contractible`. -/
theorem face1608 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiHausdorffSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact46, fact86⟩
assert_standard_axioms face1608

/-- `indiscrete-pair` realizes `~sober ultraparacompact`. -/
theorem face1628 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SoberSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact63, fact80⟩
assert_standard_axioms face1628

/-- `indiscrete-pair` realizes `~sober weakly-contractible`. -/
theorem face1630 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SoberSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact63, fact7⟩
assert_standard_axioms face1630

/-- `indiscrete-pair` realizes `~strongly-kc weakly-contractible`. -/
theorem face1639 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyKCSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact42, fact7⟩
assert_standard_axioms face1639

/-- `indiscrete-pair` realizes `~strongly-kc weakly-locally-contractible`. -/
theorem face1640 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyKCSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact42, fact85⟩
assert_standard_axioms face1640

/-- `indiscrete-pair` realizes `~t0 uniquely-homogeneous`. -/
theorem face1656 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(T0Space X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact11, indiscrete_pair_uniquelyHomogeneous⟩
assert_standard_axioms face1656

/-- `indiscrete-pair` realizes `~totally-disconnected ultraparacompact`. -/
theorem face1659 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TotallyDisconnectedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact26, fact80⟩
assert_standard_axioms face1659

/-- `indiscrete-pair` realizes `~totally-path-disconnected ultraparacompact`. -/
theorem face1660 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact23, fact80⟩
assert_standard_axioms face1660

/-- `indiscrete-pair` realizes `~totally-path-disconnected zero-set-f-space`. -/
theorem face1661 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ (TopologyByExample.ZeroSetFSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact23, fact127⟩
assert_standard_axioms face1661

/-- `indiscrete-pair` realizes `~totally-separated ultraparacompact`. -/
theorem face1662 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TotallySeparatedSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact31, fact80⟩
assert_standard_axioms face1662

/-- `indiscrete-pair` realizes `~tychonoff-space ultraparacompact`. -/
theorem face1663 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X ∧ T2Space X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact128, fact80⟩
assert_standard_axioms face1663

/-- `indiscrete-pair` realizes `~tychonoff-space weakly-locally-contractible`. -/
theorem face1664 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X ∧ T2Space X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact128, fact85⟩
assert_standard_axioms face1664

/-- `indiscrete-pair` realizes `~unique-sequential-limits weakly-contractible`. -/
theorem face1668 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.UniqueSequentialLimitsSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(WithTopology Bool ⊤), inferInstance, fact15, fact7⟩
assert_standard_axioms face1668

/-- `sierpinski-space` realizes `almost-discrete biconnected`. -/
theorem face0042 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.BiconnectedSpace X) := by
  exact ⟨(Prop), inferInstance, fact129, fact131⟩
assert_standard_axioms face0042

/-- `sierpinski-space` realizes `almost-discrete hereditarily-lindelof`. -/
theorem face0043 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (HereditarilyLindelofSpace X) := by
  exact ⟨(Prop), inferInstance, fact129, fact134⟩
assert_standard_axioms face0043

/-- `sierpinski-space` realizes `almost-discrete hyperconnected`. -/
theorem face0044 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (PreirreducibleSpace X) := by
  exact ⟨(Prop), inferInstance, fact129, fact135⟩
assert_standard_axioms face0044

/-- `sierpinski-space` realizes `almost-discrete open-components`. -/
theorem face0045 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact138⟩
assert_standard_axioms face0045

/-- `sierpinski-space` realizes `almost-discrete open-path-components`. -/
theorem face0046 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact139⟩
assert_standard_axioms face0046

/-- `sierpinski-space` realizes `almost-discrete pseudoradial`. -/
theorem face0047 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.RadialMore.Pseudo X) := by
  exact ⟨(Prop), inferInstance, fact129, fact143⟩
assert_standard_axioms face0047

/-- `sierpinski-space` realizes `almost-discrete semilocally-contractible`. -/
theorem face0049 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact149⟩
assert_standard_axioms face0049

/-- `sierpinski-space` realizes `almost-discrete sigma-connected`. -/
theorem face0051 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  exact ⟨(Prop), inferInstance, fact129, fact150⟩
assert_standard_axioms face0051

/-- `sierpinski-space` realizes `almost-discrete ~monotonically-normal`. -/
theorem face0055 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.MonotonicallyNormalSpace X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact152⟩
assert_standard_axioms face0055

/-- `sierpinski-space` realizes `almost-discrete ~perfectly-normal`. -/
theorem face0057 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(PerfectlyNormalSpace X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact154⟩
assert_standard_axioms face0057

/-- `sierpinski-space` realizes `almost-discrete ~submetrizable`. -/
theorem face0059 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.SubmetrizableSpace X)) := by
  exact ⟨(Prop), inferInstance, fact129, fact158⟩
assert_standard_axioms face0059

/-- `sierpinski-space` realizes `basically-disconnected ~locally-pseudometrizable`. -/
theorem face0115 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(TopologyByExample.LocallyPseudoMetrizableSpace X)) := by
  exact ⟨(Prop), inferInstance, fact159, fact160⟩
assert_standard_axioms face0115

/-- `sierpinski-space` realizes `basically-disconnected ~zero-dimensional`. -/
theorem face0119 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (¬(ZeroDimensionalSpace X)) := by
  exact ⟨(Prop), inferInstance, fact159, fact163⟩
assert_standard_axioms face0119

/-- `sierpinski-space` realizes `biconnected ~gdelta-space`. -/
theorem face0145 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.GDeltaSpace X)) := by
  exact ⟨(Prop), inferInstance, fact131, fact164⟩
assert_standard_axioms face0145

/-- `sierpinski-space` realizes `biconnected ~strongly-locally-homogeneous`. -/
theorem face0165 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) := by
  exact ⟨(Prop), inferInstance, fact131, fact166⟩
assert_standard_axioms face0165

/-- `sierpinski-space` realizes `compact-open-basis ~embeds-in-w-group`. -/
theorem face0255 : ∃ (X : Type) (_ : TopologicalSpace X), (PrespectralSpace X) ∧ (¬(TopologyByExample.EmbedsInWGroup X)) := by
  exact ⟨(Prop), inferInstance, fact168, fact171⟩
assert_standard_axioms face0255

/-- `sierpinski-space` realizes `door ~totally-separated`. -/
theorem face0447 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DoorSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Prop), inferInstance, fact172, fact162⟩
assert_standard_axioms face0447

/-- `sierpinski-space` realizes `finite-cantor-bendixson-rank ~totally-separated`. -/
theorem face0512 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(Prop), inferInstance, fact173, fact162⟩
assert_standard_axioms face0512

/-- `sierpinski-space` realizes `has-closed-point ~t1`. -/
theorem face0556 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasClosedPoint X) ∧ (¬(T1Space X)) := by
  exact ⟨(Prop), inferInstance, fact174, fact151⟩
assert_standard_axioms face0556

/-- `sierpinski-space` realizes `k-omega-1-space ~semiregular`. -/
theorem face0641 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.SemiregularSpace X)) := by
  exact ⟨(Prop), inferInstance, fact176, fact178⟩
assert_standard_axioms face0641

/-- `sierpinski-space` realizes `lc ~locally-pseudometrizable`. -/
theorem face0726 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.LocallyPseudoMetrizableSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Prop) := Classical.byContradiction (fun hx ↦ (@a8_3 (Prop) inferInstance fact180 hx))
  have d1 : LocallyContractibleSpace (Prop) := (@imp0392 (Prop) inferInstance d0)
  exact ⟨(Prop), inferInstance, d1, fact160⟩
assert_standard_axioms face0726

/-- `sierpinski-space` realizes `lc ~proximal`. -/
theorem face0730 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (¬(TopologyByExample.ProximalSpace X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Prop) := Classical.byContradiction (fun hx ↦ (@a8_3 (Prop) inferInstance fact180 hx))
  have d1 : LocallyContractibleSpace (Prop) := (@imp0392 (Prop) inferInstance d0)
  exact ⟨(Prop), inferInstance, d1, fact181⟩
assert_standard_axioms face0730

/-- `sierpinski-space` realizes `markov-rothberger ~semiregular`. -/
theorem face0837 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .point .one .current X) ∧ (¬(TopologyByExample.SemiregularSpace X)) := by
  exact ⟨(Prop), inferInstance, fact182, fact178⟩
assert_standard_axioms face0837

/-- `sierpinski-space` realizes `~cardinality-c ~strongly-locally-homogeneous`. -/
theorem face1152 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X = Cardinal.continuum)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) := by
  exact ⟨(Prop), inferInstance, fact184, fact166⟩
assert_standard_axioms face1152

/-- `sierpinski-space` realizes `~completely-regular ultraparacompact`. -/
theorem face1218 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompletelyRegularSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Prop), inferInstance, fact170, fact185⟩
assert_standard_axioms face1218

/-- `sierpinski-space` realizes `~embeds-in-w-group lc`. -/
theorem face1332 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbedsInWGroup X)) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : TopologyByExample.LocalHomotopy.LocalContractible (Prop) := Classical.byContradiction (fun hx ↦ (@a8_3 (Prop) inferInstance fact180 hx))
  have d1 : LocallyContractibleSpace (Prop) := (@imp0392 (Prop) inferInstance d0)
  exact ⟨(Prop), inferInstance, fact171, d1⟩
assert_standard_axioms face1332

/-- `sierpinski-space` realizes `~embeds-in-w-group limit-point-compact`. -/
theorem face1333 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbedsInWGroup X)) ∧ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  exact ⟨(Prop), inferInstance, fact171, fact187⟩
assert_standard_axioms face1333

/-- `sierpinski-space` realizes `~embeds-in-w-group markov-rothberger`. -/
theorem face1334 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbedsInWGroup X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(Prop), inferInstance, fact171, fact182⟩
assert_standard_axioms face1334

/-- `sierpinski-space` realizes `~gdelta-space hereditarily-lindelof`. -/
theorem face1388 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GDeltaSpace X)) ∧ (HereditarilyLindelofSpace X) := by
  exact ⟨(Prop), inferInstance, fact164, fact134⟩
assert_standard_axioms face1388

/-- `sierpinski-space` realizes `~homogeneous omega-rothberger`. -/
theorem face1430 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HomogeneousSpace X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence Prop := Classical.byContradiction (fun hx ↦ (@k3_1 (Prop) inferInstance fact140 hx))
  exact ⟨(Prop), inferInstance, fact190, d0⟩
assert_standard_axioms face1430

/-- `sierpinski-space` realizes `~homogeneous ultraparacompact`. -/
theorem face1431 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HomogeneousSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Prop), inferInstance, fact190, fact185⟩
assert_standard_axioms face1431

/-- `sierpinski-space` realizes `~indiscrete ~t1`. -/
theorem face1437 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IndiscreteTopology X)) ∧ (¬(T1Space X)) := by
  exact ⟨(Prop), inferInstance, fact177, fact151⟩
assert_standard_axioms face1437

/-- `sierpinski-space` realizes `~metrizable spectral`. -/
theorem face1533 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologicalSpace.MetrizableSpace X)) ∧ (SpectralSpace X) := by
  exact ⟨(Prop), inferInstance, fact191, fact194⟩
assert_standard_axioms face1533

/-- `sierpinski-space` realizes `~r1 second-countable`. -/
theorem face1584 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(R1Space X)) ∧ (SecondCountableTopology X) := by
  exact ⟨(Prop), inferInstance, fact195, fact133⟩
assert_standard_axioms face1584

/-- `sierpinski-space` realizes `~semiregular ~t1`. -/
theorem face1614 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SemiregularSpace X)) ∧ (¬(T1Space X)) := by
  exact ⟨(Prop), inferInstance, fact178, fact151⟩
assert_standard_axioms face1614

/-- `sierpinski-space` realizes `~strongly-locally-homogeneous ultraparacompact`. -/
theorem face1642 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyLocallyHomogeneousSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(Prop), inferInstance, fact166, fact185⟩
assert_standard_axioms face1642

/-- `sierpinski-space` realizes `~t1 van-douwen-d-space`. -/
theorem face1657 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(T1Space X)) ∧ (TopologyByExample.VanDouwenDSpace X) := by
  exact ⟨(Prop), inferInstance, fact151, sierpinski_d⟩
assert_standard_axioms face1657

/-- `arens-space` realizes `aleph-zero-space ~embeds-in-w-group`. -/
theorem face0032 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.EmbedsInWGroup X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact205, fact208⟩
assert_standard_axioms face0032

/-- `arens-space` realizes `cosmic ~embeds-in-w-group`. -/
theorem face0314 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.EmbedsInWGroup X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact211, fact208⟩
assert_standard_axioms face0314

/-- `arens-space` realizes `cosmic ~semimetrizable`. -/
theorem face0316 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.Develop.Semi X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact211, fact213⟩
assert_standard_axioms face0316

/-- `arens-space` realizes `k-omega-1-space ~sigma-locally-compact`. -/
theorem face0644 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact214, fact218⟩
assert_standard_axioms face0644

/-- `arens-space` realizes `k-omega-3-space ~weakly-locally-compact`. -/
theorem face0689 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact220, fact217⟩
assert_standard_axioms face0689

/-- `arens-space` realizes `symmetrizable ~w-space`. -/
theorem face1010 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Symmetrizable X) ∧ (¬(TopologyByExample.WSpace X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact221, fact207⟩
assert_standard_axioms face1010

/-- `arens-space` realizes `symmetrizable ~well-based`. -/
theorem face1011 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.Develop.Symmetrizable X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact221, fact224⟩
assert_standard_axioms face1011

/-- `arens-space` realizes `weakly-first-countable ~well-based`. -/
theorem face1050 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RadialMore.Weak X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact225, fact224⟩
assert_standard_axioms face1050

/-- `arens-space` realizes `~core-compact k-omega-3-space`. -/
theorem face1229 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoreCompactSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact229, fact220⟩
assert_standard_axioms face1229

/-- `arens-space` realizes `~developable ultraparacompact`. -/
theorem face1307 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact230, fact232⟩
assert_standard_axioms face1307

/-- `arens-space` realizes `~embeds-in-w-group zero-dimensional`. -/
theorem face1335 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.EmbedsInWGroup X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact208, fact196⟩
assert_standard_axioms face1335

/-- `arens-space` realizes `~locally-pseudometrizable sigma-space`. -/
theorem face1510 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyPseudoMetrizableSpace X)) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact233, fact235⟩
assert_standard_axioms face1510

/-- `arens-space` realizes `~locally-pseudometrizable zero-dimensional`. -/
theorem face1511 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyPseudoMetrizableSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact233, fact196⟩
assert_standard_axioms face1511

/-- `arens-space` realizes `~metrizable sigma-space`. -/
theorem face1532 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologicalSpace.MetrizableSpace X)) ∧ ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact236, fact235⟩
assert_standard_axioms face1532

/-- `arens-space` realizes `~proximal zero-dimensional`. -/
theorem face1570 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ProximalSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact237, fact196⟩
assert_standard_axioms face1570

/-- `arens-space` realizes `~radial symmetrizable`. -/
theorem face1586 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialSpace X)) ∧ (TopologyByExample.Develop.Symmetrizable X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact238, fact221⟩
assert_standard_axioms face1586

/-- `arens-space` realizes `~radial totally-disconnected`. -/
theorem face1587 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact238, fact240⟩
assert_standard_axioms face1587

/-- `arens-space` realizes `~radial ultraparacompact`. -/
theorem face1588 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RadialSpace X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact238, fact232⟩
assert_standard_axioms face1588

/-- `arens-space` realizes `~w-space zero-dimensional`. -/
theorem face1670 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.WSpace X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.ArensSpace), inferInstance, fact207, fact196⟩
assert_standard_axioms face1670

/-- `long-line` realizes `locally-euclidean ~meta-lindelof`. -/
theorem face0762 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(TopologyByExample.MetaLindelofSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, fact247⟩
assert_standard_axioms face0762

/-- `long-line` realizes `locally-euclidean ~omega-lindelof`. -/
theorem face0763 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LongLine) := (fun hx ↦ (@k2_2 (TopologyByExample.LongLine) inferInstance hx fact249))
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, d0⟩
assert_standard_axioms face0763

/-- `long-line` realizes `locally-euclidean ~omega-menger`. -/
theorem face0764 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.LongLine) := (fun hx ↦ (@k2_2 (TopologyByExample.LongLine) inferInstance hx fact249))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.LongLine) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.LongLine) inferInstance hx))
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, d1⟩
assert_standard_axioms face0764

/-- `long-line` realizes `locally-euclidean ~sigma-compact`. -/
theorem face0765 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, fact250⟩
assert_standard_axioms face0765

/-- `long-line` realizes `locally-euclidean ~sigma-locally-compact`. -/
theorem face0766 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, fact251⟩
assert_standard_axioms face0766

/-- `long-line` realizes `locally-euclidean ~sigma-relatively-compact`. -/
theorem face0767 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(TopologyByExample.CoverGames.SigmaRelative X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, fact256⟩
assert_standard_axioms face0767

/-- `long-line` realizes `locally-euclidean ~submetacompact`. -/
theorem face0768 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (¬(TopologyByExample.SubmetacompactSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact243, fact257⟩
assert_standard_axioms face0768

/-- `long-line` realizes `locally-n-euclidean ~sigma-compact`. -/
theorem face0797 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact242, fact250⟩
assert_standard_axioms face0797

/-- `long-line` realizes `locally-one-euclidean ~sigma-compact`. -/
theorem face0816 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Charts X ℝ) ∧ (¬(SigmaCompactSpace X)) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact241, fact250⟩
assert_standard_axioms face0816

/-- `long-line` realizes `~countable-pi-weight locally-euclidean`. -/
theorem face1266 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablePiWeight X)) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact260, fact243⟩
assert_standard_axioms face1266

/-- `long-line` realizes `~k-menger locally-n-euclidean`. -/
theorem face1443 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.LongLine) := (fun hx ↦ (@k2_1 (TopologyByExample.LongLine) inferInstance hx fact249))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.LongLine) := (fun hx ↦ d0 (@imp0121 (TopologyByExample.LongLine) inferInstance hx))
  exact ⟨(TopologyByExample.LongLine), inferInstance, d1, fact242⟩
assert_standard_axioms face1443

/-- `long-line` realizes `~k-omega-1-space locally-n-euclidean`. -/
theorem face1450 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOmega false X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(TopologyByExample.LongLine), inferInstance, fact265, fact242⟩
assert_standard_axioms face1450

/-- `plane` realizes `cosmic ~locally-orderable`. -/
theorem face0315 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) ∧ (¬(TopologyByExample.LocallyOrderableSpace X)) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact279, fact280⟩
assert_standard_axioms face0315

/-- `plane` realizes `embeddable-in-euclidean-space ~linearly-orderable`. -/
theorem face0467 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact282, fact283⟩
assert_standard_axioms face0467

/-- `plane` realizes `fully-normal ~has-countable-dispersion-set`. -/
theorem face0537 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact294, fact295⟩
assert_standard_axioms face0537

/-- `plane` realizes `k-omega-3-space ~locally-orderable`. -/
theorem face0674 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.LocallyOrderableSpace X)) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact306, fact280⟩
assert_standard_axioms face0674

/-- `plane` realizes `~dim-at-most-one k-omega-3-space`. -/
theorem face1310 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DimAtMostOneSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact307, fact306⟩
assert_standard_axioms face1310

/-- `plane` realizes `~has-countable-dispersion-set perfectly-normal-t1`. -/
theorem face1401 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (PerfectlyNormalSpace X ∧ T1Space X) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact295, fact309⟩
assert_standard_axioms face1401

/-- `plane` realizes `~has-countable-dispersion-set semimetrizable`. -/
theorem face1402 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (TopologyByExample.Develop.Semi X) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact295, fact311⟩
assert_standard_axioms face1402

/-- `plane` realizes `~has-countable-dispersion-set sigma-locally-finite-network`. -/
theorem face1403 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact295, fact313⟩
assert_standard_axioms face1403

/-- `plane` realizes `~has-countable-dispersion-set unique-sequential-limits`. -/
theorem face1406 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (TopologyByExample.UniqueSequentialLimitsSpace X) := by
  exact ⟨(ℝ × ℝ), inferInstance, fact295, fact316⟩
assert_standard_axioms face1406

/-- `comb-space` realizes `acyclic ~lc-one`. -/
theorem face0009 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AcyclicSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact318, fact321⟩
assert_standard_axioms face0009

/-- `comb-space` realizes `arc-connected ~locally-simply-connected`. -/
theorem face0088 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.InjectivelyPathConnectedSpace X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact322, fact323⟩
assert_standard_axioms face0088

/-- `comb-space` realizes `embedded-arc-connected ~locally-connected`. -/
theorem face0482 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(LocallyConnectedSpace X)) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact326, fact319⟩
assert_standard_axioms face0482

/-- `comb-space` realizes `~lc-one weakly-contractible`. -/
theorem face1482 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LCOne (X))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact321, fact327⟩
assert_standard_axioms face1482

/-- `comb-space` realizes `~locally-connected weakly-contractible`. -/
theorem face1501 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyConnectedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact319, fact327⟩
assert_standard_axioms face1501

/-- `comb-space` realizes `~locally-simply-connected weakly-contractible`. -/
theorem face1520 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.CombSpace), inferInstance, fact323, fact327⟩
assert_standard_axioms face1520

/-- `peng-wu-group` realizes `dieudonne-complete ~omega-lindelof`. -/
theorem face0440 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.DieudonneCompleteSpace X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  exact ⟨(TopologyByExample.PengWu.Space), inferInstance, fact337, fact338⟩
assert_standard_axioms face0440

/-- `peng-wu-group` realizes `hereditarily-lindelof ~omega-menger`. -/
theorem face0601 : ∃ (X : Type) (_ : TopologicalSpace X), (HereditarilyLindelofSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  exact ⟨(TopologyByExample.PengWu.Space), inferInstance, fact334, fact339⟩
assert_standard_axioms face0601

/-- `peng-wu-group` realizes `lindelof ~omega-lindelof`. -/
theorem face0741 : ∃ (X : Type) (_ : TopologicalSpace X), (LindelofSpace X) ∧ (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) := by
  exact ⟨(TopologyByExample.PengWu.Space), inferInstance, fact335, fact338⟩
assert_standard_axioms face0741

/-- `peng-wu-group` realizes `~omega-lindelof open-orbits`. -/
theorem face1540 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.OpenOrbitsSpace X) := by
  exact ⟨(TopologyByExample.PengWu.Space), inferInstance, fact338, fact342⟩
assert_standard_axioms face1540

/-- `peng-wu-group` realizes `~omega-lindelof realcompact`. -/
theorem face1542 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (TopologyByExample.RealcompactSpace X) := by
  exact ⟨(TopologyByExample.PengWu.Space), inferInstance, fact338, fact336⟩
assert_standard_axioms face1542

/-- `l1-supercontinuum` realizes `aleph-space ~cardinality-less-than-2-to-c`. -/
theorem face0025 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := by
  have d0 : ¬(Cardinal.mk TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum < 2 ^ Cardinal.continuum) := (fun hx ↦ (@c1_4 (TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum) hx fact353))
  exact ⟨(TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum), inferInstance, fact352, d0⟩
assert_standard_axioms face0025

/-- `l1-supercontinuum` realizes `completely-metrizable ~weight-at-most-c`. -/
theorem face0268 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum), inferInstance, fact346, fact356⟩
assert_standard_axioms face0268

/-- `l1-supercontinuum` realizes `sigma-locally-finite-network ~weight-at-most-c`. -/
theorem face0989 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SigmaLocallyFiniteNetwork X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum), inferInstance, fact357, fact356⟩
assert_standard_axioms face0989

/-- `l1-supercontinuum` realizes `~cardinality-at-most-2-to-c semilocally-contractible`. -/
theorem face1140 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum), inferInstance, fact353, fact360⟩
assert_standard_axioms face1140

/-- `discrete-power-set-reals` realizes `cardinality-2-to-c cw-complex`. -/
theorem face0178 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.CWComplexSpace X) := by
  exact ⟨(TopologyByExample.DiscreteSourceCardinalities.PowerSetReals), inferInstance, fact361, fact363⟩
assert_standard_axioms face0178

/-- `discrete-power-set-reals` realizes `cardinality-2-to-c partition-topology`. -/
theorem face0188 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  exact ⟨(TopologyByExample.DiscreteSourceCardinalities.PowerSetReals), inferInstance, fact361, fact364⟩
assert_standard_axioms face0188

/-- `discrete-power-set-reals` realizes `cardinality-2-to-c ultrametrizable`. -/
theorem face0198 : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = 2 ^ Cardinal.continuum) ∧ (TopologyByExample.UltrametrizableSpace X) := by
  exact ⟨(TopologyByExample.DiscreteSourceCardinalities.PowerSetReals), inferInstance, fact361, fact365⟩
assert_standard_axioms face0198

/-- `sorgenfrey-line` realizes `~connected ~omega-rothberger`. -/
theorem face1220 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PreconnectedSpace X)) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) := by
  exact ⟨(TopologyByExample.SorgenfreyLine), inferInstance, fact369, fact372⟩
assert_standard_axioms face1220

/-- `sorgenfrey-line` realizes `~omega-lindelof zero-dimensional`. -/
theorem face1547 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.CountableSubcover .omega X)) ∧ (ZeroDimensionalSpace X) := by
  exact ⟨(TopologyByExample.SorgenfreyLine), inferInstance, fact370, fact366⟩
assert_standard_axioms face1547

/-- `sorgenfrey-line` realizes `~omega-menger ultraparacompact`. -/
theorem face1550 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) ∧ (TopologyByExample.UltraparacompactSpace X) := by
  exact ⟨(TopologyByExample.SorgenfreyLine), inferInstance, fact371, fact374⟩
assert_standard_axioms face1550

/-- `closed-long-ray` realizes `complete-linearly-orderable ~has-countable-dispersion-set`. -/
theorem face0262 : ∃ (X : Type) (_ : TopologicalSpace X), (∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) ∧ (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨(OnePoint TopologyByExample.LongRay), inferInstance, fact378, fact380⟩
assert_standard_axioms face0262

/-- `closed-long-ray` realizes `~gdelta-diagonal linearly-orderable`. -/
theorem face1386 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsGδ (Set.diagonal X))) ∧ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := by
  exact ⟨(OnePoint TopologyByExample.LongRay), inferInstance, fact391, fact376⟩
assert_standard_axioms face1386

/-- `k-topology` realizes `cut-point-space ~path-connected`. -/
theorem face0418 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CutPointSpace X) ∧ (¬(TopologyByExample.PathPreconnectedSpace X)) := by
  exact ⟨(TopologyByExample.KTopology), inferInstance, fact392, fact393⟩
assert_standard_axioms face0418

/-- `k-topology` realizes `~path-connected sigma-connected`. -/
theorem face1567 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PathPreconnectedSpace X)) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  exact ⟨(TopologyByExample.KTopology), inferInstance, fact393, fact394⟩
assert_standard_axioms face1567

/-- `rp3-stick` realizes `t2 ~torsion-free-fundamental-group`. -/
theorem face1013 : ∃ (X : Type) (_ : TopologicalSpace X), (T2Space X) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, fact396, fact401⟩
assert_standard_axioms face1013

/-- `rp3-stick` realizes `t2 ~torsion-free-homology`. -/
theorem face1014 : ∃ (X : Type) (_ : TopologicalSpace X), (T2Space X) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, fact396, fact403⟩
assert_standard_axioms face1014

/-- `unit-interval@ch` realizes `cardinality-aleph-one topological-manifold-with-boundary`. -/
theorem face0202 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, (aleph_one_of_ch (unitInterval) hch fact412), fact417⟩
assert_standard_axioms face0202

/-- `unit-interval@ch` realizes `below-measurable cardinality-aleph-one topological-manifold-with-boundary`. -/
theorem T004_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BelowMeasurable X) ∧ (Cardinal.mk X = Cardinal.aleph 1) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(unitInterval), inferInstance, fact419, (aleph_one_of_ch (unitInterval) hch fact412), fact417⟩
assert_standard_axioms T004_example

/-- `closed-annulus` realizes `~has-countable-dispersion-set topological-manifold-with-boundary`. -/
theorem face1404 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HasCountableDispersionSet X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  exact ⟨(Circle × unitInterval), inferInstance, fact426, fact437⟩
assert_standard_axioms face1404

/-- `double-novak` realizes `~go-space sequentially-discrete`. -/
theorem face1391 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GeneralizedOrderedSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.DoubleNovak.Space), inferInstance, fact439, fact442⟩
assert_standard_axioms face1391

/-- `khalimsky-line` realizes `basically-disconnected cut-point-space`. -/
theorem face0102 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BasicallyDisconnectedSpace X) ∧ (TopologyByExample.CutPointSpace X) := by
  exact ⟨(TopologyByExample.KhalimskyLine), inferInstance, fact446, fact447⟩
assert_standard_axioms face0102

/-- `omega-one-plus-one` realizes `k-lindelof ordinal-space`. -/
theorem face0615 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.CountableSubcover .compact X) ∧ (TopologyByExample.OrdinalTopologySpace X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current (OnePoint TopologyByExample.OmegaOne) := Classical.byContradiction (fun hx ↦ (@k1_1 (OnePoint TopologyByExample.OmegaOne) inferInstance fact451 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current (OnePoint TopologyByExample.OmegaOne) := (@imp0521 (OnePoint TopologyByExample.OmegaOne) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history (OnePoint TopologyByExample.OmegaOne) := (@imp0119 (OnePoint TopologyByExample.OmegaOne) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence (OnePoint TopologyByExample.OmegaOne) := (@imp0120 (OnePoint TopologyByExample.OmegaOne) inferInstance d2)
  have d4 : TopologyByExample.CoverGames.CountableSubcover .compact (OnePoint TopologyByExample.OmegaOne) := (@imp0121 (OnePoint TopologyByExample.OmegaOne) inferInstance d3)
  exact ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, d4, fact452⟩
assert_standard_axioms face0615

/-- `post-office-metric` realizes `almost-discrete ~omega-menger`. -/
theorem face0056 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AlmostDiscreteSpace X) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.PostOfficeMetric) := (fun hx ↦ (@k2_2 (TopologyByExample.PostOfficeMetric) inferInstance hx fact456))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.PostOfficeMetric) := (fun hx ↦ d0 (@imp0092 (TopologyByExample.PostOfficeMetric) inferInstance hx))
  exact ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact453, d1⟩
assert_standard_axioms face0056

/-- `rigid-ordered-tree` realizes `anticompact ~weight-at-most-c`. -/
theorem face0084 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨(TopologyByExample.Spaces.OrderedTree.X), inferInstance, fact461, fact462⟩
assert_standard_axioms face0084

/-- `ultrafilter-rudin-dowker` realizes `biconnected ~quasi-sober`. -/
theorem face0158 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.BiconnectedSpace X) ∧ (¬(QuasiSober X)) := by
  exact ⟨(TopologyByExample.UltrafilterRudinDowker), inferInstance, fact463, fact469⟩
assert_standard_axioms face0158

end TopologyByExample.ForbiddenTriples
