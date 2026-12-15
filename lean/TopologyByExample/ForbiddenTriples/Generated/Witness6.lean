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
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Theorems.AbelianCog
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryLandmarks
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
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UpperMetacompactness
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

private theorem «construction_induced.subsingleton-characterisation.biconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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

private theorem «construction_induced.subsingleton-characterisation.compact.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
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
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    exact v_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.partition-topology.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PartitionTopologySpace X := by
  have s1 : TopologyByExample.PartitionTopologySpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.PartitionTopologySpace Empty := by
      intro h1
      exact (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace Empty)
    have v_partition_topology : TopologyByExample.PartitionTopologySpace Empty := (i_2 v_discrete)
    exact v_partition_topology
  have s2 : TopologyByExample.PartitionTopologySpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.PartitionTopologySpace Unit := by
      intro h1
      exact (TopologyByExample.PartitionTopologySpace.of_discrete : TopologyByExample.PartitionTopologySpace Unit)
    have v_partition_topology : TopologyByExample.PartitionTopologySpace Unit := (i_2 v_discrete)
    exact v_partition_topology
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.partitionTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.partitionTopology_iff h.some).2 s2

private theorem «construction_induced.subsingleton-characterisation.totally-disconnected.True» {X : Type _} [TopologicalSpace X] [Subsingleton X] :
    TotallyDisconnectedSpace X := by
  have s1 : TotallyDisconnectedSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    have v_admits_topological_group_structure : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.HomogeneousSpace Empty) → (¬(TotallyDisconnectedSpace Empty)) → TopologyByExample.AdmitsTopologicalGroupStructure Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3 : TopologyByExample.AdmitsTopologicalGroupStructure Empty)
    have v_totally_disconnected : TotallyDisconnectedSpace Empty := Classical.byContradiction fun hj ↦ v_admits_topological_group_structure (i_1 v_embeddable_in_real_line v_homogeneous hj)
    exact v_totally_disconnected
  have s2 : TotallyDisconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_2 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_2 v_embeddable_in_real_line hj) v_rigid
    have i_3 : (CompactSpace Unit) → (TopologyByExample.PunctiformSpace Unit) → TotallyDisconnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.compact_punctiform_totallyDisconnected : TotallyDisconnectedSpace Unit)
    have v_totally_disconnected : TotallyDisconnectedSpace Unit := (i_3 v_compact v_punctiform)
    exact v_totally_disconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.totallyDisconnectedSpace_iff h.some).2 s2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.admits-group-hfpp-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] ↦ (TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton : Subsingleton X)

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
private abbrev «conditional_rule.alexandrov-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] ↦ (inferInstance : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.alexandrov-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] ↦ (inferInstance : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.almost-discrete-implies-not-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] ↦ (TopologyByExample.almostDiscrete_not_openOrbits : ¬(TopologyByExample.OpenOrbitsSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-arc-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (TopologyByExample.anticompact_injectivelyPathConnected_subsingleton : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-implies-no-injective-convergent-sequence» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] ↦ (TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace : ¬(TopologyByExample.HasNontrivialConvergentSequence X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-implies-well-filtered» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] ↦ (TopologyByExample.anticompact_wellFilteredSpace : TopologyByExample.WellFilteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-t1-implies-kc-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-t1-implies-kc-square» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] ↦ (TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace : TopologyByExample.KCSquare X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) ↦ (TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton h2 : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.arc-connected-t2-implies-embedded-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] ↦ (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.artinian-t1-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] ↦ (TopologyByExample.ArtinianSpace.finite : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.at-least-four-points-implies-at-least-three-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) ↦ (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.baire-nonempty-implies-second-category» :=
  fun (X : Type _) [TopologicalSpace X] [BaireSpace X] [Nonempty X] ↦ (TopologyByExample.not_isMeagre_univ_of_baireSpace : ¬ IsMeagre (Set.univ : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.biconnected-not-t0-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) ↦ (TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2 : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion : TopologyByExample.TorsionHomeomorphismGroup X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.bihomogeneous-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] ↦ (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cgwh-implies-k2-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ↦ (TopologyByExample.compactlyGenerated_of_cgwh h1 : CompactlyGeneratedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-open-basis-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [PrespectralSpace X] ↦ (inferInstance : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.compact-t0-open-orbits-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [CompactSpace X] [T0Space X] [TopologyByExample.OpenOrbitsSpace X] ↦ (TopologyByExample.t1Space_of_compact_t0_openOrbits : T1Space X)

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
private abbrev «conditional_rule.completely-normal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] ↦ (inferInstance : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] ↦ (inferInstance : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] ↦ (TopologyByExample.zeroDimensional_of_completelyRegular_strong : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.conditions-imply-completely-normal-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro : CompletelyNormalSpace X ∧ T2Space X)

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
private abbrev «conditional_rule.conditions-imply-tychonoff» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] ↦ (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace X ∧ T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-linearly-orderable-has-cut-point» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3 : TopologyByExample.HasCutPoint X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-locally-path-connected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-rothberger-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) ↦ (TopologyByExample.CoverGames.strongly_connected h2 : TopologyByExample.StronglyConnectedSpace X)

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
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.biconnected.True» : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.compact.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.compact.True» : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.partition-topology.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.partition-topology.True» : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.construction_induced.subsingleton-characterisation.totally-disconnected.True» :=
  fun (X : Type _) [TopologicalSpace X] [Subsingleton X] ↦ («construction_induced.subsingleton-characterisation.totally-disconnected.True» : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.continuum-space-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↦ (TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1 : CompactSpace X)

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
private abbrev «conditional_rule.core-compact-t1-p-space-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [TopologyByExample.CoreCompactSpace X] ↦ (TopologyByExample.PSpace.discreteTopology_of_coreCompactSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-arc-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.InjectivelyPathConnectedSpace X] ↦ (TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-baire-open-orbits-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] ↦ (TopologyByExample.r0Space_of_countable_baire_openOrbits : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-first-countable-implies-second-countable» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] ↦ (inferInstance : SecondCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-lindelof» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (inferInstance : LindelofSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-markov-rothberger» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.sigmaCompactSpace_of_countable : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-scott-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-spread-implies-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSpread X] ↦ (TopologyByExample.ccc_of_countableSpread : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-t1-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] ↦ (inferInstance : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-tightness-t1-p-space-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] [TopologyByExample.CountablyTightSpace X] ↦ (TopologyByExample.PSpace.discrete_of_countablyTight : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-pseudocompact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (inferInstance : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-paracompact-implies-countably-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyMetacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-compact-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_metrizable : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-compact-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] ↦ (TopologyByExample.CWComplexes.cw_compact_separable : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-first-countable-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.CWComplexes.cw_firstCountable_locallyCompact : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cw-complex-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] ↦ (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace X)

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
private abbrev «conditional_rule.discrete-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] ↦ (TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-countable-extent-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.countable_of_countableExtent h2 : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-extremally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : ExtremallyDisconnected X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-indiscrete-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] ↦ (subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩ : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.dispersion-point-implies-biconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] ↦ (inferInstance : TopologyByExample.BiconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.door-t2-not-discrete-implies-almost-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) ↦ (TopologyByExample.DoorSpace.almostDiscrete h3 : TopologyByExample.AlmostDiscreteSpace X)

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
private abbrev «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) ↦ (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.embeds-in-w-group-implies-w-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] ↦ (TopologyByExample.EmbedsInWGroup.wSpace : TopologyByExample.WSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] ↦ (TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence : ¬(TopologyByExample.HasNontrivialConvergentSequence X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finite-homeo-implies-torsion-homeo» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup : TopologyByExample.TorsionHomeomorphismGroup X)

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
private abbrev «conditional_rule.finite-implies-scott» :=
  fun (X : Type _) [TopologicalSpace X] [Finite X] ↦ (TopologyByExample.finite_scottTopologySpace : TopologyByExample.ScottTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.finitely-many-open-sets-implies-noetherian» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) ↦ (TopologyByExample.FiniteOpens.noetherian h1 : TopologicalSpace.NoetherianSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (inferInstance : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-weakly-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-p-space-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] ↦ (TopologyByExample.firstCountable_pSpace_locallyCompactSpace : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-unique-sequential-limits-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] ↦ (TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-radial» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (TopologyByExample.CompactHausdorff.frechetUrysohn_radial : TopologyByExample.RadialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] ↦ (TopologyByExample.FullyT4Space.countablyParacompactSpace : TopologyByExample.CountablyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] ↦ (TopologyByExample.FullyT4Space.paracompactSpace : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.fully-t4-t1-implies-fully-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] ↦ (TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space : TopologyByExample.FullyT4Space X ∧ T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.functionally-hausdorff-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] ↦ (inferInstance : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.gdelta-diagonal-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) ↦ (TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1 : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.go-space-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] ↦ (TopologyByExample.t2_of_go : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hemicompact-implies-sigma-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.hemi_sigma : SigmaCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] ↦ (TopologyByExample.completelyNormal_of_hereditaryCollectionwise : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-connected-implies-hyperconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] ↦ (TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace : PreirreducibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» :=
  fun (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) ↦ (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hereditarily-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] ↦ (TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-countable-homeo-implies-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] ↦ (TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable : Countable X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-has-cut-point-implies-cut-point-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCutPoint X] ↦ (TopologyByExample.HasCutPoint.cutPointSpace : TopologyByExample.CutPointSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.homogeneous-implies-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.homogeneous_openOrbits : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] ↦ (inferInstance : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hyperconnected-isolated-point-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] ↦ (TopologyByExample.SpecializationContractions.hyperconnected_isolated_contractible : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-connected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.IndiscreteTopology.preconnectedSpace : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-partition-topology» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (TopologyByExample.PartitionTopologySpace.of_indiscrete : TopologyByExample.PartitionTopologySpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-implies-ultraconnected» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] ↦ (inferInstance : TopologyByExample.UltraconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.indiscrete-t0-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] ↦ (subsingleton_iff_indiscreteTopology.2 inferInstance : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.infinite-implies-at-least-four-points» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬(Finite X)) ↦ (TopologyByExample.SmallCardinalities.four_of_not_finite h1 : 4 ≤ Cardinal.mk X)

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
private abbrev «conditional_rule.k-omega-3-space-implies-k3-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) ↦ (TopologyByExample.CompactTests.omega_three h1 : TopologyByExample.CompactTests.KThree X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-anticompact-t1-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] ↦ (TopologyByExample.CompactTests.anticompact_discrete : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] ↦ (TopologyByExample.CompactTests.one_hemi_omega : TopologyByExample.CompactTests.KOmega false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k1-space-submetrizable-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.CompactTests.one_submetric_seq : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-space-implies-k1-space» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyGeneratedSpace X] ↦ (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k2-space-weak-hausdorff-implies-cgwh» :=
  fun (X : Type _) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] ↦ (TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.k3-space-implies-k2-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] ↦ (TopologyByExample.CompactTests.three_two : CompactlyGeneratedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-implies-unique-sequential-limits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-space-implies-weak-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] ↦ (TopologyByExample.weakHausdorff_of_kc : TopologyByExample.WeakHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.kc-square-implies-kc» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSquare X] ↦ (TopologyByExample.kcSpace_of_kcSquare : TopologyByExample.KCSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lc-one-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) ↦ (TopologyByExample.LocalHomotopy.local_of_one h1 : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-countably-metacompact-implies-metacompact» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] ↦ (TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace : TopologyByExample.MetacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-countably-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] ↦ (TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.lindelof-implies-countable-extent» :=
  fun (X : Type _) [TopologicalSpace X] [LindelofSpace X] ↦ (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-implies-go-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace X)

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
private abbrev «conditional_rule.locally-arc-connected-implies-locally-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] ↦ (inferInstance : LocallyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] ↦ (TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-compact-well-filtered-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] ↦ (TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-implies-open-components» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.components_of_local : TopologyByExample.LocalHomotopy.OpenComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-contractible-implies-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.simple_of_local h1 : TopologyByExample.LocalHomotopy.LocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-embedded-arc-connected-implies-locally-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] ↦ (TopologyByExample.EmbeddedArcs.local_arc : TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-metrizable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] ↦ (TopologyByExample.LocallyMetrizableSpace.first_countable : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-implies-locally-euclidean» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) ↦ (TopologyByExample.LocalModels.Fixed.variable h1 : TopologyByExample.LocalModels.Variable false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-n-euclidean-t2-second-countable-implies-topological-manifold» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [T2Space X] [SecondCountableTopology X] ↦ (TopologyByExample.LocalModels.manifold h1 : TopologyByExample.LocalModels.Manifold false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) ↦ (TopologyByExample.LocalModels.real_fixed h1 : TopologyByExample.LocalModels.Fixed false X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-path-connected-implies-locally-connected» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] ↦ (inferInstance : LocallyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-path-connected-implies-open-path-components» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.paths_of_local : TopologyByExample.LocalHomotopy.OpenPathComponents (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] ↦ (inferInstance : WeaklyLocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-simply-connected-implies-lc-one» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) ↦ (TopologyByExample.LocalHomotopy.one_of_simple h1 : TopologyByExample.LocalHomotopy.LCOne (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-pseudometrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : TopologicalSpace.PseudoMetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-submetrizable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.noetherian-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] ↦ (inferInstance : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace : ¬(TopologyByExample.EulerCharacteristicZeroSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-implies-pseudonormal» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] ↦ (TopologyByExample.PseudonormalSpace.of_normal : TopologyByExample.PseudonormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-paracompact-implies-fully-t4» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] ↦ (TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace : TopologyByExample.FullyT4Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.not-subsingleton-implies-nondegenerate» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) ↦ (not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X› : Nontrivial X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.omega-bounded-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) ↦ (TopologyByExample.countablyCompactSpace_of_omegaBounded h1 : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (inferInstance : ((CompactSpace (OnePoint X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-countable-chain-condition» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.ccc_onePoint_iff : (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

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
private abbrev «conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.CompactOpenHomeoGroup X] ↦ (TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-first-countable-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.PSpace.discreteTopology : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-sequentially-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] ↦ (TopologyByExample.PSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-t1-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] ↦ (TopologyByExample.anticompactSpace_of_pSpace_of_t1Space : TopologyByExample.AnticompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.p-space-weakly-locally-compact-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] ↦ (TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-hyperconnected-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.compactSpace_of_paracompact_hyperconnected : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.paracompact-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [ParacompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyParacompactSpace X)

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
private abbrev «conditional_rule.perfectly-normal-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (TopologyByExample.r0Space_of_perfectlyNormalSpace : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-t1-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] ↦ (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-anticompact» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.Factors.Product.anti_iff : (TopologyByExample.AnticompactSpace (X × Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-anticompact.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AnticompactSpace X] [TopologyByExample.AnticompactSpace Y] ↦ (TopologyByExample.Factors.Product.anti : TopologyByExample.AnticompactSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-contractible» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.PolishSpaces.prod_contractible_iff : (ContractibleSpace (X × Y)) ↔ (ContractibleSpace X) ∧ (ContractibleSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-countably-metacompact-first-factor» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] ↦ (TopologyByExample.countablyMetacompactSpace_of_prod_left : ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-countably-paracompact-first-factor» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] ↦ (TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_left : ((TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-d-space» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.dSpace_prod_iff : (TopologyByExample.DSpace (X × Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-d-space.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.DSpace X] [TopologyByExample.DSpace Y] ↦ (inferInstance : TopologyByExample.DSpace (X × Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-pseudometrizable» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.pseudoMetrizable_prod_iff : (TopologicalSpace.PseudoMetrizableSpace (X × Y)) ↔ (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-pseudometrizable.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.PseudoMetrizableSpace X] [TopologicalSpace.PseudoMetrizableSpace Y] ↦ (inferInstance : TopologicalSpace.PseudoMetrizableSpace (X × Y))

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
private abbrev «conditional_rule.product-t-d» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.tdSpace_prod_iff : (TopologyByExample.TDSpace (X × Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y))
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-t-d.forward» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TDSpace X] [TopologyByExample.TDSpace Y] ↦ (inferInstance : TopologyByExample.TDSpace (X × Y))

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
private abbrev «conditional_rule.radial-implies-pseudoradial» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialSpace X] ↦ (TopologyByExample.RadialMore.pseudo_radial : TopologyByExample.RadialMore.Pseudo X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.real-tvs-topology-implies-contractible» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] ↦ (TopologyByExample.contractible_of_vector : ContractibleSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.realcompact-pseudocompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] ↦ (TopologyByExample.RealcompactSpace.compactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] ↦ (TopologyByExample.Networks.Aleph.intro h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-no-isolated-point-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) ↦ (TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2 : Subsingleton X)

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
private abbrev «conditional_rule.second-countable-implies-separable» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologicalSpace.SeparableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-implies-sigma-locally-finite-base» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] ↦ (inferInstance : TopologyByExample.SigmaLocallyFiniteBase X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3 : Cardinal.mk X = Cardinal.continuum)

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
private abbrev «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) ↦ (TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence h2 : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace : TopologyByExample.TotallyPathDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-discrete-scattered-implies-anticompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] ↦ (TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace : TopologyByExample.AnticompactSpace X)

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
private abbrev «conditional_rule.sigma-locally-finite-base-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] ↦ (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.simply-connected-implies-weakly-locally-simply-connected» :=
  fun (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] ↦ (TopologyByExample.LocalHomotopy.weak_of_simple : TopologyByExample.LocalHomotopy.WeakLocalSimple (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.slh-implies-open-orbits» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.slh_openOrbits : TopologyByExample.OpenOrbitsSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sober-hyperconnected-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] ↦ (TopologyByExample.SpecializationContractions.sober_hyperconnected_baire : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-choquet-implies-baire» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] ↦ (TopologyByExample.StronglyChoquetSpace.baire : BaireSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : PreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-pseudocompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-paracompact-implies-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] ↦ (TopologyByExample.paracompact_of_strong : ParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-implies-functionally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] ↦ (TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace : TopologyByExample.FunctionallyHausdorffSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.submetrizable-separable-implies-separable-compression» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-mismatch-not-homogeneous» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyCompact_locallyCompact hX h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_not_totallyDisconnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_totallyDisconnected_totallyDisconnected hX h2⟩ : ((LocallyCompactSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace Y)) ∧ ((LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace Y)) ∧ ((TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-partition-topology» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.PartitionTopologySpace Y] ↦ (TopologyByExample.PartitionTopologySpace.sum : TopologyByExample.PartitionTopologySpace (X ⊕ Y))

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
private abbrev «conditional_rule.t-d-scott-implies-alexandrov» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.ScottTopologySpace X] ↦ (TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott : AlexandrovDiscrete X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t0-regular-implies-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] ↦ (TopologyByExample.t25Space_of_t0Space_of_regularSpace : T25Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-t-d» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (TopologyByExample.tdSpace_of_t1Space : TopologyByExample.TDSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-t0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (inferInstance : T0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-limit-point-compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.countablyCompactSpace_of_limitPointCompact h2 : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-p-space-implies-countable-sets-closed» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] ↦ (TopologyByExample.countableSetsClosed_of_t1_pSpace : TopologyByExample.CountableSetsClosed X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-pseudonormal-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] ↦ (TopologyByExample.PseudonormalSpace.regular : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2 : TopologyByExample.TotallyPathDisconnectedSpace X)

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
private abbrev «conditional_rule.t2-implies-locally-hausdorff» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (TopologyByExample.LocallyHausdorffSpace.of_t2 : TopologyByExample.LocallyHausdorffSpace X)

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
private abbrev «conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology : Finite X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace : TopologyByExample.AbelianFundamentalGroupSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] ↦ (TopologyByExample.TotallyPathDisconnectedSpace.subsingleton : Subsingleton X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.totally-separated-implies-totally-disconnected» :=
  fun (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] ↦ (inferInstance : TotallyDisconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-implies-path-connected» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] ↦ (inferInstance : TopologyByExample.PathPreconnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultraconnected-metacompact-implies-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] ↦ (TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace : CompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultranormal-implies-normal» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] ↦ (TopologyByExample.normal_of_ultranormal : NormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.ultranormal-implies-strongly-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] ↦ (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.unique-sequential-limits-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] ↦ (TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.uniquely-homogeneous-implies-homogeneous» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] ↦ (TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous : TopologyByExample.HomogeneousSpace X)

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
private abbrev «conditional_rule.weakly-first-countable-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] ↦ (TopologyByExample.RadialMore.sequential : SequentialSpace X)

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
private abbrev «conditional_rule.weakly-locally-compact-t2-implies-cech-complete» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] ↦ (TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact : TopologyByExample.CechCompleteSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) ↦ (TopologyByExample.LocalHomotopy.semi_of_weak h1 : TopologyByExample.LocalHomotopy.SemiContractible (X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.well-based-countable-tightness-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] ↦ (TopologyByExample.RadialMore.tight : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.well-based-implies-radial» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] ↦ (TopologyByExample.RadialMore.radial : TopologyByExample.RadialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.well-filtered-core-compact-implies-locally-compact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] ↦ (TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact : LocallyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.zero-set-f-space-implies-f-space» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] ↦ (TopologyByExample.zeroSetF_fSpace : TopologyByExample.FSpace X)


private theorem propLogic0 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic1 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic2 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic3 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic4 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic5 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic6 (P1 P2 P3 P4 : Prop) : (P1) → (¬(P4)) → (P3) → ((P1) → (¬(P4)) → (P3) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic8 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic9 (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic10 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic11 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic12 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P2)) → (P3)) → (P2) := by
  classical
  tauto

private theorem propLogic13 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic14 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic15 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic16 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic17 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic18 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto

private theorem propLogic19 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic20 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic21 (P1 P2 P3 P4 : Prop) : (P4) → (¬(P2)) → (¬(P1)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic22 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic23 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic24 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (¬(P2)) → (¬(P3))) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic25 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic26 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P4)) := by
  classical
  tauto

private theorem propLogic27 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P3) → (P1) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic29 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic30 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic31 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto

private theorem propLogic32 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic33 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic34 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic35 (P1 P2 P3 P4 : Prop) : (P3) → (P2) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic36 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic37 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic38 (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P4)) → ((P3) → (P1) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic39 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic40 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P1)) → ((P3) → (¬(P2)) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic41 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic42 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic43 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto

private theorem propLogic44 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto

private theorem propLogic45 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic46 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (¬(P2)) → (P1)) → (P1) := by
  classical
  tauto

private theorem propLogic47 (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P1) → (P3) → (¬(P5)) → (¬(P4)) → ((P2) → (P1) → (P3) → (P6) → (¬(P5)) → (P4)) → (¬(P6)) := by
  classical
  tauto

private theorem propLogic48 (P1 P2 P3 P4 P5 P6 : Prop) : (P3) → (P2) → (P1) → (¬(P4)) → (¬(P5)) → ((P3) → (P2) → (P1) → (P6) → (¬(P4)) → (P5)) → (¬(P6)) := by
  classical
  tauto

private theorem propLogic49 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto

private theorem propLogic50 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (¬(P1)) → (P3)) → (P1) := by
  classical
  tauto

private theorem propLogic51 (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto

private theorem propLogic52 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic53 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto

private theorem propLogic54 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto

private theorem propLogic55 (P1 P2 P3 P4 P5 : Prop) : (P4) → (¬(P5)) → ((((P2) → (P1) → (P3)) ∧ ((P3) → (P1) → (P2)) ∧ ((P4) → (P1) → (P5)) ∧ ((P5) → (P1) → (P4)))) → (¬(P1)) := by
  classical
  tauto



private theorem fact0 : ContractibleSpace ℝ := TopologyByExample.PolishSpaces.realLine_contractible

private theorem fact1 : TopologyByExample.AcyclicSpace ℝ := by
  have h2 : (ContractibleSpace ℝ) → (TopologyByExample.AcyclicSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : ContractibleSpace ℝ := h1
    exact («conditional_rule.contractible-implies-acyclic» (X := X) : TopologyByExample.AcyclicSpace ℝ)
  have h1 : TopologyByExample.AcyclicSpace ℝ := propLogic0 (TopologyByExample.AcyclicSpace ℝ) (ContractibleSpace ℝ) fact0 h2
  exact h1

private theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure

private theorem fact3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace

private theorem fact4 : ¬(Subsingleton ℝ) := by
  have h5 : (Subsingleton ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : Subsingleton ℝ := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.compact.True» (X := X) : CompactSpace ℝ)
  have h4 : ¬(Subsingleton ℝ) := propLogic1 (CompactSpace ℝ) (Subsingleton ℝ) fact3 h5
  exact h4

private theorem fact5 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) := by
  have h6 : (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) → (TopologyByExample.HomeomorphismFixedPointProperty ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty ℝ := h2
    exact («conditional_rule.admits-group-hfpp-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) (TopologyByExample.HomeomorphismFixedPointProperty ℝ) (Subsingleton ℝ) fact2 fact4 h6
  exact h3

private theorem fact6 : CompletelyRegularSpace ℝ := by
  have h11 : (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) → (CompletelyRegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace ℝ)
  have h10 : CompletelyRegularSpace ℝ := propLogic3 (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) (CompletelyRegularSpace ℝ) fact2 h11
  exact h10

private theorem fact7 : RegularSpace ℝ := by
  have h12 : (CompletelyRegularSpace ℝ) → (RegularSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CompletelyRegularSpace ℝ := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace ℝ)
  have h9 : RegularSpace ℝ := propLogic3 (CompletelyRegularSpace ℝ) (RegularSpace ℝ) fact6 h12
  exact h9

private theorem fact8 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace

private theorem fact9 : T2Space ℝ := by
  have h14 : (TopologyByExample.CWComplexSpace ℝ) → (T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space ℝ)
  have h13 : T2Space ℝ := propLogic3 (TopologyByExample.CWComplexSpace ℝ) (T2Space ℝ) fact8 h14
  exact h13

private theorem fact10 : RegularSpace ℝ ∧ T2Space ℝ := by
  have h15 : (RegularSpace ℝ) → (T2Space ℝ) → (RegularSpace ℝ ∧ T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : RegularSpace ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.conditions-imply-regular-hausdorff» (X := X) : RegularSpace ℝ ∧ T2Space ℝ)
  have h8 : RegularSpace ℝ ∧ T2Space ℝ := propLogic4 (RegularSpace ℝ) (RegularSpace ℝ ∧ T2Space ℝ) (T2Space ℝ) fact7 fact9 h15
  exact h8

private theorem fact11 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine

private theorem fact12 : SecondCountableTopology ℝ := by
  have h19 : (TopologyByExample.EmbeddableInRealLine ℝ) → (SecondCountableTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-second-countable» (X := X) : SecondCountableTopology ℝ)
  have h18 : SecondCountableTopology ℝ := propLogic3 (TopologyByExample.EmbeddableInRealLine ℝ) (SecondCountableTopology ℝ) fact11 h19
  exact h18

private theorem fact13 : TopologyByExample.SigmaLocallyFiniteBase ℝ := by
  have h20 : (SecondCountableTopology ℝ) → (TopologyByExample.SigmaLocallyFiniteBase ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SecondCountableTopology ℝ := h1
    exact («conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase ℝ)
  have h17 : TopologyByExample.SigmaLocallyFiniteBase ℝ := propLogic3 (SecondCountableTopology ℝ) (TopologyByExample.SigmaLocallyFiniteBase ℝ) fact12 h20
  exact h17

private theorem fact14 : TopologyByExample.SigmaLocallyFiniteKNetwork ℝ := by
  have h21 : (TopologyByExample.SigmaLocallyFiniteBase ℝ) → (TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase ℝ := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := X) : TopologyByExample.SigmaLocallyFiniteKNetwork ℝ)
  have h16 : TopologyByExample.SigmaLocallyFiniteKNetwork ℝ := propLogic3 (TopologyByExample.SigmaLocallyFiniteBase ℝ) (TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) fact13 h21
  exact h16

private theorem fact15 : (RegularSpace ℝ ∧ T2Space ℝ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℝ := by
  have h22 : (RegularSpace ℝ ∧ T2Space ℝ) → (TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) → ((RegularSpace ℝ ∧ T2Space ℝ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.SigmaLocallyFiniteKNetwork ℝ := h2
    exact («conditional_rule.regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space» (X := X) (h1 := h1) : (RegularSpace ℝ ∧ T2Space ℝ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℝ)
  have h7 : (RegularSpace ℝ ∧ T2Space ℝ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℝ := propLogic5 ((RegularSpace ℝ ∧ T2Space ℝ) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) (RegularSpace ℝ ∧ T2Space ℝ) (TopologyByExample.SigmaLocallyFiniteKNetwork ℝ) fact10 fact14 h22
  exact h7

private theorem fact16 : TopologyByExample.LocalHomotopy.WeakContractible (ℝ) := by
  have h24 : (ContractibleSpace ℝ) → (TopologyByExample.LocalHomotopy.WeakContractible (ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : ContractibleSpace ℝ := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (ℝ))
  have h23 : TopologyByExample.LocalHomotopy.WeakContractible (ℝ) := propLogic3 (ContractibleSpace ℝ) (TopologyByExample.LocalHomotopy.WeakContractible (ℝ)) fact0 h24
  exact h23

private theorem fact17 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable

private theorem fact18 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h27 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h26 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact17 h27
    exact h26

private theorem fact19 : CompletelyNormalSpace ℝ ∧ T2Space ℝ := by
  have h28 : (CompletelyNormalSpace ℝ) → (T2Space ℝ) → (CompletelyNormalSpace ℝ ∧ T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : CompletelyNormalSpace ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.conditions-imply-completely-normal-hausdorff» (X := X) : CompletelyNormalSpace ℝ ∧ T2Space ℝ)
  have h25 : CompletelyNormalSpace ℝ ∧ T2Space ℝ := propLogic4 (CompletelyNormalSpace ℝ) (CompletelyNormalSpace ℝ ∧ T2Space ℝ) (T2Space ℝ) fact18 fact9 h28
  exact h25

private theorem fact20 : TopologyByExample.BihomogeneousSpace ℝ := by
  have h32 : (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) → (TopologyByExample.BihomogeneousSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace ℝ)
  have h31 : TopologyByExample.BihomogeneousSpace ℝ := propLogic3 (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) (TopologyByExample.BihomogeneousSpace ℝ) fact2 h32
  exact h31

private theorem fact21 : TopologyByExample.HomogeneousSpace ℝ := by
  have h33 : (TopologyByExample.BihomogeneousSpace ℝ) → (TopologyByExample.HomogeneousSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.BihomogeneousSpace ℝ := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace ℝ)
  have h30 : TopologyByExample.HomogeneousSpace ℝ := propLogic3 (TopologyByExample.BihomogeneousSpace ℝ) (TopologyByExample.HomogeneousSpace ℝ) fact20 h33
  exact h30

private theorem fact22 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace

private theorem fact23 : PreconnectedSpace ℝ := by
  have h36 : (TopologyByExample.PathPreconnectedSpace ℝ) → (PreconnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace ℝ := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace ℝ)
  have h35 : PreconnectedSpace ℝ := propLogic0 (PreconnectedSpace ℝ) (TopologyByExample.PathPreconnectedSpace ℝ) fact22 h36
  exact h35

private theorem fact24 : TopologyByExample.HasCutPoint ℝ := by
  first
  | infer_instance
  |
    have h37 : (PreconnectedSpace ℝ) → (¬(Subsingleton ℝ)) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (TopologyByExample.HasCutPoint ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1 h2 h3
      let : PreconnectedSpace ℝ := h1
      first
      | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := h3) : TopologyByExample.HasCutPoint ℝ)
      | exact («conditional_rule.connected-linearly-orderable-has-cut-point» (X := X) (h2 := h2) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologyByExample.HasCutPoint ℝ)
    have h34 : TopologyByExample.HasCutPoint ℝ := propLogic6 (PreconnectedSpace ℝ) (TopologyByExample.HasCutPoint ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (Subsingleton ℝ) fact23 fact4 fact17 h37
    exact h34

private theorem fact25 : TopologyByExample.CutPointSpace ℝ := by
  have h38 : (TopologyByExample.HomogeneousSpace ℝ) → (TopologyByExample.HasCutPoint ℝ) → (TopologyByExample.CutPointSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace ℝ := h1
    let : TopologyByExample.HasCutPoint ℝ := h2
    exact («conditional_rule.homogeneous-has-cut-point-implies-cut-point-space» (X := X) : TopologyByExample.CutPointSpace ℝ)
  have h29 : TopologyByExample.CutPointSpace ℝ := propLogic7 (TopologyByExample.CutPointSpace ℝ) (TopologyByExample.HasCutPoint ℝ) (TopologyByExample.HomogeneousSpace ℝ) fact21 fact24 h38
  exact h29

private theorem fact26 : TopologyByExample.RealcompactSpace ℝ := inferInstance

private theorem fact27 : ¬(TopologyByExample.PseudocompactSpace ℝ) := by
  have h40 : (TopologyByExample.RealcompactSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.RealcompactSpace ℝ := h1
    let : TopologyByExample.PseudocompactSpace ℝ := h2
    exact («conditional_rule.realcompact-pseudocompact-implies-compact» (X := X) : CompactSpace ℝ)
  have h39 : ¬(TopologyByExample.PseudocompactSpace ℝ) := propLogic8 (CompactSpace ℝ) (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.RealcompactSpace ℝ) fact26 fact3 h40
  exact h39

private theorem fact28 : Nontrivial ℝ := by
  have h42 : (¬(Subsingleton ℝ)) → (Nontrivial ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.not-subsingleton-implies-nondegenerate» (X := X) (h1 := h1) : Nontrivial ℝ)
  have h41 : Nontrivial ℝ := propLogic9 (Nontrivial ℝ) (Subsingleton ℝ) fact4 h42
  exact h41

private theorem fact29 : ¬(IndiscreteTopology ℝ) := by
  have h46 : (IndiscreteTopology ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : IndiscreteTopology ℝ := h1
    exact («conditional_rule.indiscrete-implies-compact» (X := X) : CompactSpace ℝ)
  have h45 : ¬(IndiscreteTopology ℝ) := propLogic1 (CompactSpace ℝ) (IndiscreteTopology ℝ) fact3 h46
  exact h45

private theorem fact30 : ¬(ZeroDimensionalSpace ℝ) := by
  have h47 : (PreconnectedSpace ℝ) → (ZeroDimensionalSpace ℝ) → (IndiscreteTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : PreconnectedSpace ℝ := h1
    let : ZeroDimensionalSpace ℝ := h2
    exact («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := X) : IndiscreteTopology ℝ)
  have h44 : ¬(ZeroDimensionalSpace ℝ) := propLogic10 (PreconnectedSpace ℝ) (IndiscreteTopology ℝ) (ZeroDimensionalSpace ℝ) fact23 fact29 h47
  exact h44

private theorem fact31 : ¬(TopologyByExample.StronglyZeroDimensionalSpace ℝ) := by
  have h48 : (CompletelyRegularSpace ℝ) → (TopologyByExample.StronglyZeroDimensionalSpace ℝ) → (ZeroDimensionalSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : CompletelyRegularSpace ℝ := h1
    let : TopologyByExample.StronglyZeroDimensionalSpace ℝ := h2
    exact («conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace ℝ)
  have h43 : ¬(TopologyByExample.StronglyZeroDimensionalSpace ℝ) := propLogic2 (CompletelyRegularSpace ℝ) (TopologyByExample.StronglyZeroDimensionalSpace ℝ) (ZeroDimensionalSpace ℝ) fact6 fact30 h48
  exact h43

private theorem fact32 : NormalSpace ℝ := by
  have h52 : (CompletelyNormalSpace ℝ) → (NormalSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CompletelyNormalSpace ℝ := h1
    exact («conditional_rule.completely-normal-implies-normal» (X := X) : NormalSpace ℝ)
  have h51 : NormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (NormalSpace ℝ) fact18 h52
  exact h51

private theorem fact33 : ParacompactSpace ℝ := by
  have h54 : (TopologyByExample.CWComplexSpace ℝ) → (ParacompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-paracompact» (X := X) : ParacompactSpace ℝ)
  have h53 : ParacompactSpace ℝ := propLogic3 (TopologyByExample.CWComplexSpace ℝ) (ParacompactSpace ℝ) fact8 h54
  exact h53

private theorem fact34 : TopologyByExample.FullyT4Space ℝ := by
  have h55 : (NormalSpace ℝ) → (ParacompactSpace ℝ) → (TopologyByExample.FullyT4Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : NormalSpace ℝ := h1
    let : ParacompactSpace ℝ := h2
    exact («conditional_rule.normal-paracompact-implies-fully-t4» (X := X) : TopologyByExample.FullyT4Space ℝ)
  have h50 : TopologyByExample.FullyT4Space ℝ := propLogic5 (TopologyByExample.FullyT4Space ℝ) (NormalSpace ℝ) (ParacompactSpace ℝ) fact32 fact33 h55
  exact h50

private theorem fact35 : T1Space ℝ := by
  have h57 : (T2Space ℝ) → (T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space ℝ)
  have h56 : T1Space ℝ := propLogic0 (T1Space ℝ) (T2Space ℝ) fact9 h57
  exact h56

private theorem fact36 : TopologyByExample.FullyT4Space ℝ ∧ T1Space ℝ := by
  have h58 : (TopologyByExample.FullyT4Space ℝ) → (T1Space ℝ) → (TopologyByExample.FullyT4Space ℝ ∧ T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.FullyT4Space ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.fully-t4-t1-implies-fully-normal» (X := X) : TopologyByExample.FullyT4Space ℝ ∧ T1Space ℝ)
  have h49 : TopologyByExample.FullyT4Space ℝ ∧ T1Space ℝ := propLogic5 (TopologyByExample.FullyT4Space ℝ ∧ T1Space ℝ) (TopologyByExample.FullyT4Space ℝ) (T1Space ℝ) fact34 fact35 h58
  exact h49

private theorem fact37 : PerfectlyNormalSpace ℝ := by
  have h60 : (TopologyByExample.CWComplexSpace ℝ) → (PerfectlyNormalSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace ℝ)
  have h59 : PerfectlyNormalSpace ℝ := propLogic3 (TopologyByExample.CWComplexSpace ℝ) (PerfectlyNormalSpace ℝ) fact8 h60
  exact h59

private theorem fact38 : TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ) := by
  have h63 : (ContractibleSpace ℝ) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : ContractibleSpace ℝ := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ))
  have h62 : TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ) := propLogic3 (ContractibleSpace ℝ) (TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ)) fact0 h63
  exact h62

private theorem fact39 : TopologyByExample.LocalHomotopy.SemiContractible (ℝ) := by
  have h64 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ)) → (TopologyByExample.LocalHomotopy.SemiContractible (ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (ℝ))
  have h61 : TopologyByExample.LocalHomotopy.SemiContractible (ℝ) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible (ℝ)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (ℝ)) fact38 h64
  exact h61

private theorem fact40 : TopologyByExample.EuclideanEmbeddable ℝ := by
  have h66 : (TopologyByExample.EmbeddableInRealLine ℝ) → (TopologyByExample.EuclideanEmbeddable ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-implies-embeddable-in-euclidean-space» (X := X) : TopologyByExample.EuclideanEmbeddable ℝ)
  have h65 : TopologyByExample.EuclideanEmbeddable ℝ := propLogic0 (TopologyByExample.EuclideanEmbeddable ℝ) (TopologyByExample.EmbeddableInRealLine ℝ) fact11 h66
  exact h65

private theorem fact41 : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line

private theorem fact42 : TopologyByExample.LocalModels.Fixed false ℝ := by
  have h69 : (TopologyByExample.LocalModels.Charts ℝ ℝ) → (TopologyByExample.LocalModels.Fixed false ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false ℝ)
  have h68 : TopologyByExample.LocalModels.Fixed false ℝ := propLogic0 (TopologyByExample.LocalModels.Fixed false ℝ) (TopologyByExample.LocalModels.Charts ℝ ℝ) fact41 h69
  exact h68

private theorem fact43 : TopologyByExample.LocalModels.Variable false ℝ := by
  have h70 : (TopologyByExample.LocalModels.Fixed false ℝ) → (TopologyByExample.LocalModels.Variable false ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.locally-n-euclidean-implies-locally-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Variable false ℝ)
  have h67 : TopologyByExample.LocalModels.Variable false ℝ := propLogic0 (TopologyByExample.LocalModels.Variable false ℝ) (TopologyByExample.LocalModels.Fixed false ℝ) fact42 h70
  exact h67

private theorem fact44 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform

private theorem fact45 : ¬(TotallyDisconnectedSpace ℝ) := by
  have h73 : (TotallyDisconnectedSpace ℝ) → (TopologyByExample.PunctiformSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TotallyDisconnectedSpace ℝ := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace ℝ)
  have h72 : ¬(TotallyDisconnectedSpace ℝ) := propLogic1 (TopologyByExample.PunctiformSpace ℝ) (TotallyDisconnectedSpace ℝ) fact44 h73
  exact h72

private theorem fact46 : ¬(TotallySeparatedSpace ℝ) := by
  have h74 : (TotallySeparatedSpace ℝ) → (TotallyDisconnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TotallySeparatedSpace ℝ := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace ℝ)
  have h71 : ¬(TotallySeparatedSpace ℝ) := propLogic1 (TotallyDisconnectedSpace ℝ) (TotallySeparatedSpace ℝ) fact45 h74
  exact h71

private theorem fact47 : ¬(TopologyByExample.UltranormalSpace ℝ) := by
  have h76 : (TopologyByExample.UltranormalSpace ℝ) → (TopologyByExample.StronglyZeroDimensionalSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.UltranormalSpace ℝ := h1
    exact («conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X := X) : TopologyByExample.StronglyZeroDimensionalSpace ℝ)
  have h75 : ¬(TopologyByExample.UltranormalSpace ℝ) := propLogic1 (TopologyByExample.StronglyZeroDimensionalSpace ℝ) (TopologyByExample.UltranormalSpace ℝ) fact31 h76
  exact h75

private theorem fact48 : TopologyByExample.RealVectorTopologySpace ℝ := TopologyByExample.vectorTopology

private theorem fact49 : TopologyByExample.GeneralizedOrderedSpace ℝ := by
  first
  | infer_instance
  |
    have h78 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace ℝ)
    have h77 : TopologyByExample.GeneralizedOrderedSpace ℝ := propLogic0 (TopologyByExample.GeneralizedOrderedSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact17 h78
    exact h77

private theorem fact50 : SequentialSpace ℝ := by
  have h83 : (TopologyByExample.CWComplexSpace ℝ) → (SequentialSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.CWComplexSpace ℝ := h1
    exact («conditional_rule.cw-complex-implies-sequential» (X := X) : SequentialSpace ℝ)
  have h82 : SequentialSpace ℝ := propLogic3 (TopologyByExample.CWComplexSpace ℝ) (SequentialSpace ℝ) fact8 h83
  exact h82

private theorem fact51 : CompactlyGeneratedSpace ℝ := by
  have h84 : (SequentialSpace ℝ) → (CompactlyGeneratedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SequentialSpace ℝ := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace ℝ)
  have h81 : CompactlyGeneratedSpace ℝ := propLogic0 (CompactlyGeneratedSpace ℝ) (SequentialSpace ℝ) fact50 h84
  exact h81

private theorem fact52 : CompactlyCoherentSpace ℝ := by
  have h85 : (CompactlyGeneratedSpace ℝ) → (CompactlyCoherentSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CompactlyGeneratedSpace ℝ := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace ℝ)
  have h80 : CompactlyCoherentSpace ℝ := propLogic0 (CompactlyCoherentSpace ℝ) (CompactlyGeneratedSpace ℝ) fact51 h85
  exact h80

private theorem fact53 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact

private theorem fact54 : WeaklyLocallyCompactSpace ℝ := by
  have h88 : (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) → (WeaklyLocallyCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace ℝ)
  have h87 : WeaklyLocallyCompactSpace ℝ := propLogic3 (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) (WeaklyLocallyCompactSpace ℝ) fact53 h88
  exact h87

private theorem fact55 : SigmaCompactSpace ℝ := by
  have h90 : (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) → (SigmaCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace ℝ)
  have h89 : SigmaCompactSpace ℝ := propLogic0 (SigmaCompactSpace ℝ) (SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ) fact53 h90
  exact h89

private theorem fact56 : TopologyByExample.CompactTests.Hemicompact ℝ := by
  have h91 : (WeaklyLocallyCompactSpace ℝ) → (SigmaCompactSpace ℝ) → (TopologyByExample.CompactTests.Hemicompact ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : WeaklyLocallyCompactSpace ℝ := h1
    let : SigmaCompactSpace ℝ := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact ℝ)
  have h86 : TopologyByExample.CompactTests.Hemicompact ℝ := propLogic7 (TopologyByExample.CompactTests.Hemicompact ℝ) (SigmaCompactSpace ℝ) (WeaklyLocallyCompactSpace ℝ) fact54 fact55 h91
  exact h86

private theorem fact57 : TopologyByExample.CompactTests.KOmega false ℝ := by
  have h92 : (CompactlyCoherentSpace ℝ) → (TopologyByExample.CompactTests.Hemicompact ℝ) → (TopologyByExample.CompactTests.KOmega false ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : CompactlyCoherentSpace ℝ := h1
    let : TopologyByExample.CompactTests.Hemicompact ℝ := h2
    exact («conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false ℝ)
  have h79 : TopologyByExample.CompactTests.KOmega false ℝ := propLogic11 (TopologyByExample.CompactTests.Hemicompact ℝ) (TopologyByExample.CompactTests.KOmega false ℝ) (CompactlyCoherentSpace ℝ) fact52 fact56 h92
  exact h79

private theorem fact58 : PerfectlyNormalSpace ℝ ∧ T1Space ℝ := by
  have h94 : (PerfectlyNormalSpace ℝ) → (T1Space ℝ) → (PerfectlyNormalSpace ℝ ∧ T1Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : PerfectlyNormalSpace ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.conditions-imply-perfectly-normal-t1» (X := X) : PerfectlyNormalSpace ℝ ∧ T1Space ℝ)
  have h93 : PerfectlyNormalSpace ℝ ∧ T1Space ℝ := propLogic4 (PerfectlyNormalSpace ℝ) (PerfectlyNormalSpace ℝ ∧ T1Space ℝ) (T1Space ℝ) fact37 fact35 h94
  exact h93

private theorem fact59 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace

private theorem fact60 : TopologicalSpace.MetrizableSpace ℝ := by
  have h97 : (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) → (TopologicalSpace.MetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := h1
    exact («conditional_rule.completely-metrizable-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace ℝ)
  have h96 : TopologicalSpace.MetrizableSpace ℝ := propLogic3 (TopologicalSpace.IsCompletelyMetrizableSpace ℝ) (TopologicalSpace.MetrizableSpace ℝ) fact59 h97
  exact h96

private theorem fact61 : TopologicalSpace.PseudoMetrizableSpace ℝ := by
  have h98 : (TopologicalSpace.MetrizableSpace ℝ) → (TopologicalSpace.PseudoMetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℝ := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace ℝ)
  have h95 : TopologicalSpace.PseudoMetrizableSpace ℝ := propLogic3 (TopologicalSpace.MetrizableSpace ℝ) (TopologicalSpace.PseudoMetrizableSpace ℝ) fact60 h98
  exact h95

private theorem fact62 : TopologyByExample.InjectivelyPathConnectedSpace ℝ := TopologyByExample.injectivelyPathConnectedSpace_of_real_vector_space

private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence ℝ := by
  have h100 : (TopologyByExample.InjectivelyPathConnectedSpace ℝ) → (¬(TopologyByExample.HasNontrivialConvergentSequence ℝ)) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace ℝ := h1
    exact («conditional_rule.arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton ℝ)
  have h99 : TopologyByExample.HasNontrivialConvergentSequence ℝ := propLogic12 (TopologyByExample.InjectivelyPathConnectedSpace ℝ) (TopologyByExample.HasNontrivialConvergentSequence ℝ) (Subsingleton ℝ) fact62 fact4 h100
  exact h99

private theorem fact64 : HereditarilyLindelofSpace ℝ := by
  have h103 : (SecondCountableTopology ℝ) → (HereditarilyLindelofSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SecondCountableTopology ℝ := h1
    exact («conditional_rule.second-countable-implies-hereditarily-lindelof» (X := X) : HereditarilyLindelofSpace ℝ)
  have h102 : HereditarilyLindelofSpace ℝ := propLogic0 (HereditarilyLindelofSpace ℝ) (SecondCountableTopology ℝ) fact12 h103
  exact h102

private theorem fact65 : CompletelyRegularSpace ℝ ∧ T2Space ℝ := by
  have h105 : (CompletelyRegularSpace ℝ) → (T2Space ℝ) → (CompletelyRegularSpace ℝ ∧ T2Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : CompletelyRegularSpace ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.conditions-imply-tychonoff» (X := X) : CompletelyRegularSpace ℝ ∧ T2Space ℝ)
  have h104 : CompletelyRegularSpace ℝ ∧ T2Space ℝ := propLogic13 (CompletelyRegularSpace ℝ) (T2Space ℝ) (CompletelyRegularSpace ℝ ∧ T2Space ℝ) fact6 fact9 h105
  exact h104

private theorem fact66 : TopologyByExample.HereditarilyRealcompactSpace ℝ := by
  have h106 : (HereditarilyLindelofSpace ℝ) → (CompletelyRegularSpace ℝ ∧ T2Space ℝ) → (TopologyByExample.HereditarilyRealcompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : HereditarilyLindelofSpace ℝ := h1
    exact («conditional_rule.hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyRealcompactSpace ℝ)
  have h101 : TopologyByExample.HereditarilyRealcompactSpace ℝ := propLogic4 (HereditarilyLindelofSpace ℝ) (TopologyByExample.HereditarilyRealcompactSpace ℝ) (CompletelyRegularSpace ℝ ∧ T2Space ℝ) fact64 fact65 h106
  exact h101

private theorem fact67 : TopologyByExample.CompactTests.KOneHausdorff ℝ := by
  have h109 : (T2Space ℝ) → (TopologyByExample.CompactTests.KOneHausdorff ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff ℝ)
  have h108 : TopologyByExample.CompactTests.KOneHausdorff ℝ := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff ℝ) (T2Space ℝ) fact9 h109
  exact h108

private theorem fact68 : TopologyByExample.CompactTests.KOmega true ℝ := by
  have h110 : (TopologyByExample.CompactTests.KOmega false ℝ) → (TopologyByExample.CompactTests.KOneHausdorff ℝ) → (TopologyByExample.CompactTests.KOmega true ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff ℝ := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true ℝ)
  have h107 : TopologyByExample.CompactTests.KOmega true ℝ := propLogic4 (TopologyByExample.CompactTests.KOmega false ℝ) (TopologyByExample.CompactTests.KOmega true ℝ) (TopologyByExample.CompactTests.KOneHausdorff ℝ) fact57 fact67 h110
  exact h107

private theorem fact69 : SimplyConnectedSpace ℝ := by
  have h112 : (ContractibleSpace ℝ) → (SimplyConnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : ContractibleSpace ℝ := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace ℝ)
  have h111 : SimplyConnectedSpace ℝ := propLogic3 (ContractibleSpace ℝ) (SimplyConnectedSpace ℝ) fact0 h112
  exact h111

private theorem fact70 : ¬(CountablyCompactSpace ℝ) := by
  have h115 : (CountablyCompactSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : CountablyCompactSpace ℝ := h1
    exact («conditional_rule.countably-compact-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace ℝ)
  have h114 : ¬(CountablyCompactSpace ℝ) := propLogic14 (CountablyCompactSpace ℝ) (TopologyByExample.PseudocompactSpace ℝ) fact27 h115
  exact h114

private theorem fact71 : ¬(∀ s : Set ℝ, s.Countable → IsCompact (closure s)) := by
  have h116 : (∀ s : Set ℝ, s.Countable → IsCompact (closure s)) → (CountablyCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.omega-bounded-implies-countably-compact» (X := X) (h1 := h1) : CountablyCompactSpace ℝ)
  have h113 : ¬(∀ s : Set ℝ, s.Countable → IsCompact (closure s)) := propLogic1 (CountablyCompactSpace ℝ) (∀ s : Set ℝ, s.Countable → IsCompact (closure s)) fact70 h116
  exact h113

private theorem fact72 : TopologyByExample.KCSpace ℝ := by
  have h118 : (T2Space ℝ) → (TopologyByExample.KCSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace ℝ)
  have h117 : TopologyByExample.KCSpace ℝ := propLogic0 (TopologyByExample.KCSpace ℝ) (T2Space ℝ) fact9 h118
  exact h117

private theorem fact73 : TopologyByExample.LocallyHausdorffSpace ℝ := by
  have h120 : (T2Space ℝ) → (TopologyByExample.LocallyHausdorffSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T2Space ℝ := h1
    exact («conditional_rule.t2-implies-locally-hausdorff» (X := X) : TopologyByExample.LocallyHausdorffSpace ℝ)
  have h119 : TopologyByExample.LocallyHausdorffSpace ℝ := propLogic0 (TopologyByExample.LocallyHausdorffSpace ℝ) (T2Space ℝ) fact9 h120
  exact h119

private theorem fact74 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous

private theorem fact75 : TopologyByExample.LocallyOrderableSpace ℝ := by
  first
  | infer_instance
  |
    have h122 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace ℝ)
    have h121 : TopologyByExample.LocallyOrderableSpace ℝ := propLogic3 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace ℝ) fact17 h122
    exact h121

private theorem fact76 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace

private theorem fact77 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh

private theorem fact78 : TopologyByExample.OpenOrbitsSpace ℝ := by
  have h124 : (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) → (TopologyByExample.OpenOrbitsSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace ℝ)
  have h123 : TopologyByExample.OpenOrbitsSpace ℝ := propLogic0 (TopologyByExample.OpenOrbitsSpace ℝ) (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) fact77 h124
  exact h123

private theorem fact79 : R0Space ℝ := by
  have h126 : (PerfectlyNormalSpace ℝ) → (R0Space ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : PerfectlyNormalSpace ℝ := h1
    exact («conditional_rule.perfectly-normal-implies-r0» (X := X) : R0Space ℝ)
  have h125 : R0Space ℝ := propLogic3 (PerfectlyNormalSpace ℝ) (R0Space ℝ) fact37 h126
  exact h125

private theorem fact80 : TopologyByExample.RationallyAcyclicSpace ℝ := by
  have h128 : (ContractibleSpace ℝ) → (TopologyByExample.RationallyAcyclicSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : ContractibleSpace ℝ := h1
    exact («conditional_rule.contractible-implies-rationally-acyclic» (X := X) : TopologyByExample.RationallyAcyclicSpace ℝ)
  have h127 : TopologyByExample.RationallyAcyclicSpace ℝ := propLogic3 (ContractibleSpace ℝ) (TopologyByExample.RationallyAcyclicSpace ℝ) fact0 h128
  exact h127

private theorem fact81 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) := by
  have h130 : (TopologyByExample.StronglyConnectedSpace ℝ) → (TopologyByExample.PseudocompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.StronglyConnectedSpace ℝ := h1
    exact («conditional_rule.strongly-connected-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace ℝ)
  have h129 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) := propLogic1 (TopologyByExample.PseudocompactSpace ℝ) (TopologyByExample.StronglyConnectedSpace ℝ) fact27 h130
  exact h129

private theorem fact82 : TopologyByExample.RadialMore.SigmaConnected ℝ := by
  have h132 : (TopologyByExample.PathPreconnectedSpace ℝ) → (TopologyByExample.RadialMore.SigmaConnected ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace ℝ := h1
    exact («conditional_rule.path-connected-implies-sigma-connected» (X := X) : TopologyByExample.RadialMore.SigmaConnected ℝ)
  have h131 : TopologyByExample.RadialMore.SigmaConnected ℝ := propLogic3 (TopologyByExample.PathPreconnectedSpace ℝ) (TopologyByExample.RadialMore.SigmaConnected ℝ) fact22 h132
  exact h131

private theorem fact83 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion

private theorem fact84 : TopologyByExample.SubmetrizableSpace ℝ := by
  have h135 : (TopologicalSpace.MetrizableSpace ℝ) → (TopologyByExample.SubmetrizableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace ℝ := h1
    exact («conditional_rule.metrizable-implies-submetrizable» (X := X) : TopologyByExample.SubmetrizableSpace ℝ)
  have h134 : TopologyByExample.SubmetrizableSpace ℝ := propLogic3 (TopologicalSpace.MetrizableSpace ℝ) (TopologyByExample.SubmetrizableSpace ℝ) fact60 h135
  exact h134

private theorem fact85 : TopologicalSpace.SeparableSpace ℝ := by
  have h137 : (SecondCountableTopology ℝ) → (TopologicalSpace.SeparableSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SecondCountableTopology ℝ := h1
    exact («conditional_rule.second-countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace ℝ)
  have h136 : TopologicalSpace.SeparableSpace ℝ := propLogic3 (SecondCountableTopology ℝ) (TopologicalSpace.SeparableSpace ℝ) fact12 h137
  exact h136

private theorem fact86 : TopologyByExample.SeparableCompression ℝ := by
  have h138 : (TopologyByExample.SubmetrizableSpace ℝ) → (TopologicalSpace.SeparableSpace ℝ) → (TopologyByExample.SeparableCompression ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.SubmetrizableSpace ℝ := h1
    let : TopologicalSpace.SeparableSpace ℝ := h2
    exact («conditional_rule.submetrizable-separable-implies-separable-compression» (X := X) : TopologyByExample.SeparableCompression ℝ)
  have h133 : TopologyByExample.SeparableCompression ℝ := propLogic11 (TopologicalSpace.SeparableSpace ℝ) (TopologyByExample.SeparableCompression ℝ) (TopologyByExample.SubmetrizableSpace ℝ) fact84 fact85 h138
  exact h133

private theorem fact87 : ¬(TopologyByExample.FSpace ℝ) := by
  have h141 : (TopologyByExample.FSpace ℝ) → (CompletelyRegularSpace ℝ) → (T2Space ℝ) → (¬(TopologyByExample.HasNontrivialConvergentSequence ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2 h3
    let : TopologyByExample.FSpace ℝ := h1
    let : CompletelyRegularSpace ℝ := h2
    let : T2Space ℝ := h3
    exact («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence ℝ))
  have h140 : ¬(TopologyByExample.FSpace ℝ) := propLogic15 (CompletelyRegularSpace ℝ) (TopologyByExample.FSpace ℝ) (TopologyByExample.HasNontrivialConvergentSequence ℝ) (T2Space ℝ) fact6 fact9 fact63 h141
  exact h140

private theorem fact88 : ¬(TopologyByExample.ZeroSetFSpace ℝ) := by
  have h142 : (TopologyByExample.ZeroSetFSpace ℝ) → (TopologyByExample.FSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.ZeroSetFSpace ℝ := h1
    exact («conditional_rule.zero-set-f-space-implies-f-space» (X := X) : TopologyByExample.FSpace ℝ)
  have h139 : ¬(TopologyByExample.ZeroSetFSpace ℝ) := propLogic1 (TopologyByExample.FSpace ℝ) (TopologyByExample.ZeroSetFSpace ℝ) fact87 h142
  exact h139

private theorem fact89 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) := by
  have h144 : (TopologyByExample.BihomogeneousSpace ℝ) → (TopologyByExample.AbelianHomeomorphismGroup ℝ) → (TopologyByExample.TorsionHomeomorphismGroup ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace ℝ := h1
    let : TopologyByExample.AbelianHomeomorphismGroup ℝ := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup ℝ)
  have h143 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) := propLogic16 (TopologyByExample.AbelianHomeomorphismGroup ℝ) (TopologyByExample.BihomogeneousSpace ℝ) (TopologyByExample.TorsionHomeomorphismGroup ℝ) fact20 fact83 h144
  exact h143

private theorem fact90 : ¬(Finite ℝ) := by
  have h147 : (Finite ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : Finite ℝ := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace ℝ)
  have h146 : ¬(Finite ℝ) := propLogic1 (CompactSpace ℝ) (Finite ℝ) fact3 h147
  exact h146

private theorem fact91 : ¬(TopologyByExample.ArtinianSpace ℝ) := by
  have h148 : (TopologyByExample.ArtinianSpace ℝ) → (T1Space ℝ) → (Finite ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.ArtinianSpace ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.artinian-t1-implies-finite» (X := X) : Finite ℝ)
  have h145 : ¬(TopologyByExample.ArtinianSpace ℝ) := propLogic17 (TopologyByExample.ArtinianSpace ℝ) (Finite ℝ) (T1Space ℝ) fact35 fact90 h148
  exact h145

private theorem fact92 : TopologyByExample.LocalModels.Manifold false ℝ := by
  have h150 : (TopologyByExample.LocalModels.Fixed false ℝ) → (T2Space ℝ) → (SecondCountableTopology ℝ) → (TopologyByExample.LocalModels.Manifold false ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2 h3
    let : T2Space ℝ := h2
    let : SecondCountableTopology ℝ := h3
    exact («conditional_rule.locally-n-euclidean-t2-second-countable-implies-topological-manifold» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Manifold false ℝ)
  have h149 : TopologyByExample.LocalModels.Manifold false ℝ := propLogic18 (TopologyByExample.LocalModels.Fixed false ℝ) (SecondCountableTopology ℝ) (T2Space ℝ) (TopologyByExample.LocalModels.Manifold false ℝ) fact42 fact9 fact12 h150
  exact h149

private theorem fact93 : ¬(CompactSpace ℝ ∧ T2Space ℝ ∧ PreconnectedSpace ℝ) := by
  have h152 : (CompactSpace ℝ ∧ T2Space ℝ ∧ PreconnectedSpace ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.continuum-space-implies-compact» (X := X) (h1 := h1) : CompactSpace ℝ)
  have h151 : ¬(CompactSpace ℝ ∧ T2Space ℝ ∧ PreconnectedSpace ℝ) := propLogic1 (CompactSpace ℝ) (CompactSpace ℝ ∧ T2Space ℝ ∧ PreconnectedSpace ℝ) fact3 h152
  exact h151

private theorem fact94 : ¬(Countable ℝ) := by
  have h155 : (Countable ℝ) → (TopologyByExample.InjectivelyPathConnectedSpace ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : Countable ℝ := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace ℝ := h2
    exact («conditional_rule.countable-arc-connected-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h154 : ¬(Countable ℝ) := propLogic19 (TopologyByExample.InjectivelyPathConnectedSpace ℝ) (Countable ℝ) (Subsingleton ℝ) fact62 fact4 h155
  exact h154

private theorem fact95 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) := by
  have h156 : (TopologyByExample.HomogeneousSpace ℝ) → (TopologyByExample.CountableHomeomorphismGroup ℝ) → (Countable ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace ℝ := h1
    let : TopologyByExample.CountableHomeomorphismGroup ℝ := h2
    exact («conditional_rule.homogeneous-countable-homeo-implies-countable» (X := X) : Countable ℝ)
  have h153 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) := propLogic8 (Countable ℝ) (TopologyByExample.CountableHomeomorphismGroup ℝ) (TopologyByExample.HomogeneousSpace ℝ) fact21 fact94 h156
  exact h153

private theorem fact96 : ¬(DiscreteTopology ℝ) := by
  have h159 : (DiscreteTopology ℝ) → (PreconnectedSpace ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : DiscreteTopology ℝ := h1
    let : PreconnectedSpace ℝ := h2
    exact («conditional_rule.discrete-connected-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h158 : ¬(DiscreteTopology ℝ) := propLogic19 (PreconnectedSpace ℝ) (DiscreteTopology ℝ) (Subsingleton ℝ) fact23 fact4 h159
  exact h158

private theorem fact97 : ¬(TopologyByExample.AlmostDiscreteSpace ℝ) := by
  have h161 : (TopologyByExample.AlmostDiscreteSpace ℝ) → (¬(TopologyByExample.OpenOrbitsSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.AlmostDiscreteSpace ℝ := h1
    exact («conditional_rule.almost-discrete-implies-not-open-orbits» (X := X) : ¬(TopologyByExample.OpenOrbitsSpace ℝ))
  have h160 : ¬(TopologyByExample.AlmostDiscreteSpace ℝ) := propLogic20 (TopologyByExample.AlmostDiscreteSpace ℝ) (TopologyByExample.OpenOrbitsSpace ℝ) fact78 h161
  exact h160

private theorem fact98 : ¬(TopologyByExample.DoorSpace ℝ) := by
  have h162 : (TopologyByExample.DoorSpace ℝ) → (T2Space ℝ) → (¬(DiscreteTopology ℝ)) → (TopologyByExample.AlmostDiscreteSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2 h3
    let : TopologyByExample.DoorSpace ℝ := h1
    let : T2Space ℝ := h2
    exact («conditional_rule.door-t2-not-discrete-implies-almost-discrete» (X := X) (h3 := h3) : TopologyByExample.AlmostDiscreteSpace ℝ)
  have h157 : ¬(TopologyByExample.DoorSpace ℝ) := propLogic21 (TopologyByExample.AlmostDiscreteSpace ℝ) (DiscreteTopology ℝ) (TopologyByExample.DoorSpace ℝ) (T2Space ℝ) fact9 fact96 fact97 h162
  exact h157

private theorem fact99 : TopologyByExample.LocalHomotopy.WeakLocalSimple (ℝ) := by
  have h164 : (SimplyConnectedSpace ℝ) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : SimplyConnectedSpace ℝ := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (ℝ))
  have h163 : TopologyByExample.LocalHomotopy.WeakLocalSimple (ℝ) := propLogic3 (SimplyConnectedSpace ℝ) (TopologyByExample.LocalHomotopy.WeakLocalSimple (ℝ)) fact69 h164
  exact h163

private theorem fact100 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) := by
  have h166 : (TopologyByExample.FiniteHomeomorphismGroup ℝ) → (TopologyByExample.TorsionHomeomorphismGroup ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup ℝ := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup ℝ)
  have h165 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) := propLogic14 (TopologyByExample.FiniteHomeomorphismGroup ℝ) (TopologyByExample.TorsionHomeomorphismGroup ℝ) fact83 h166
  exact h165

private theorem fact101 : ¬(TopologicalSpace.NoetherianSpace ℝ) := by
  have h169 : (TopologicalSpace.NoetherianSpace ℝ) → (CompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : TopologicalSpace.NoetherianSpace ℝ := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace ℝ)
  have h168 : ¬(TopologicalSpace.NoetherianSpace ℝ) := propLogic1 (CompactSpace ℝ) (TopologicalSpace.NoetherianSpace ℝ) fact3 h169
  exact h168

private theorem fact102 : ¬(Finite (TopologicalSpace.Opens ℝ)) := by
  have h170 : (Finite (TopologicalSpace.Opens ℝ)) → (TopologicalSpace.NoetherianSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    exact («conditional_rule.finitely-many-open-sets-implies-noetherian» (X := X) (h1 := h1) : TopologicalSpace.NoetherianSpace ℝ)
  have h167 : ¬(Finite (TopologicalSpace.Opens ℝ)) := propLogic14 (Finite (TopologicalSpace.Opens ℝ)) (TopologicalSpace.NoetherianSpace ℝ) fact101 h170
  exact h167

private theorem fact103 : ¬(∀ s : Set ℝ, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  have h172 : (T1Space ℝ) → (∀ s : Set ℝ, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : T1Space ℝ := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace ℝ)
  have h171 : ¬(∀ s : Set ℝ, s.Infinite → ∃ x, AccPt x (𝓟 s)) := propLogic8 (CountablyCompactSpace ℝ) (∀ s : Set ℝ, s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space ℝ) fact35 fact70 h172
  exact h171

private theorem fact104 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence ℝ) := by
  have h174 : (PreconnectedSpace ℝ) → (TopologyByExample.CoverGames.Wins .point .one .sequence ℝ) → (TopologyByExample.StronglyConnectedSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : PreconnectedSpace ℝ := h1
    exact («conditional_rule.connected-rothberger-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace ℝ)
  have h173 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence ℝ) := propLogic2 (PreconnectedSpace ℝ) (TopologyByExample.CoverGames.Wins .point .one .sequence ℝ) (TopologyByExample.StronglyConnectedSpace ℝ) fact23 fact81 h174
  exact h173

private theorem fact105 : ¬(TopologyByExample.AnticompactSpace ℝ) := by
  have h177 : (TopologyByExample.AnticompactSpace ℝ) → (TopologyByExample.InjectivelyPathConnectedSpace ℝ) → (Subsingleton ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.AnticompactSpace ℝ := h1
    let : TopologyByExample.InjectivelyPathConnectedSpace ℝ := h2
    exact («conditional_rule.anticompact-arc-connected-implies-subsingleton» (X := X) : Subsingleton ℝ)
  have h176 : ¬(TopologyByExample.AnticompactSpace ℝ) := propLogic22 (TopologyByExample.AnticompactSpace ℝ) (TopologyByExample.InjectivelyPathConnectedSpace ℝ) (Subsingleton ℝ) fact62 fact4 h177
  exact h176

private theorem fact106 : ¬(TopologyByExample.PSpace ℝ) := by
  have h178 : (TopologyByExample.PSpace ℝ) → (T1Space ℝ) → (TopologyByExample.AnticompactSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.PSpace ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace ℝ)
  have h175 : ¬(TopologyByExample.PSpace ℝ) := propLogic23 (TopologyByExample.AnticompactSpace ℝ) (TopologyByExample.PSpace ℝ) (T1Space ℝ) fact35 fact105 h178
  exact h175

private theorem fact107 : ¬(TopologyByExample.RigidSpace ℝ) := by
  have h180 : (TopologyByExample.EmbeddableInRealLine ℝ) → (¬(TopologyByExample.PunctiformSpace ℝ)) → (¬(TopologyByExample.RigidSpace ℝ)) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.EmbeddableInRealLine ℝ := h1
    exact («conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := X) (h2 := h2) : ¬(TopologyByExample.RigidSpace ℝ))
  have h179 : ¬(TopologyByExample.RigidSpace ℝ) := propLogic24 (TopologyByExample.EmbeddableInRealLine ℝ) (TopologyByExample.PunctiformSpace ℝ) (TopologyByExample.RigidSpace ℝ) fact11 fact44 h180
  exact h179

private theorem fact108 : TopologyByExample.TDSpace ℝ := by
  have h183 : (T1Space ℝ) → (TopologyByExample.TDSpace ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1
    let : T1Space ℝ := h1
    exact («conditional_rule.t1-implies-t-d» (X := X) : TopologyByExample.TDSpace ℝ)
  have h182 : TopologyByExample.TDSpace ℝ := propLogic0 (TopologyByExample.TDSpace ℝ) (T1Space ℝ) fact35 h183
  exact h182

private theorem fact109 : ¬(AlexandrovDiscrete ℝ) := by
  have h185 : (AlexandrovDiscrete ℝ) → (T1Space ℝ) → (DiscreteTopology ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : AlexandrovDiscrete ℝ := h1
    let : T1Space ℝ := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology ℝ)
  have h184 : ¬(AlexandrovDiscrete ℝ) := propLogic17 (AlexandrovDiscrete ℝ) (DiscreteTopology ℝ) (T1Space ℝ) fact35 fact96 h185
  exact h184

private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace ℝ) := by
  have h186 : (TopologyByExample.TDSpace ℝ) → (TopologyByExample.ScottTopologySpace ℝ) → (AlexandrovDiscrete ℝ) := by
    clear * -
    let X : Type _ := ℝ
    intro h1 h2
    let : TopologyByExample.TDSpace ℝ := h1
    let : TopologyByExample.ScottTopologySpace ℝ := h2
    exact («conditional_rule.t-d-scott-implies-alexandrov» (X := X) : AlexandrovDiscrete ℝ)
  have h181 : ¬(TopologyByExample.ScottTopologySpace ℝ) := propLogic8 (AlexandrovDiscrete ℝ) (TopologyByExample.ScottTopologySpace ℝ) (TopologyByExample.TDSpace ℝ) fact108 fact109 h186
  exact h181

private theorem fact111 : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := inferInstance

private theorem fact112 : T1Space (TopologyByExample.ClubFan ℕ) := inferInstance

private theorem fact113 : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ) := by
  have h188 : (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h1
    let : T1Space (TopologyByExample.ClubFan ℕ) := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ))
  have h187 : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ) := propLogic5 (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact111 fact112 h188
  exact h187

private theorem fact114 : ¬(DiscreteTopology (TopologyByExample.ClubFan ℕ)) := TopologyByExample.ClubFan.not_discreteTopology

private theorem fact115 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClubFan ℕ)) := by
  have h190 : (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClubFan ℕ)) → (DiscreteTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2 h3
    let : T1Space (TopologyByExample.ClubFan ℕ) := h1
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h2
    let : TopologyByExample.CountablyTightSpace (TopologyByExample.ClubFan ℕ) := h3
    exact («conditional_rule.countable-tightness-t1-p-space-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.ClubFan ℕ))
  have h189 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClubFan ℕ)) := propLogic25 (TopologyByExample.CountablyTightSpace (TopologyByExample.ClubFan ℕ)) (DiscreteTopology (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact112 fact111 fact114 h190
  exact h189

private theorem fact116 : TopologyByExample.CountableSetsClosed (TopologyByExample.ClubFan ℕ) := by
  have h192 : (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CountableSetsClosed (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    let : T1Space (TopologyByExample.ClubFan ℕ) := h1
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h2
    exact («conditional_rule.t1-p-space-implies-countable-sets-closed» (X := X) : TopologyByExample.CountableSetsClosed (TopologyByExample.ClubFan ℕ))
  have h191 : TopologyByExample.CountableSetsClosed (TopologyByExample.ClubFan ℕ) := propLogic7 (TopologyByExample.CountableSetsClosed (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact112 fact111 h192
  exact h191

private theorem fact117 : ¬(LocallyConnectedSpace (TopologyByExample.ClubFan ℕ)) := TopologyByExample.ClubFan.not_locallyConnectedSpace

private theorem fact118 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
  have h195 : (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) → (LocallyConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-path-connected-implies-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.ClubFan ℕ))
  have h194 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (LocallyConnectedSpace (TopologyByExample.ClubFan ℕ)) (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) fact117 h195
  exact h194

private theorem fact119 : ¬(TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) := by
  have h196 : (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) → (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ))
  have h193 : ¬(TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) := propLogic14 (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) fact118 h196
  exact h193

private theorem fact120 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) := by
  have h199 : (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) → (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ)))
  have h198 : ¬(TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) := propLogic1 (TopologyByExample.LocalHomotopy.LCOne ((TopologyByExample.ClubFan ℕ))) (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) fact119 h199
  exact h198

private theorem fact121 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.ClubFan ℕ))) := by
  have h200 : (TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.ClubFan ℕ))) → (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.locally-contractible-implies-locally-simply-connected» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ)))
  have h197 : ¬(TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.ClubFan ℕ))) := propLogic14 (TopologyByExample.LocalHomotopy.LocalContractible ((TopologyByExample.ClubFan ℕ))) (TopologyByExample.LocalHomotopy.LocalSimple ((TopologyByExample.ClubFan ℕ))) fact120 h200
  exact h197

private theorem fact122 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
  have h203 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) → (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ))
  have h202 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) (LocallyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) fact118 h203
  exact h202

private theorem fact123 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
  have h204 : (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-embedded-arc-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ))
  have h201 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClubFan ℕ)) fact122 h204
  exact h201

private theorem fact124 : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) := TopologyByExample.ClubFan.not_radialSpace

private theorem fact125 : ¬(FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) := by
  have h207 : (FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.frechet-urysohn-implies-radial» (X := X) : TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ))
  have h206 : ¬(FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) fact124 h207
  exact h206

private theorem fact126 : ¬(TopologyByExample.WSpace (TopologyByExample.ClubFan ℕ)) := by
  have h208 : (TopologyByExample.WSpace (TopologyByExample.ClubFan ℕ)) → (FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.WSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ))
  have h205 : ¬(TopologyByExample.WSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (FrechetUrysohnSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.WSpace (TopologyByExample.ClubFan ℕ)) fact125 h208
  exact h205

private theorem fact127 : ¬(TopologyByExample.RadialMore.WellBased (TopologyByExample.ClubFan ℕ)) := by
  have h210 : (TopologyByExample.RadialMore.WellBased (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.RadialMore.WellBased (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.well-based-implies-radial» (X := X) : TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ))
  have h209 : ¬(TopologyByExample.RadialMore.WellBased (TopologyByExample.ClubFan ℕ)) := propLogic1 (TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.RadialMore.WellBased (TopologyByExample.ClubFan ℕ)) fact124 h210
  exact h209

private theorem fact128 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ) := by
  have h212 : (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h1
    let : T1Space (TopologyByExample.ClubFan ℕ) := h2
    exact («conditional_rule.p-space-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ))
  have h211 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ) := propLogic4 (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact111 fact112 h212
  exact h211

private theorem fact129 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h214 : (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) → (DiscreteTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2 h3
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h1
    let : T1Space (TopologyByExample.ClubFan ℕ) := h2
    let : WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ) := h3
    exact («conditional_rule.p-space-weakly-locally-compact-discrete» (X := X) : DiscreteTopology (TopologyByExample.ClubFan ℕ))
  have h213 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic26 (DiscreteTopology (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) fact111 fact112 fact114 h214
  exact h213

private theorem fact130 : ¬(CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) := by
  have h218 : (CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (DiscreteTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2 h3
    let : CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ) := h1
    let : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ) := h2
    let : T1Space (TopologyByExample.ClubFan ℕ) := h3
    exact («conditional_rule.k1-space-anticompact-t1-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.ClubFan ℕ))
  have h217 : ¬(CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) := propLogic27 (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) (DiscreteTopology (TopologyByExample.ClubFan ℕ)) (CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact113 fact112 fact114 h218
  exact h217

private theorem fact131 : ¬(CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) := by
  have h219 : (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) → (CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ))
  have h216 : ¬(CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (CompactlyCoherentSpace (TopologyByExample.ClubFan ℕ)) (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) fact130 h219
  exact h216

private theorem fact132 : ¬(CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ) ∧ TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) := by
  have h220 : (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ) ∧ TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) → (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.cgwh-implies-k2-space» (X := X) (h1 := h1) : CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ))
  have h215 : ¬(CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ) ∧ TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ) ∧ TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) fact131 h220
  exact h215

private theorem fact133 : TopologyByExample.KCSquare (TopologyByExample.ClubFan ℕ) := by
  have h222 : (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.KCSquare (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    let : T1Space (TopologyByExample.ClubFan ℕ) := h1
    let : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ) := h2
    exact («conditional_rule.anticompact-t1-implies-kc-square» (X := X) : TopologyByExample.KCSquare (TopologyByExample.ClubFan ℕ))
  have h221 : TopologyByExample.KCSquare (TopologyByExample.ClubFan ℕ) := propLogic11 (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.KCSquare (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact112 fact113 h222
  exact h221

private theorem fact134 : ¬(LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h225 : (LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) → (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : LocallyCompactSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ))
  have h224 : ¬(LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) fact129 h225
  exact h224

private theorem fact135 : ¬(PrespectralSpace (TopologyByExample.ClubFan ℕ)) := by
  have h226 : (PrespectralSpace (TopologyByExample.ClubFan ℕ)) → (LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : PrespectralSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.compact-open-basis-implies-locally-compact» (X := X) : LocallyCompactSpace (TopologyByExample.ClubFan ℕ))
  have h223 : ¬(PrespectralSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (PrespectralSpace (TopologyByExample.ClubFan ℕ)) (LocallyCompactSpace (TopologyByExample.ClubFan ℕ)) fact134 h226
  exact h223

private theorem fact136 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h228 : (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClubFan ℕ)) → (DiscreteTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2 h3
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h1
    let : T1Space (TopologyByExample.ClubFan ℕ) := h2
    let : TopologyByExample.CoreCompactSpace (TopologyByExample.ClubFan ℕ) := h3
    exact («conditional_rule.core-compact-t1-p-space-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.ClubFan ℕ))
  have h227 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic28 (TopologyByExample.CoreCompactSpace (TopologyByExample.ClubFan ℕ)) (DiscreteTopology (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact111 fact112 fact114 h228
  exact h227

private theorem fact137 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ)) := TopologyByExample.ClubFan.not_countablyMetacompactSpace

private theorem fact138 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h230 : (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ))
  have h229 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) fact137 h230
  exact h229

private theorem fact139 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClubFan ℕ) := by
  have h232 : (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClubFan ℕ))
  have h231 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClubFan ℕ) := propLogic3 (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClubFan ℕ)) fact128 h232
  exact h231

private theorem fact140 : ¬(FirstCountableTopology (TopologyByExample.ClubFan ℕ)) := by
  have h235 : (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) → (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (DiscreteTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2 h3
    let : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) := h1
    let : FirstCountableTopology (TopologyByExample.ClubFan ℕ) := h2
    let : T1Space (TopologyByExample.ClubFan ℕ) := h3
    exact («conditional_rule.p-space-first-countable-discrete» (X := X) : DiscreteTopology (TopologyByExample.ClubFan ℕ))
  have h234 : ¬(FirstCountableTopology (TopologyByExample.ClubFan ℕ)) := propLogic29 (DiscreteTopology (TopologyByExample.ClubFan ℕ)) (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) (TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact111 fact112 fact114 h235
  exact h234

private theorem fact141 : ¬(TopologyByExample.Develop.Developable (TopologyByExample.ClubFan ℕ)) := by
  have h236 : (TopologyByExample.Develop.Developable (TopologyByExample.ClubFan ℕ)) → (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.Develop.Developable (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology (TopologyByExample.ClubFan ℕ))
  have h233 : ¬(TopologyByExample.Develop.Developable (TopologyByExample.ClubFan ℕ)) := propLogic14 (TopologyByExample.Develop.Developable (TopologyByExample.ClubFan ℕ)) (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) fact140 h236
  exact h233

private theorem fact142 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.ClubFan ℕ)) := by
  have h238 : (TopologyByExample.FullyT4Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.FullyT4Space (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.fully-t4-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ))
  have h237 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.ClubFan ℕ)) := propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.FullyT4Space (TopologyByExample.ClubFan ℕ)) fact138 h238
  exact h237

private theorem fact143 : ¬(TopologyByExample.CompactTests.KThree (TopologyByExample.ClubFan ℕ)) := by
  have h240 : (TopologyByExample.CompactTests.KThree (TopologyByExample.ClubFan ℕ)) → (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.CompactTests.KThree (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.k3-space-implies-k2-space» (X := X) : CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ))
  have h239 : ¬(TopologyByExample.CompactTests.KThree (TopologyByExample.ClubFan ℕ)) := propLogic1 (CompactlyGeneratedSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.CompactTests.KThree (TopologyByExample.ClubFan ℕ)) fact131 h240
  exact h239

private theorem fact144 : TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ) := by
  have h243 : (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) → (T1Space (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ) := h1
    let : T1Space (TopologyByExample.ClubFan ℕ) := h2
    exact («conditional_rule.anticompact-t1-implies-kc-space» (X := X) : TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ))
  have h242 : TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ) := propLogic4 (TopologyByExample.AnticompactSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ)) (T1Space (TopologyByExample.ClubFan ℕ)) fact113 fact112 h243
  exact h242

private theorem fact145 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ) := by
  have h244 : (TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ))
  have h241 : TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ) := propLogic3 (TopologyByExample.KCSpace (TopologyByExample.ClubFan ℕ)) (TopologyByExample.WeakHausdorffSpace (TopologyByExample.ClubFan ℕ)) fact144 h244
  exact h241

private theorem fact146 : ¬(TopologyByExample.LocallyMetrizableSpace (TopologyByExample.ClubFan ℕ)) := by
  have h246 : (TopologyByExample.LocallyMetrizableSpace (TopologyByExample.ClubFan ℕ)) → (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.LocallyMetrizableSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-metrizable-implies-first-countable» (X := X) : FirstCountableTopology (TopologyByExample.ClubFan ℕ))
  have h245 : ¬(TopologyByExample.LocallyMetrizableSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (FirstCountableTopology (TopologyByExample.ClubFan ℕ)) (TopologyByExample.LocallyMetrizableSpace (TopologyByExample.ClubFan ℕ)) fact140 h246
  exact h245

private theorem fact147 : ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h248 : (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClubFan ℕ)) → (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ))
  have h247 : ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic14 (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClubFan ℕ)) (WeaklyLocallyCompactSpace (TopologyByExample.ClubFan ℕ)) fact129 h248
  exact h247

private theorem fact148 : ¬(ParacompactSpace (TopologyByExample.ClubFan ℕ)) := by
  have h250 : (ParacompactSpace (TopologyByExample.ClubFan ℕ)) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    let : ParacompactSpace (TopologyByExample.ClubFan ℕ) := h1
    exact («conditional_rule.paracompact-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ))
  have h249 : ¬(ParacompactSpace (TopologyByExample.ClubFan ℕ)) := propLogic1 (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClubFan ℕ)) (ParacompactSpace (TopologyByExample.ClubFan ℕ)) fact138 h250
  exact h249

private theorem fact149 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h254 : (((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    exact («conditional_rule.one-point-compactification-compact» (X := X) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay))))
  have h253 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic30 (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) h254
  exact h253

private theorem fact150 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h255 : (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : CompactSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay))
  have h252 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic3 (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) fact149 h255
  exact h252

private theorem fact151 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology

private theorem fact152 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h258 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h257 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact151 h258
    exact h257

private theorem fact153 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace

private theorem fact154 : T2Space (OnePoint TopologyByExample.OpenLongRay) := by
  have h259 : (((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay)))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    exact («conditional_rule.one-point-compactification-t2» (X := X) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))
  have h256 : T2Space (OnePoint TopologyByExample.OpenLongRay) := propLogic31 (T2Space (OnePoint TopologyByExample.OpenLongRay)) (T2Space TopologyByExample.OpenLongRay) (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) fact152 fact153 h259
  exact h256

private theorem fact155 : TopologyByExample.CechCompleteSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h260 : (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CechCompleteSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1 h2
    let : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    let : T2Space (OnePoint TopologyByExample.OpenLongRay) := h2
    exact («conditional_rule.weakly-locally-compact-t2-implies-cech-complete» (X := X) : TopologyByExample.CechCompleteSpace (OnePoint TopologyByExample.OpenLongRay))
  have h251 : TopologyByExample.CechCompleteSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic7 (TopologyByExample.CechCompleteSpace (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) fact150 fact154 h260
  exact h251

private theorem fact156 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace

private theorem fact157 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) := by
  have h264 : (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))
  have h263 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) := propLogic14 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) fact156 h264
  exact h263

private theorem fact158 : ¬(TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) := by
  have h265 : (TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))
  have h262 : ¬(TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) := propLogic1 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) fact157 h265
  exact h262

private theorem fact159 : ¬(TopologyByExample.EmbedsInWGroup (OnePoint TopologyByExample.OpenLongRay)) := by
  have h266 : (TopologyByExample.EmbedsInWGroup (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.EmbedsInWGroup (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.embeds-in-w-group-implies-w-space» (X := X) : TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay))
  have h261 : ¬(TopologyByExample.EmbedsInWGroup (OnePoint TopologyByExample.OpenLongRay)) := propLogic14 (TopologyByExample.EmbedsInWGroup (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.WSpace (OnePoint TopologyByExample.OpenLongRay)) fact158 h266
  exact h261

private theorem fact160 : T1Space TopologyByExample.OpenLongRay := by
  have h271 : (T2Space TopologyByExample.OpenLongRay) → (T1Space TopologyByExample.OpenLongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    intro h1
    let : T2Space TopologyByExample.OpenLongRay := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.OpenLongRay)
  have h270 : T1Space TopologyByExample.OpenLongRay := propLogic0 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) fact152 h271
  exact h270

private theorem fact161 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace

private theorem fact162 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace

private theorem fact163 : ¬(LindelofSpace TopologyByExample.OpenLongRay) := by
  have h273 : (LindelofSpace TopologyByExample.OpenLongRay) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) → (ParacompactSpace TopologyByExample.OpenLongRay) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    intro h1 h2
    let : LindelofSpace TopologyByExample.OpenLongRay := h1
    let : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := h2
    exact («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.OpenLongRay)
  have h272 : ¬(LindelofSpace TopologyByExample.OpenLongRay) := propLogic19 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) fact161 fact162 h273
  exact h272

private theorem fact164 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) := by
  have h274 : (((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay))) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    exact («conditional_rule.one-point-compactification-not-first-countable» (X := X) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (LindelofSpace TopologyByExample.OpenLongRay)))
  have h269 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) := propLogic32 (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (LindelofSpace TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) fact160 fact163 h274
  exact h269

private theorem fact165 : ¬(∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) := by
  have h275 : (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1 h2 h3
    let : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    let : T2Space (OnePoint TopologyByExample.OpenLongRay) := h2
    exact («conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» (X := X) (h3 := h3) : FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))
  have h268 : ¬(∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) := propLogic33 (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) (T2Space (OnePoint TopologyByExample.OpenLongRay)) (WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) fact150 fact154 fact164 h275
  exact h268

private theorem fact166 : ¬(IsGδ (Set.diagonal (OnePoint TopologyByExample.OpenLongRay))) := by
  have h276 : (IsGδ (Set.diagonal (OnePoint TopologyByExample.OpenLongRay))) → (∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    exact («conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := X) (h1 := h1) : ∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay)))
  have h267 : ¬(IsGδ (Set.diagonal (OnePoint TopologyByExample.OpenLongRay))) := propLogic14 (IsGδ (Set.diagonal (OnePoint TopologyByExample.OpenLongRay))) (∀ x : (OnePoint TopologyByExample.OpenLongRay), IsGδ ({x} : Set (OnePoint TopologyByExample.OpenLongRay))) fact165 h276
  exact h267

private theorem fact167 : ¬(TopologyByExample.Develop.Semi (OnePoint TopologyByExample.OpenLongRay)) := by
  have h278 : (TopologyByExample.Develop.Semi (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.Develop.Semi (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.semimetrizable-implies-first-countable» (X := X) : FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))
  have h277 : ¬(TopologyByExample.Develop.Semi (OnePoint TopologyByExample.OpenLongRay)) := propLogic1 (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.Develop.Semi (OnePoint TopologyByExample.OpenLongRay)) fact164 h278
  exact h277

private theorem fact168 : ¬(TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) := by
  have h281 : (TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))
  have h280 : ¬(TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) := propLogic1 (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) fact156 h281
  exact h280

private theorem fact169 : ¬(TopologyByExample.Develop.Symmetrizable (OnePoint TopologyByExample.OpenLongRay)) := by
  have h282 : (TopologyByExample.Develop.Symmetrizable (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.Develop.Symmetrizable (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.symmetrizable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay))
  have h279 : ¬(TopologyByExample.Develop.Symmetrizable (OnePoint TopologyByExample.OpenLongRay)) := propLogic14 (TopologyByExample.Develop.Symmetrizable (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.RadialMore.Weak (OnePoint TopologyByExample.OpenLongRay)) fact168 h282
  exact h279

private theorem fact170 : TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay) := by
  have h285 : (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : CompactSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay))
  have h284 : TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay) := propLogic3 (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay)) fact149 h285
  exact h284

private theorem fact171 : TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay) := by
  have h287 : (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : T2Space (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.t2-implies-k1-hausdorff» (X := X) : TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay))
  have h286 : TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay) := propLogic0 (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) fact154 h287
  exact h286

private theorem fact172 : TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay) := by
  have h288 : (TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1 h2
    let : TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay) := h2
    exact («conditional_rule.k-omega-1-space-k1-hausdorff-implies-k-omega-3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay))
  have h283 : TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay) := propLogic4 (TopologyByExample.CompactTests.KOmega false (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.CompactTests.KOneHausdorff (OnePoint TopologyByExample.OpenLongRay)) fact170 fact171 h288
  exact h283

private theorem fact173 : ¬(TopologyByExample.StronglyKCSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_stronglyKC

private theorem fact174 : TopologyByExample.CompactTests.KThree (OnePoint TopologyByExample.OpenLongRay) := by
  have h290 : (TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CompactTests.KThree (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    exact («conditional_rule.k-omega-3-space-implies-k3-space» (X := X) (h1 := h1) : TopologyByExample.CompactTests.KThree (OnePoint TopologyByExample.OpenLongRay))
  have h289 : TopologyByExample.CompactTests.KThree (OnePoint TopologyByExample.OpenLongRay) := propLogic3 (TopologyByExample.CompactTests.KOmega true (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.CompactTests.KThree (OnePoint TopologyByExample.OpenLongRay)) fact172 h290
  exact h289

private theorem fact175 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial

private theorem fact176 : TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OpenLongRay) := by
  have h292 : (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.radial-implies-pseudoradial» (X := X) : TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OpenLongRay))
  have h291 : TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OpenLongRay) := propLogic0 (TopologyByExample.RadialMore.Pseudo (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) fact175 h292
  exact h291

private theorem fact177 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition

private theorem fact178 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h294 : ((∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenLongRay
    exact («conditional_rule.one-point-compactification-countable-chain-condition» (X := X) : (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
  have h293 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic34 (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) fact177 h294
  exact h293

private theorem fact179 : ¬(TopologyByExample.CountableSpread (OnePoint TopologyByExample.OpenLongRay)) := by
  have h296 : (TopologyByExample.CountableSpread (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.CountableSpread (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.countable-spread-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h295 : ¬(TopologyByExample.CountableSpread (OnePoint TopologyByExample.OpenLongRay)) := propLogic1 (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.CountableSpread (OnePoint TopologyByExample.OpenLongRay)) fact178 h296
  exact h295

private theorem fact180 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight

private theorem fact181 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CozeroMore.longCircle

private theorem fact182 : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.injectivelyPathConnectedSpace

private theorem fact183 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h298 : (TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    let : T2Space (OnePoint TopologyByExample.OpenLongRay) := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay))
  have h297 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic4 (TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (T2Space (OnePoint TopologyByExample.OpenLongRay)) fact182 fact154 h298
  exact h297

private theorem fact184 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace

private theorem fact185 : TopologyByExample.LocalHomotopy.OpenComponents ((OnePoint TopologyByExample.OpenLongRay)) := by
  have h300 : (LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.LocalHomotopy.OpenComponents ((OnePoint TopologyByExample.OpenLongRay))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.locally-connected-implies-open-components» (X := X) : TopologyByExample.LocalHomotopy.OpenComponents ((OnePoint TopologyByExample.OpenLongRay)))
  have h299 : TopologyByExample.LocalHomotopy.OpenComponents ((OnePoint TopologyByExample.OpenLongRay)) := propLogic3 (LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.LocalHomotopy.OpenComponents ((OnePoint TopologyByExample.OpenLongRay))) fact184 h300
  exact h299

private theorem fact186 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) := by
  have h303 : (TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.arc-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))
  have h302 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) := propLogic3 (TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) fact182 h303
  exact h302

private theorem fact187 : TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint TopologyByExample.OpenLongRay)) := by
  have h304 : (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint TopologyByExample.OpenLongRay))) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OpenLongRay
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint TopologyByExample.OpenLongRay)))
  have h301 : TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint TopologyByExample.OpenLongRay)) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents ((OnePoint TopologyByExample.OpenLongRay))) (TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) fact186 h304
  exact h301

private theorem fact188 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.MediumCluster10.gapGrid_not_anticompactSpace

private theorem fact189 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := by
  have h308 : (Finite TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h307 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogic1 (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact188 h308
  exact h307

private theorem fact190 : 4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X := by
  have h309 : (¬(Finite TopologyByExample.Spaces.GapGrid.X)) → (4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    exact («conditional_rule.infinite-implies-at-least-four-points» (X := X) (h1 := h1) : 4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X)
  have h306 : 4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X := propLogic9 (4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact189 h309
  exact h306

private theorem fact191 : 3 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X := by
  have h310 : (4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) → (3 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    exact («conditional_rule.at-least-four-points-implies-at-least-three-points» (X := X) (h1 := h1) : 3 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X)
  have h305 : 3 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X := propLogic3 (4 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) (3 ≤ Cardinal.mk TopologyByExample.Spaces.GapGrid.X) fact190 h310
  exact h305

private theorem fact192 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.unique

private theorem fact193 : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance

private theorem fact194 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance

private theorem fact195 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h314 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h313 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic3 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact194 h314
  exact h313

private theorem fact196 : SecondCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h315 : (Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (SecondCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.GapGrid.X := h1
    let : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h312 : SecondCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic13 (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) (SecondCountableTopology TopologyByExample.Spaces.GapGrid.X) fact193 fact195 h315
  exact h312

private theorem fact197 : TopologyByExample.CountableKNetwork TopologyByExample.Spaces.GapGrid.X := by
  have h316 : (SecondCountableTopology TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CountableKNetwork TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : SecondCountableTopology TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.second-countable-implies-countable-k-network» (X := X) : TopologyByExample.CountableKNetwork TopologyByExample.Spaces.GapGrid.X)
  have h311 : TopologyByExample.CountableKNetwork TopologyByExample.Spaces.GapGrid.X := propLogic0 (TopologyByExample.CountableKNetwork TopologyByExample.Spaces.GapGrid.X) (SecondCountableTopology TopologyByExample.Spaces.GapGrid.X) fact196 h316
  exact h311

private theorem fact198 : ¬(CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.MediumCluster10.gapGrid_not_completelyNormalSpace

private theorem fact199 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h318 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Spaces.GapGrid.X) → (CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.hereditarily-collectionwise-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X)
  have h317 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Spaces.GapGrid.X) := propLogic1 (CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HereditarilyCollectionwiseNormalSpace TopologyByExample.Spaces.GapGrid.X) fact198 h318
  exact h317

private theorem fact200 : FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X := by
  have h324 : (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X)
  have h323 : FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) (FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X) fact195 h324
  exact h323

private theorem fact201 : SequentialSpace TopologyByExample.Spaces.GapGrid.X := by
  have h325 : (FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X) → (SequentialSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.Spaces.GapGrid.X)
  have h322 : SequentialSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (FrechetUrysohnSpace TopologyByExample.Spaces.GapGrid.X) (SequentialSpace TopologyByExample.Spaces.GapGrid.X) fact200 h325
  exact h322

private theorem fact202 : CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X := by
  have h326 : (SequentialSpace TopologyByExample.Spaces.GapGrid.X) → (CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : SequentialSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X)
  have h321 : CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X) (SequentialSpace TopologyByExample.Spaces.GapGrid.X) fact201 h326
  exact h321

private theorem fact203 : CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X := by
  have h327 : (CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X) → (CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X)
  have h320 : CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X) (CompactlyGeneratedSpace TopologyByExample.Spaces.GapGrid.X) fact202 h327
  exact h320

private theorem fact204 : LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := by
  have h331 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h330 : LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) fact194 h331
  exact h330

private theorem fact205 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := by
  have h332 : (LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) → (WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.locally-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h329 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (LocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) fact204 h332
  exact h329

private theorem fact206 : SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X := by
  have h334 : (Countable TopologyByExample.Spaces.GapGrid.X) → (SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Countable TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.countable-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h333 : SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (Countable TopologyByExample.Spaces.GapGrid.X) (SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X) fact193 h334
  exact h333

private theorem fact207 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X := by
  have h335 : (WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) → (SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := X) : TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X)
  have h328 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X := propLogic7 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X) (SigmaCompactSpace TopologyByExample.Spaces.GapGrid.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.GapGrid.X) fact205 fact206 h335
  exact h328

private theorem fact208 : TopologyByExample.CompactTests.KOmega false TopologyByExample.Spaces.GapGrid.X := by
  have h336 : (CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.k1-space-hemicompact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.Spaces.GapGrid.X)
  have h319 : TopologyByExample.CompactTests.KOmega false TopologyByExample.Spaces.GapGrid.X := propLogic11 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CompactTests.KOmega false TopologyByExample.Spaces.GapGrid.X) (CompactlyCoherentSpace TopologyByExample.Spaces.GapGrid.X) fact203 fact207 h336
  exact h319

private theorem fact209 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.MediumCluster10.gapGrid_ultraconnectedSpace

private theorem fact210 : T0Space TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.t0Space

private theorem fact211 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := by
  have h341 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h340 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact192 h341
  exact h340

private theorem fact212 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h342 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h339 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact211 h342
  exact h339

private theorem fact213 : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.not_t1

private theorem fact214 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h343 : (CompactSpace TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h338 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic35 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact210 fact212 fact213 h343
  exact h338

private theorem fact215 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h344 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) → (CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.ultraconnected-metacompact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h337 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic8 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X) fact209 fact214 h344
  exact h337

private theorem fact216 : PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.hyperconnected

private theorem fact217 : ¬(ParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h346 : (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) → (PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X) → (CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h345 : ¬(ParacompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic36 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X) (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) fact216 fact214 h346
  exact h345

private theorem fact218 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := by
  have h351 : (R0Space TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h350 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogic22 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact210 fact213 h351
  exact h350

private theorem fact219 : ¬(BaireSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h352 : (Countable TopologyByExample.Spaces.GapGrid.X) → (BaireSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : Countable TopologyByExample.Spaces.GapGrid.X := h1
    let : BaireSpace TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h349 : ¬(BaireSpace TopologyByExample.Spaces.GapGrid.X) := propLogic37 (BaireSpace TopologyByExample.Spaces.GapGrid.X) (Countable TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) fact193 fact212 fact218 h352
  exact h349

private theorem fact220 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h353 : (TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) → (PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X) → (BaireSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.sober-hyperconnected-implies-baire» (X := X) : BaireSpace TopologyByExample.Spaces.GapGrid.X)
  have h348 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) := propLogic36 (BaireSpace TopologyByExample.Spaces.GapGrid.X) (PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) fact216 fact219 h353
  exact h348

private theorem fact221 : ¬(QuasiSober TopologyByExample.Spaces.GapGrid.X) := by
  have h354 : (QuasiSober TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : QuasiSober TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.quasi-sober-t0-implies-sober» (X := X) : TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X)
  have h347 : ¬(QuasiSober TopologyByExample.Spaces.GapGrid.X) := propLogic17 (QuasiSober TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.SoberSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) fact210 fact220 h354
  exact h347

private theorem fact222 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h356 : (TopologyByExample.StronglyParacompactSpace TopologyByExample.Spaces.GapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.StronglyParacompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.strongly-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h355 : ¬(TopologyByExample.StronglyParacompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic1 (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.StronglyParacompactSpace TopologyByExample.Spaces.GapGrid.X) fact217 h356
  exact h355

private theorem fact223 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X := by
  have h359 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X)
  have h358 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X := propLogic0 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X) fact209 h359
  exact h358

private theorem fact224 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Spaces.GapGrid.X) := by
  have h360 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Spaces.GapGrid.X))
  have h357 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Spaces.GapGrid.X) := propLogic0 (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.GapGrid.X) fact223 h360
  exact h357

private theorem fact225 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h362 : (TopologyByExample.StronglyChoquetSpace TopologyByExample.Spaces.GapGrid.X) → (BaireSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.StronglyChoquetSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.strongly-choquet-implies-baire» (X := X) : BaireSpace TopologyByExample.Spaces.GapGrid.X)
  have h361 : ¬(TopologyByExample.StronglyChoquetSpace TopologyByExample.Spaces.GapGrid.X) := propLogic1 (BaireSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.StronglyChoquetSpace TopologyByExample.Spaces.GapGrid.X) fact219 h362
  exact h361

private theorem fact226 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.abelian

private theorem fact227 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h364 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h363 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) := propLogic38 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) fact212 fact226 fact218 h364
  exact h363

private theorem fact228 : LindelofSpace TopologyByExample.Spaces.GapGrid.X := by
  have h367 : (Countable TopologyByExample.Spaces.GapGrid.X) → (LindelofSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Countable TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.GapGrid.X)
  have h366 : LindelofSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (Countable TopologyByExample.Spaces.GapGrid.X) (LindelofSpace TopologyByExample.Spaces.GapGrid.X) fact193 h367
  exact h366

private theorem fact229 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h368 : (LindelofSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.lindelof-countably-metacompact-implies-metacompact» (X := X) : TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h365 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic16 (TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.GapGrid.X) (LindelofSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.MetacompactSpace TopologyByExample.Spaces.GapGrid.X) fact228 fact215 h368
  exact h365

private theorem fact230 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Spaces.GapGrid.X) := by
  have h370 : (TopologyByExample.FullyT4Space TopologyByExample.Spaces.GapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FullyT4Space TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.fully-t4-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h369 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Spaces.GapGrid.X) := propLogic14 (TopologyByExample.FullyT4Space TopologyByExample.Spaces.GapGrid.X) (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) fact217 h370
  exact h369

private theorem fact231 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h372 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.GapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h371 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic14 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.GapGrid.X) (ParacompactSpace TopologyByExample.Spaces.GapGrid.X) fact217 h372
  exact h371

private theorem fact232 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.Spaces.GapGrid.X := by
  have h374 : (Countable TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Countable TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.countable-implies-markov-rothberger» (X := X) : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.Spaces.GapGrid.X)
  have h373 : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.Spaces.GapGrid.X := propLogic3 (Countable TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.Spaces.GapGrid.X) fact193 h374
  exact h373

private theorem fact233 : ContractibleSpace TopologyByExample.ForkPower := inferInstance

private theorem fact234 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ForkPower) := by
  have h376 : (ContractibleSpace TopologyByExample.ForkPower) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ForkPower)) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : ContractibleSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ForkPower))
  have h375 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ForkPower) := propLogic3 (ContractibleSpace TopologyByExample.ForkPower) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ForkPower)) fact233 h376
  exact h375

private theorem fact235 : TopologyByExample.AnticompactSpace TopologyByExample.ForkPower := inferInstance

private theorem fact236 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower) := by
  have h380 : (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower)) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := X) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower))
  have h379 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower) := propLogic39 (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower) fact235 h380
  exact h379

private theorem fact237 : TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower := by
  have h384 : (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) → (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.anticompact-implies-well-filtered» (X := X) : TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower)
  have h383 : TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower := propLogic3 (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) fact235 h384
  exact h383

private theorem fact238 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ForkPower)) := fun h => h TopologyByExample.ForkPower.meagre

private theorem condition239 : Nonempty TopologyByExample.ForkPower := by
  have h386 : Nonempty TopologyByExample.ForkPower := inferInstance
  exact h386

private theorem fact240 : ¬(BaireSpace TopologyByExample.ForkPower) := by
  have h387 : Nonempty TopologyByExample.ForkPower := condition239
  have h388 : (BaireSpace TopologyByExample.ForkPower) → (¬ IsMeagre (Set.univ : Set TopologyByExample.ForkPower)) := by
    clear * - h387
    let X : Type _ := TopologyByExample.ForkPower
    let : Nonempty TopologyByExample.ForkPower := h387
    intro h1
    let : BaireSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.baire-nonempty-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set TopologyByExample.ForkPower))
  have h385 : ¬(BaireSpace TopologyByExample.ForkPower) := propLogic14 (BaireSpace TopologyByExample.ForkPower) (¬ IsMeagre (Set.univ : Set TopologyByExample.ForkPower)) fact238 h388
  exact h385

private theorem fact241 : ¬(LocallyCompactSpace TopologyByExample.ForkPower) := by
  have h389 : (LocallyCompactSpace TopologyByExample.ForkPower) → (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) → (BaireSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1 h2
    let : LocallyCompactSpace TopologyByExample.ForkPower := h1
    let : TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower := h2
    exact («conditional_rule.locally-compact-well-filtered-implies-baire» (X := X) : BaireSpace TopologyByExample.ForkPower)
  have h382 : ¬(LocallyCompactSpace TopologyByExample.ForkPower) := propLogic23 (BaireSpace TopologyByExample.ForkPower) (LocallyCompactSpace TopologyByExample.ForkPower) (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) fact237 fact240 h389
  exact h382

private theorem fact242 : ¬(AlexandrovDiscrete TopologyByExample.ForkPower) := by
  have h390 : (AlexandrovDiscrete TopologyByExample.ForkPower) → (LocallyCompactSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : AlexandrovDiscrete TopologyByExample.ForkPower := h1
    exact («conditional_rule.alexandrov-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ForkPower)
  have h381 : ¬(AlexandrovDiscrete TopologyByExample.ForkPower) := propLogic14 (AlexandrovDiscrete TopologyByExample.ForkPower) (LocallyCompactSpace TopologyByExample.ForkPower) fact241 h390
  exact h381

private theorem fact243 : ¬(SequentialSpace TopologyByExample.ForkPower) := by
  have h391 : (SequentialSpace TopologyByExample.ForkPower) → (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower)) → (AlexandrovDiscrete TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1 h2
    let : SequentialSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := X) (h2 := h2) : AlexandrovDiscrete TopologyByExample.ForkPower)
  have h378 : ¬(SequentialSpace TopologyByExample.ForkPower) := propLogic40 (AlexandrovDiscrete TopologyByExample.ForkPower) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ForkPower) (SequentialSpace TopologyByExample.ForkPower) fact236 fact242 h391
  exact h378

private theorem fact244 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.ForkPower) := by
  have h392 : (TopologyByExample.RadialMore.Weak TopologyByExample.ForkPower) → (SequentialSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.RadialMore.Weak TopologyByExample.ForkPower := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.ForkPower)
  have h377 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.ForkPower) := propLogic1 (SequentialSpace TopologyByExample.ForkPower) (TopologyByExample.RadialMore.Weak TopologyByExample.ForkPower) fact243 h392
  exact h377

private theorem fact245 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ForkPower) := by
  have h394 : (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) → (TopologyByExample.CoreCompactSpace TopologyByExample.ForkPower) → (LocallyCompactSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1 h2
    let : TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower := h1
    let : TopologyByExample.CoreCompactSpace TopologyByExample.ForkPower := h2
    exact («conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ForkPower)
  have h393 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ForkPower) := propLogic41 (TopologyByExample.CoreCompactSpace TopologyByExample.ForkPower) (LocallyCompactSpace TopologyByExample.ForkPower) (TopologyByExample.WellFilteredSpace TopologyByExample.ForkPower) fact237 fact241 h394
  exact h393

private theorem fact246 : SimplyConnectedSpace TopologyByExample.ForkPower := by
  have h397 : (ContractibleSpace TopologyByExample.ForkPower) → (SimplyConnectedSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : ContractibleSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.contractible-implies-simply-connected» (X := X) : SimplyConnectedSpace TopologyByExample.ForkPower)
  have h396 : SimplyConnectedSpace TopologyByExample.ForkPower := propLogic3 (ContractibleSpace TopologyByExample.ForkPower) (SimplyConnectedSpace TopologyByExample.ForkPower) fact233 h397
  exact h396

private theorem fact247 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ForkPower) := by
  have h398 : (SimplyConnectedSpace TopologyByExample.ForkPower) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ForkPower)) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : SimplyConnectedSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.simply-connected-implies-weakly-locally-simply-connected» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ForkPower))
  have h395 : TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ForkPower) := propLogic3 (SimplyConnectedSpace TopologyByExample.ForkPower) (TopologyByExample.LocalHomotopy.WeakLocalSimple (TopologyByExample.ForkPower)) fact246 h398
  exact h395

private theorem fact248 : ¬(∀ S : Set (Set TopologyByExample.ForkPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ForkPower.not_ccc

private theorem fact249 : TopologyByExample.PSpace TopologyByExample.ForkPower := inferInstance

private theorem fact250 : ¬(FirstCountableTopology TopologyByExample.ForkPower) := by
  have h401 : (FirstCountableTopology TopologyByExample.ForkPower) → (TopologyByExample.PSpace TopologyByExample.ForkPower) → (LocallyCompactSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.ForkPower := h1
    let : TopologyByExample.PSpace TopologyByExample.ForkPower := h2
    exact («conditional_rule.first-countable-p-space-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.ForkPower)
  have h400 : ¬(FirstCountableTopology TopologyByExample.ForkPower) := propLogic17 (FirstCountableTopology TopologyByExample.ForkPower) (LocallyCompactSpace TopologyByExample.ForkPower) (TopologyByExample.PSpace TopologyByExample.ForkPower) fact249 fact241 h401
  exact h400

private theorem fact251 : ¬(TopologyByExample.Develop.Developable TopologyByExample.ForkPower) := by
  have h402 : (TopologyByExample.Develop.Developable TopologyByExample.ForkPower) → (FirstCountableTopology TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.Develop.Developable TopologyByExample.ForkPower := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ForkPower)
  have h399 : ¬(TopologyByExample.Develop.Developable TopologyByExample.ForkPower) := propLogic14 (TopologyByExample.Develop.Developable TopologyByExample.ForkPower) (FirstCountableTopology TopologyByExample.ForkPower) fact250 h402
  exact h399

private theorem fact252 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower) := by
  have h404 : (ContractibleSpace TopologyByExample.ForkPower) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower)) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : ContractibleSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower))
  have h403 : TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower) := propLogic3 (ContractibleSpace TopologyByExample.ForkPower) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower)) fact233 h404
  exact h403

private theorem fact253 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ForkPower) := by
  have h407 : (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) → (WeaklyLocallyCompactSpace TopologyByExample.ForkPower) → (AlexandrovDiscrete TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1 h2
    let : TopologyByExample.AnticompactSpace TopologyByExample.ForkPower := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.ForkPower := h2
    exact («conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X := X) : AlexandrovDiscrete TopologyByExample.ForkPower)
  have h406 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ForkPower) := propLogic42 (AlexandrovDiscrete TopologyByExample.ForkPower) (TopologyByExample.AnticompactSpace TopologyByExample.ForkPower) (WeaklyLocallyCompactSpace TopologyByExample.ForkPower) fact235 fact242 h407
  exact h406

private theorem fact254 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ForkPower) := by
  have h408 : (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ForkPower) → (WeaklyLocallyCompactSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.ForkPower)
  have h405 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ForkPower) := propLogic14 (TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ForkPower) (WeaklyLocallyCompactSpace TopologyByExample.ForkPower) fact253 h408
  exact h405

private theorem fact255 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ForkPower) := by
  have h410 : (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower)) → (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ForkPower)) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ForkPower))
  have h409 : TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ForkPower) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible (TopologyByExample.ForkPower)) (TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.ForkPower)) fact252 h410
  exact h409

private theorem fact256 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ForkPower) := by
  have h412 : (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ForkPower) → (FirstCountableTopology TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ForkPower := h1
    exact («conditional_rule.sigma-locally-finite-base-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.ForkPower)
  have h411 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ForkPower) := propLogic1 (FirstCountableTopology TopologyByExample.ForkPower) (TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ForkPower) fact250 h412
  exact h411

private theorem fact257 : ¬(FrechetUrysohnSpace TopologyByExample.ForkPower) := by
  have h415 : (FrechetUrysohnSpace TopologyByExample.ForkPower) → (SequentialSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.ForkPower)
  have h414 : ¬(FrechetUrysohnSpace TopologyByExample.ForkPower) := propLogic14 (FrechetUrysohnSpace TopologyByExample.ForkPower) (SequentialSpace TopologyByExample.ForkPower) fact243 h415
  exact h414

private theorem fact258 : ¬(TopologyByExample.WSpace TopologyByExample.ForkPower) := by
  have h416 : (TopologyByExample.WSpace TopologyByExample.ForkPower) → (FrechetUrysohnSpace TopologyByExample.ForkPower) := by
    clear * -
    let X : Type _ := TopologyByExample.ForkPower
    intro h1
    let : TopologyByExample.WSpace TopologyByExample.ForkPower := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.ForkPower)
  have h413 : ¬(TopologyByExample.WSpace TopologyByExample.ForkPower) := propLogic1 (FrechetUrysohnSpace TopologyByExample.ForkPower) (TopologyByExample.WSpace TopologyByExample.ForkPower) fact257 h416
  exact h413

private theorem fact259 : FrechetUrysohnSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.instFrechetUrysohnSpace

private theorem fact260 : SequentialSpace TopologyByExample.CrossFan := by
  have h420 : (FrechetUrysohnSpace TopologyByExample.CrossFan) → (SequentialSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : FrechetUrysohnSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace TopologyByExample.CrossFan)
  have h419 : SequentialSpace TopologyByExample.CrossFan := propLogic3 (FrechetUrysohnSpace TopologyByExample.CrossFan) (SequentialSpace TopologyByExample.CrossFan) fact259 h420
  exact h419

private theorem fact261 : CompactlyGeneratedSpace TopologyByExample.CrossFan := by
  have h421 : (SequentialSpace TopologyByExample.CrossFan) → (CompactlyGeneratedSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : SequentialSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.sequential-implies-k2-space» (X := X) : CompactlyGeneratedSpace TopologyByExample.CrossFan)
  have h418 : CompactlyGeneratedSpace TopologyByExample.CrossFan := propLogic0 (CompactlyGeneratedSpace TopologyByExample.CrossFan) (SequentialSpace TopologyByExample.CrossFan) fact260 h421
  exact h418

private theorem fact262 : TopologyByExample.KCSquare TopologyByExample.CrossFan := TopologyByExample.CrossFan.instKCSquare

private theorem fact263 : TopologyByExample.KCSpace TopologyByExample.CrossFan := by
  have h424 : (TopologyByExample.KCSquare TopologyByExample.CrossFan) → (TopologyByExample.KCSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.KCSquare TopologyByExample.CrossFan := h1
    exact («conditional_rule.kc-square-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.CrossFan)
  have h423 : TopologyByExample.KCSpace TopologyByExample.CrossFan := propLogic0 (TopologyByExample.KCSpace TopologyByExample.CrossFan) (TopologyByExample.KCSquare TopologyByExample.CrossFan) fact262 h424
  exact h423

private theorem fact264 : TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan := by
  have h425 : (TopologyByExample.KCSpace TopologyByExample.CrossFan) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.kc-space-implies-weak-hausdorff» (X := X) : TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan)
  have h422 : TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan := propLogic3 (TopologyByExample.KCSpace TopologyByExample.CrossFan) (TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) fact263 h425
  exact h422

private theorem fact265 : CompactlyGeneratedSpace TopologyByExample.CrossFan ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan := by
  have h426 : (CompactlyGeneratedSpace TopologyByExample.CrossFan) → (TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) → (CompactlyGeneratedSpace TopologyByExample.CrossFan ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : CompactlyGeneratedSpace TopologyByExample.CrossFan := h1
    let : TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan := h2
    exact («conditional_rule.k2-space-weak-hausdorff-implies-cgwh» (X := X) : CompactlyGeneratedSpace TopologyByExample.CrossFan ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan)
  have h417 : CompactlyGeneratedSpace TopologyByExample.CrossFan ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan := propLogic5 (CompactlyGeneratedSpace TopologyByExample.CrossFan ∧ TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) (CompactlyGeneratedSpace TopologyByExample.CrossFan) (TopologyByExample.WeakHausdorffSpace TopologyByExample.CrossFan) fact261 fact264 h426
  exact h417

private theorem fact266 : ¬(T2Space TopologyByExample.CrossFan) := TopologyByExample.CrossFan.not_t2Space

private theorem fact267 : ¬(T25Space TopologyByExample.CrossFan) := by
  have h429 : (T25Space TopologyByExample.CrossFan) → (T2Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : T25Space TopologyByExample.CrossFan := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.CrossFan)
  have h428 : ¬(T25Space TopologyByExample.CrossFan) := propLogic1 (T2Space TopologyByExample.CrossFan) (T25Space TopologyByExample.CrossFan) fact266 h429
  exact h428

private theorem fact268 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CrossFan) := by
  have h430 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CrossFan) → (T25Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.CrossFan)
  have h427 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CrossFan) := propLogic14 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CrossFan) (T25Space TopologyByExample.CrossFan) fact267 h430
  exact h427

private theorem fact269 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan := by
  have h433 : (SequentialSpace TopologyByExample.CrossFan) → (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : SequentialSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan)
  have h432 : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan := propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) (SequentialSpace TopologyByExample.CrossFan) fact260 h433
  exact h432

private theorem fact270 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan := by
  have h436 : (TopologyByExample.KCSpace TopologyByExample.CrossFan) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan)
  have h435 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan := propLogic3 (TopologyByExample.KCSpace TopologyByExample.CrossFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) fact263 h436
  exact h435

private theorem fact271 : ¬(FirstCountableTopology TopologyByExample.CrossFan) := by
  have h437 : (FirstCountableTopology TopologyByExample.CrossFan) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) → (T2Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.CrossFan := h1
    let : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan := h2
    exact («conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := X) : T2Space TopologyByExample.CrossFan)
  have h434 : ¬(FirstCountableTopology TopologyByExample.CrossFan) := propLogic17 (FirstCountableTopology TopologyByExample.CrossFan) (T2Space TopologyByExample.CrossFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) fact270 fact266 h437
  exact h434

private theorem fact272 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.CrossFan) := by
  have h438 : (TopologyByExample.RadialMore.WellBased TopologyByExample.CrossFan) → (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) → (FirstCountableTopology TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.CrossFan := h1
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan := h2
    exact («conditional_rule.well-based-countable-tightness-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.CrossFan)
  have h431 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.CrossFan) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.CrossFan) (FirstCountableTopology TopologyByExample.CrossFan) (TopologyByExample.RadialMore.WellBased TopologyByExample.CrossFan) fact269 fact271 h438
  exact h431

private theorem fact273 : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CrossFan := TopologyByExample.CrossFan.finiteRank

private theorem fact274 : T1Space TopologyByExample.CrossFan := by
  have h443 : (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) → (T1Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.unique-sequential-limits-implies-t1» (X := X) : T1Space TopologyByExample.CrossFan)
  have h442 : T1Space TopologyByExample.CrossFan := propLogic0 (T1Space TopologyByExample.CrossFan) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CrossFan) fact270 h443
  exact h442

private theorem fact275 : TopologyByExample.ScatteredSpace TopologyByExample.CrossFan := TopologyByExample.MediumCluster1MainClosures.CrossFan.scatteredSpace

private theorem fact276 : T0Space TopologyByExample.CrossFan := by
  have h446 : (TopologyByExample.ScatteredSpace TopologyByExample.CrossFan) → (T0Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.scattered-implies-t0» (X := X) : T0Space TopologyByExample.CrossFan)
  have h445 : T0Space TopologyByExample.CrossFan := propLogic3 (TopologyByExample.ScatteredSpace TopologyByExample.CrossFan) (T0Space TopologyByExample.CrossFan) fact275 h446
  exact h445

private theorem fact277 : ¬(RegularSpace TopologyByExample.CrossFan) := by
  have h447 : (T0Space TopologyByExample.CrossFan) → (RegularSpace TopologyByExample.CrossFan) → (T25Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : T0Space TopologyByExample.CrossFan := h1
    let : RegularSpace TopologyByExample.CrossFan := h2
    exact («conditional_rule.t0-regular-implies-urysohn» (X := X) : T25Space TopologyByExample.CrossFan)
  have h444 : ¬(RegularSpace TopologyByExample.CrossFan) := propLogic16 (RegularSpace TopologyByExample.CrossFan) (T0Space TopologyByExample.CrossFan) (T25Space TopologyByExample.CrossFan) fact276 fact267 h447
  exact h444

private theorem fact278 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) := by
  have h448 : (T1Space TopologyByExample.CrossFan) → (TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) → (RegularSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : T1Space TopologyByExample.CrossFan := h1
    let : TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan := h2
    exact («conditional_rule.t1-pseudonormal-implies-regular» (X := X) : RegularSpace TopologyByExample.CrossFan)
  have h441 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) := propLogic41 (TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) (RegularSpace TopologyByExample.CrossFan) (T1Space TopologyByExample.CrossFan) fact274 fact277 h448
  exact h441

private theorem fact279 : ¬(NormalSpace TopologyByExample.CrossFan) := by
  have h449 : (NormalSpace TopologyByExample.CrossFan) → (TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : NormalSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.normal-implies-pseudonormal» (X := X) : TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan)
  have h440 : ¬(NormalSpace TopologyByExample.CrossFan) := propLogic14 (NormalSpace TopologyByExample.CrossFan) (TopologyByExample.PseudonormalSpace TopologyByExample.CrossFan) fact278 h449
  exact h440

private theorem fact280 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.CrossFan) := by
  have h450 : (TopologyByExample.UltranormalSpace TopologyByExample.CrossFan) → (NormalSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.UltranormalSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.ultranormal-implies-normal» (X := X) : NormalSpace TopologyByExample.CrossFan)
  have h439 : ¬(TopologyByExample.UltranormalSpace TopologyByExample.CrossFan) := propLogic1 (NormalSpace TopologyByExample.CrossFan) (TopologyByExample.UltranormalSpace TopologyByExample.CrossFan) fact279 h450
  exact h439

private theorem fact281 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.CrossFan) := by
  have h452 : (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.CrossFan) → (T2Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1
    let : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.CrossFan := h1
    exact («conditional_rule.go-space-implies-t2» (X := X) : T2Space TopologyByExample.CrossFan)
  have h451 : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.CrossFan) := propLogic14 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.CrossFan) (T2Space TopologyByExample.CrossFan) fact266 h452
  exact h451

private theorem fact282 : TotallyDisconnectedSpace TopologyByExample.CrossFan := by
  have h454 : (TopologyByExample.ScatteredSpace TopologyByExample.CrossFan) → (T1Space TopologyByExample.CrossFan) → (TotallyDisconnectedSpace TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.CrossFan := h1
    let : T1Space TopologyByExample.CrossFan := h2
    exact («conditional_rule.scattered-t1-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.CrossFan)
  have h453 : TotallyDisconnectedSpace TopologyByExample.CrossFan := propLogic13 (TopologyByExample.ScatteredSpace TopologyByExample.CrossFan) (T1Space TopologyByExample.CrossFan) (TotallyDisconnectedSpace TopologyByExample.CrossFan) fact275 fact274 h454
  exact h453

private theorem fact283 : ¬(R1Space TopologyByExample.CrossFan) := by
  have h456 : (R1Space TopologyByExample.CrossFan) → (T0Space TopologyByExample.CrossFan) → (T2Space TopologyByExample.CrossFan) := by
    clear * -
    let X : Type _ := TopologyByExample.CrossFan
    intro h1 h2
    let : R1Space TopologyByExample.CrossFan := h1
    let : T0Space TopologyByExample.CrossFan := h2
    exact («conditional_rule.r1-t0-implies-t2» (X := X) : T2Space TopologyByExample.CrossFan)
  have h455 : ¬(R1Space TopologyByExample.CrossFan) := propLogic22 (R1Space TopologyByExample.CrossFan) (T0Space TopologyByExample.CrossFan) (T2Space TopologyByExample.CrossFan) fact276 fact266 h456
  exact h455

private theorem fact284 : SecondCountableTopology TopologyByExample.CompactComplement := TopologyByExample.CompactComplement.instSecondCountableTopology

private theorem fact285 : FirstCountableTopology TopologyByExample.CompactComplement := by
  have h458 : (SecondCountableTopology TopologyByExample.CompactComplement) → (FirstCountableTopology TopologyByExample.CompactComplement) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactComplement
    intro h1
    let : SecondCountableTopology TopologyByExample.CompactComplement := h1
    exact («conditional_rule.second-countable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.CompactComplement)
  have h457 : FirstCountableTopology TopologyByExample.CompactComplement := propLogic0 (FirstCountableTopology TopologyByExample.CompactComplement) (SecondCountableTopology TopologyByExample.CompactComplement) fact284 h458
  exact h457

private theorem fact286 : ¬(TopologyByExample.CompactTests.KThree TopologyByExample.CompactComplement) := TopologyByExample.CompactTests.complement_not_three

private theorem fact287 : FrechetUrysohnSpace TopologyByExample.CompactComplement := by
  have h460 : (FirstCountableTopology TopologyByExample.CompactComplement) → (FrechetUrysohnSpace TopologyByExample.CompactComplement) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactComplement
    intro h1
    let : FirstCountableTopology TopologyByExample.CompactComplement := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.CompactComplement)
  have h459 : FrechetUrysohnSpace TopologyByExample.CompactComplement := propLogic3 (FirstCountableTopology TopologyByExample.CompactComplement) (FrechetUrysohnSpace TopologyByExample.CompactComplement) fact285 h460
  exact h459

private theorem fact288 : CompactSpace TopologyByExample.CompactComplement := TopologyByExample.CompactComplement.instCompactSpace

private theorem fact289 : TopologyByExample.CompactTests.KOmega false TopologyByExample.CompactComplement := by
  have h462 : (CompactSpace TopologyByExample.CompactComplement) → (TopologyByExample.CompactTests.KOmega false TopologyByExample.CompactComplement) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactComplement
    intro h1
    let : CompactSpace TopologyByExample.CompactComplement := h1
    exact («conditional_rule.compact-implies-k-omega-1-space» (X := X) : TopologyByExample.CompactTests.KOmega false TopologyByExample.CompactComplement)
  have h461 : TopologyByExample.CompactTests.KOmega false TopologyByExample.CompactComplement := propLogic3 (CompactSpace TopologyByExample.CompactComplement) (TopologyByExample.CompactTests.KOmega false TopologyByExample.CompactComplement) fact288 h462
  exact h461

private theorem fact290 : TopologyByExample.RadialMore.Weak TopologyByExample.CompactComplement := by
  have h464 : (FirstCountableTopology TopologyByExample.CompactComplement) → (TopologyByExample.RadialMore.Weak TopologyByExample.CompactComplement) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactComplement
    intro h1
    let : FirstCountableTopology TopologyByExample.CompactComplement := h1
    exact («conditional_rule.first-countable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak TopologyByExample.CompactComplement)
  have h463 : TopologyByExample.RadialMore.Weak TopologyByExample.CompactComplement := propLogic3 (FirstCountableTopology TopologyByExample.CompactComplement) (TopologyByExample.RadialMore.Weak TopologyByExample.CompactComplement) fact285 h464
  exact h463

private theorem fact291 : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_cwComplexSpace

private theorem fact292 : CompactSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_compactSpace

private theorem fact293 : TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick := by
  have h468 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (CompactSpace TopologyByExample.RP3Stick) → (TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : CompactSpace TopologyByExample.RP3Stick := h2
    exact («conditional_rule.cw-complex-compact-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick)
  have h467 : TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick := propLogic44 (CompactSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick) fact291 fact292 h468
  exact h467

private theorem fact294 : TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick := by
  have h470 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (CompactSpace TopologyByExample.RP3Stick) → (TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : CompactSpace TopologyByExample.RP3Stick := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick)
  have h469 : TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick := propLogic44 (CompactSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick) fact291 fact292 h470
  exact h469

private theorem fact295 : SecondCountableTopology TopologyByExample.RP3Stick := by
  have h471 : (TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick) → (TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick) → (SecondCountableTopology TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.RP3Stick)
  have h466 : SecondCountableTopology TopologyByExample.RP3Stick := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.RP3Stick) (SecondCountableTopology TopologyByExample.RP3Stick) (TopologicalSpace.SeparableSpace TopologyByExample.RP3Stick) fact293 fact294 h471
  exact h466

private theorem fact296 : T2Space TopologyByExample.RP3Stick := by
  have h475 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (T2Space TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space TopologyByExample.RP3Stick)
  have h474 : T2Space TopologyByExample.RP3Stick := propLogic3 (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (T2Space TopologyByExample.RP3Stick) fact291 h475
  exact h474

private theorem fact297 : T1Space TopologyByExample.RP3Stick := by
  have h476 : (T2Space TopologyByExample.RP3Stick) → (T1Space TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1
    let : T2Space TopologyByExample.RP3Stick := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RP3Stick)
  have h473 : T1Space TopologyByExample.RP3Stick := propLogic0 (T1Space TopologyByExample.RP3Stick) (T2Space TopologyByExample.RP3Stick) fact296 h476
  exact h473

private theorem fact298 : T0Space TopologyByExample.RP3Stick := by
  have h477 : (T1Space TopologyByExample.RP3Stick) → (T0Space TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1
    let : T1Space TopologyByExample.RP3Stick := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.RP3Stick)
  have h472 : T0Space TopologyByExample.RP3Stick := propLogic0 (T0Space TopologyByExample.RP3Stick) (T1Space TopologyByExample.RP3Stick) fact297 h477
  exact h472

private theorem fact299 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_eulerCharacteristicZero

private theorem condition300 : Nonempty TopologyByExample.RP3Stick := by
  have h480 : Nonempty TopologyByExample.RP3Stick := inferInstance
  exact h480

private theorem fact301 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) := by
  have h481 : Nonempty TopologyByExample.RP3Stick := condition300
  have h482 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) → (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick)) := by
    clear * - h481
    let X : Type _ := TopologyByExample.RP3Stick
    let : Nonempty TopologyByExample.RP3Stick := h481
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick := h1
    exact («conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := X) : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick))
  have h479 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) := propLogic45 (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) fact299 h482
  exact h479

private theorem fact302 : ¬(Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum) := by
  have h483 : (T2Space TopologyByExample.RP3Stick) → (Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2
    let : T2Space TopologyByExample.RP3Stick := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick)
  have h478 : ¬(Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum) := propLogic16 (Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum) (T2Space TopologyByExample.RP3Stick) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RP3Stick) fact296 fact301 h483
  exact h478

private theorem fact303 : Cardinal.mk TopologyByExample.RP3Stick = Cardinal.continuum := by
  have h484 : (SecondCountableTopology TopologyByExample.RP3Stick) → (T0Space TopologyByExample.RP3Stick) → (¬(Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.RP3Stick = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2 h3
    let : SecondCountableTopology TopologyByExample.RP3Stick := h1
    let : T0Space TopologyByExample.RP3Stick := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk TopologyByExample.RP3Stick = Cardinal.continuum)
  have h465 : Cardinal.mk TopologyByExample.RP3Stick = Cardinal.continuum := propLogic46 (Cardinal.mk TopologyByExample.RP3Stick = Cardinal.continuum) (Cardinal.mk TopologyByExample.RP3Stick < Cardinal.continuum) (SecondCountableTopology TopologyByExample.RP3Stick) (T0Space TopologyByExample.RP3Stick) fact295 fact298 fact302 h484
  exact h465

private theorem fact304 : PreconnectedSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_preconnectedSpace

private theorem fact305 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finiteFundamentalGroup

private theorem fact306 : ¬(Subsingleton TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_subsingleton

private theorem fact307 : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_simplyConnected

private theorem fact308 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := by
  have h486 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (PreconnectedSpace TopologyByExample.RP3Stick) → (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) → (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) → (¬(Subsingleton TopologyByExample.RP3Stick)) → (SimplyConnectedSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2 h3 h4 h5
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : PreconnectedSpace TopologyByExample.RP3Stick := h2
    let : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := h3
    let : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick := h4
    exact («conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» (X := X) (h5 := h5) : SimplyConnectedSpace TopologyByExample.RP3Stick)
  have h485 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := propLogic47 (PreconnectedSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) (SimplyConnectedSpace TopologyByExample.RP3Stick) (Subsingleton TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) fact291 fact304 fact305 fact306 fact307 h486
  exact h485

private theorem fact309 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_abelianFundamentalGroup

private theorem fact310 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) := by
  have h488 : (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) → (PreconnectedSpace TopologyByExample.RP3Stick) → (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) → (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) → (¬(Subsingleton TopologyByExample.RP3Stick)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) := by
    clear * -
    let X : Type _ := TopologyByExample.RP3Stick
    intro h1 h2 h3 h4 h5
    let : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := h1
    let : PreconnectedSpace TopologyByExample.RP3Stick := h2
    let : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := h3
    let : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick := h4
    exact («conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := X) (h5 := h5) : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick)
  have h487 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) := propLogic48 (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) (PreconnectedSpace TopologyByExample.RP3Stick) (TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick) (Subsingleton TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) fact291 fact304 fact309 fact306 fact308 h488
  exact h487

private theorem fact311 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) := by
  have h491 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h491
  have h492 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h491
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h492
  have h493 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h493
  have h494 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h494
  have h495 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h491
    let h_nonempty := h492
    let h_no_bot := h493
    let h_countable := h494
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  have h490 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h491
    let h_nonempty := h492
    let h_no_bot := h493
    let h_countable := h494
    let h_countable_coinitial := h495
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
  exact h490

private theorem condition312 : Nonempty (WithTopology Bool ⊤) := by
  have h497 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h497
  have h496 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h497
    exact (inferInstance))
  exact h496

private theorem fact313 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := by
  have h498 : Nonempty (WithTopology Bool ⊤) := condition312
  have h499 : (((TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)))) := by
    clear * - h498
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h498
    exact («conditional_rule.product-countably-metacompact-first-factor» (X := X) (Y := Y) : ((TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ))))
  have h489 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := propLogic49 (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) fact311 h499
  exact h489

private theorem fact314 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) := by
  have h504 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
  exact h504

private theorem fact315 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) := by
  have h505 : (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ)) → (PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ)) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    intro h1
    let : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) := h1
    exact («conditional_rule.hereditarily-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ))
  have h503 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) := propLogic3 (TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ)) (PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ)) fact314 h505
  exact h503

private theorem fact316 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) := by
  have h508 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h508
  have h507 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h508
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
  exact h507

private theorem fact317 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) := by
  have h510 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h510
  have h509 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h510
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
  exact h509

private theorem fact318 : TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ) := by
  have h511 : (TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ)) → (¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ))) → (Subsingleton (Topology.WithUpper ℕᵒᵈ)) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    intro h1 h2
    let : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) := h1
    exact («conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton (Topology.WithUpper ℕᵒᵈ))
  have h506 : TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ) := propLogic50 (TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ)) (TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ)) (Subsingleton (Topology.WithUpper ℕᵒᵈ)) fact316 fact317 h511
  exact h506

private theorem fact319 : ContractibleSpace (Topology.WithUpper ℕᵒᵈ) := by
  have h512 : (PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ)) → (TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ)) → (ContractibleSpace (Topology.WithUpper ℕᵒᵈ)) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    intro h1 h2
    let : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) := h1
    let : TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-contractible» (X := X) : ContractibleSpace (Topology.WithUpper ℕᵒᵈ))
  have h502 : ContractibleSpace (Topology.WithUpper ℕᵒᵈ) := propLogic7 (ContractibleSpace (Topology.WithUpper ℕᵒᵈ)) (TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℕᵒᵈ)) (PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ)) fact315 fact318 h512
  exact h502

private theorem fact320 : CompactSpace (WithTopology Bool ⊤) := by
  have h514 : CompactSpace (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h514

private theorem fact321 : IndiscreteTopology (WithTopology Bool ⊤) := by
  have h516 : IndiscreteTopology (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
  exact h516

private theorem fact322 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := by
  have h517 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤))
  have h515 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := propLogic3 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact321 h517
  exact h515

private theorem fact323 : ContractibleSpace (WithTopology Bool ⊤) := by
  have h518 : Nonempty (WithTopology Bool ⊤) := condition312
  have h519 : (CompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) → (ContractibleSpace (WithTopology Bool ⊤)) := by
    clear * - h518
    let X : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h518
    intro h1 h2
    let : CompactSpace (WithTopology Bool ⊤) := h1
    let : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := X) : ContractibleSpace (WithTopology Bool ⊤))
  have h513 : ContractibleSpace (WithTopology Bool ⊤) := propLogic4 (CompactSpace (WithTopology Bool ⊤)) (ContractibleSpace (WithTopology Bool ⊤)) (TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤)) fact320 fact322 h519
  exact h513

private theorem fact324 : ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by
  have h520 : ((ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) ↔ (ContractibleSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (ContractibleSpace (WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    let Y : Type _ := WithTopology Bool ⊤
    exact («conditional_rule.product-contractible» (X := X) (Y := Y) : (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) ↔ (ContractibleSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (ContractibleSpace (WithTopology Bool ⊤)))
  have h501 : ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := propLogic51 (ContractibleSpace (Topology.WithUpper ℕᵒᵈ)) (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (ContractibleSpace (WithTopology Bool ⊤)) fact319 fact323 h520
  exact h501

private theorem fact325 : TopologyByExample.LocalHomotopy.WeakContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := by
  have h521 : (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.WeakContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
  have h500 : TopologyByExample.LocalHomotopy.WeakContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := propLogic3 (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (TopologyByExample.LocalHomotopy.WeakContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) fact324 h521
  exact h500

private theorem fact326 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) := by
  have h524 : (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) → (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    intro h1
    let : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ) := h1
    exact («conditional_rule.countably-paracompact-implies-countably-metacompact» (X := X) : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ))
  have h523 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) := propLogic1 (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) fact311 h524
  exact h523

private theorem fact327 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := by
  have h525 : Nonempty (WithTopology Bool ⊤) := condition312
  have h526 : (((TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)))) := by
    clear * - h525
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithTopology Bool ⊤) := h525
    exact («conditional_rule.product-countably-paracompact-first-factor» (X := X) (Y := Y) : ((TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ))))
  have h522 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := propLogic49 (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) (TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) fact326 h526
  exact h522

private theorem fact328 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := by
  have h529 : (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) → (TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤
    intro h1
    let : ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := h1
    exact («conditional_rule.contractible-implies-weakly-locally-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
  have h528 : TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := propLogic3 (ContractibleSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) fact324 h529
  exact h528

private theorem fact329 : TopologyByExample.LocalHomotopy.SemiContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := by
  have h530 : (TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) → (TopologyByExample.LocalHomotopy.SemiContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤
    intro h1
    exact («conditional_rule.weakly-locally-contractible-implies-semilocally-contractible» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.SemiContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
  have h527 : TopologyByExample.LocalHomotopy.SemiContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) := propLogic0 (TopologyByExample.LocalHomotopy.SemiContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) (TopologyByExample.LocalHomotopy.WeakLocalContractible ((Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤))) fact328 h530
  exact h527

private theorem fact330 : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space := TopologyByExample.WeakHilbert.injectivelyPathConnectedSpace

private theorem fact331 : TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space := TopologyByExample.WeakHilbert.submetrizableSpace

private theorem fact332 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space := by
  have h535 : (TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space) → (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.submetrizable-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space)
  have h534 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space) fact331 h535
  exact h534

private theorem fact333 : T25Space TopologyByExample.WeakHilbert.Space := by
  have h536 : (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space) → (T25Space TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.functionally-hausdorff-implies-urysohn» (X := X) : T25Space TopologyByExample.WeakHilbert.Space)
  have h533 : T25Space TopologyByExample.WeakHilbert.Space := propLogic3 (TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WeakHilbert.Space) (T25Space TopologyByExample.WeakHilbert.Space) fact332 h536
  exact h533

private theorem fact334 : T2Space TopologyByExample.WeakHilbert.Space := by
  have h537 : (T25Space TopologyByExample.WeakHilbert.Space) → (T2Space TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : T25Space TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.urysohn-implies-t2» (X := X) : T2Space TopologyByExample.WeakHilbert.Space)
  have h532 : T2Space TopologyByExample.WeakHilbert.Space := propLogic0 (T2Space TopologyByExample.WeakHilbert.Space) (T25Space TopologyByExample.WeakHilbert.Space) fact333 h537
  exact h532

private theorem fact335 : TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space := by
  have h538 : (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space) → (T2Space TopologyByExample.WeakHilbert.Space) → (TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1 h2
    let : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space := h1
    let : T2Space TopologyByExample.WeakHilbert.Space := h2
    exact («conditional_rule.arc-connected-t2-implies-embedded-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space)
  have h531 : TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space := propLogic4 (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WeakHilbert.Space) (TopologyByExample.ArcConnectedSpace TopologyByExample.WeakHilbert.Space) (T2Space TopologyByExample.WeakHilbert.Space) fact330 fact334 h538
  exact h531

private theorem fact336 : ¬(SequentialSpace TopologyByExample.WeakHilbert.Space) := TopologyByExample.WeakHilbert.not_sequentialSpace

private theorem fact337 : ¬(CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) := by
  have h540 : (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) → (TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space) → (SequentialSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1 h2
    let : CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space := h1
    let : TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space := h2
    exact («conditional_rule.k1-space-submetrizable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.WeakHilbert.Space)
  have h539 : ¬(CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) := propLogic17 (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) (SequentialSpace TopologyByExample.WeakHilbert.Space) (TopologyByExample.SubmetrizableSpace TopologyByExample.WeakHilbert.Space) fact331 fact336 h540
  exact h539

private theorem fact338 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.WeakHilbert.Space) := by
  have h542 : (TopologyByExample.CompactTests.KOmega false TopologyByExample.WeakHilbert.Space) → (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    exact («conditional_rule.k-omega-1-space-implies-k1-space» (X := X) (h1 := h1) : CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space)
  have h541 : ¬(TopologyByExample.CompactTests.KOmega false TopologyByExample.WeakHilbert.Space) := propLogic14 (TopologyByExample.CompactTests.KOmega false TopologyByExample.WeakHilbert.Space) (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) fact337 h542
  exact h541

private theorem fact339 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.WeakHilbert.Space := TopologyByExample.CompactTests.weakHilbert

private theorem fact340 : ¬(CompactlyGeneratedSpace TopologyByExample.WeakHilbert.Space) := by
  have h544 : (CompactlyGeneratedSpace TopologyByExample.WeakHilbert.Space) → (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : CompactlyGeneratedSpace TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.k2-space-implies-k1-space» (X := X) : CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space)
  have h543 : ¬(CompactlyGeneratedSpace TopologyByExample.WeakHilbert.Space) := propLogic1 (CompactlyCoherentSpace TopologyByExample.WeakHilbert.Space) (CompactlyGeneratedSpace TopologyByExample.WeakHilbert.Space) fact337 h544
  exact h543

private theorem fact341 : TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space := TopologyByExample.vectorTopology

private theorem fact342 : ContractibleSpace TopologyByExample.WeakHilbert.Space := by
  have h547 : (TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space) → (ContractibleSpace TopologyByExample.WeakHilbert.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.real-tvs-topology-implies-contractible» (X := X) : ContractibleSpace TopologyByExample.WeakHilbert.Space)
  have h546 : ContractibleSpace TopologyByExample.WeakHilbert.Space := propLogic0 (ContractibleSpace TopologyByExample.WeakHilbert.Space) (TopologyByExample.RealVectorTopologySpace TopologyByExample.WeakHilbert.Space) fact341 h547
  exact h546

private theorem fact343 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.WeakHilbert.Space) := by
  have h548 : (ContractibleSpace TopologyByExample.WeakHilbert.Space) → (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.WeakHilbert.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.WeakHilbert.Space
    intro h1
    let : ContractibleSpace TopologyByExample.WeakHilbert.Space := h1
    exact («conditional_rule.contractible-implies-weakly-contractible» (X := X) : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.WeakHilbert.Space))
  have h545 : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.WeakHilbert.Space) := propLogic3 (ContractibleSpace TopologyByExample.WeakHilbert.Space) (TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.WeakHilbert.Space)) fact342 h548
  exact h545

private theorem fact344 : ¬(Subsingleton (WithTopology Bool ⊤)) := by
  have h553 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h553
  have h552 : ¬(Subsingleton (WithTopology Bool ⊤)) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h553
    exact (not_subsingleton X))
  exact h552

private theorem fact345 : ¬(T0Space (WithTopology Bool ⊤)) := by
  have h554 : (IndiscreteTopology (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    let : T0Space (WithTopology Bool ⊤) := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h551 : ¬(T0Space (WithTopology Bool ⊤)) := propLogic10 (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact321 fact344 h554
  exact h551

private theorem fact346 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := by
  have h555 : (TopologyByExample.DSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.DSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.d-space-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h550 : ¬(TopologyByExample.DSpace (WithTopology Bool ⊤)) := propLogic14 (TopologyByExample.DSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact345 h555
  exact h550

private theorem condition347 : Nonempty (WithDiscreteTopology ℝ) := by
  have h557 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h557
  have h558 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h557
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h558
  have h556 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h557
    let h_infinite := h558
    exact (inferInstance))
  exact h556

private theorem fact348 : ¬(TopologyByExample.DSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h559 : Nonempty (WithDiscreteTopology ℝ) := condition347
  have h560 : Nonempty (WithTopology Bool ⊤) := condition312
  have h561 : ((TopologyByExample.DSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithTopology Bool ⊤))) := by
    clear * - h559 h560
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h559
    let : Nonempty (WithTopology Bool ⊤) := h560
    exact («conditional_rule.product-d-space» (X := X) (Y := Y) : (TopologyByExample.DSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (WithTopology Bool ⊤)))
  have h549 : ¬(TopologyByExample.DSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic52 (TopologyByExample.DSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.DSpace (WithDiscreteTopology ℝ)) (TopologyByExample.DSpace (WithTopology Bool ⊤)) fact346 h561
  exact h549

private theorem fact349 : DiscreteTopology (WithDiscreteTopology ℝ) := by
  have h566 : DiscreteTopology (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h566

private theorem fact350 : ExtremallyDisconnected (WithDiscreteTopology ℝ) := by
  have h567 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (ExtremallyDisconnected (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (WithDiscreteTopology ℝ))
  have h565 : ExtremallyDisconnected (WithDiscreteTopology ℝ) := propLogic3 (DiscreteTopology (WithDiscreteTopology ℝ)) (ExtremallyDisconnected (WithDiscreteTopology ℝ)) fact349 h567
  exact h565

private theorem fact351 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := by
  have h570 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ))
  have h569 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := propLogic3 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) fact349 h570
  exact h569

private theorem fact352 : T2Space (WithDiscreteTopology ℝ) := by
  have h571 : (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) → (T2Space (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (WithDiscreteTopology ℝ))
  have h568 : T2Space (WithDiscreteTopology ℝ) := propLogic3 (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact351 h571
  exact h568

private theorem fact353 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := by
  have h572 : (ExtremallyDisconnected (WithDiscreteTopology ℝ)) → (T2Space (WithDiscreteTopology ℝ)) → (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : ExtremallyDisconnected (WithDiscreteTopology ℝ) := h1
    let : T2Space (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := X) : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ))
  have h564 : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := propLogic4 (ExtremallyDisconnected (WithDiscreteTopology ℝ)) (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) (T2Space (WithDiscreteTopology ℝ)) fact350 fact352 h572
  exact h564

private theorem fact354 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := by
  have h574 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ))
  have h573 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := propLogic3 (DiscreteTopology (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) fact349 h574
  exact h573

private theorem fact355 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) := by
  have h575 : (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) := h2
    exact («conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ))
  have h563 : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) := propLogic7 (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) (TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ)) (TopologyByExample.SequentiallyDiscreteSpace (WithDiscreteTopology ℝ)) fact353 fact354 h575
  exact h563

private theorem fact356 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion

private theorem fact357 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := by
  have h579 : (TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) → (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := h1
    exact («conditional_rule.dispersion-point-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤))
  have h578 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) (TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤)) fact356 h579
  exact h578

private theorem fact358 : Finite (WithTopology Bool ⊤) := by
  have h580 : (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) → (¬(T0Space (WithTopology Bool ⊤))) → (Finite (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.biconnected-not-t0-implies-finite» (X := X) (h2 := h2) : Finite (WithTopology Bool ⊤))
  have h577 : Finite (WithTopology Bool ⊤) := propLogic53 (TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤)) (Finite (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact357 fact345 h580
  exact h577

private theorem fact359 : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤) := by
  have h581 : (Finite (WithTopology Bool ⊤)) → (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : Finite (WithTopology Bool ⊤) := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤))
  have h576 : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤) := propLogic0 (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) (Finite (WithTopology Bool ⊤)) fact358 h581
  exact h576

private theorem fact360 : TopologyByExample.AnticompactSpace TopologyByExample.DoubledDiscreteReals.Space := by
  have h582 : (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) → (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.AnticompactSpace TopologyByExample.DoubledDiscreteReals.Space) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) := h1
    let : TopologyByExample.AnticompactSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-anticompact.forward» (X := X) (Y := Y) : TopologyByExample.AnticompactSpace TopologyByExample.DoubledDiscreteReals.Space)
  have h562 : TopologyByExample.AnticompactSpace TopologyByExample.DoubledDiscreteReals.Space := propLogic5 (TopologyByExample.AnticompactSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ)) (TopologyByExample.AnticompactSpace (WithTopology Bool ⊤)) fact355 fact359 h582
  exact h562

private theorem fact361 : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ) := by
  have h585 : (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) → (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.metrizable-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ))
  have h584 : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ) := propLogic3 (TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ)) (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) fact351 h585
  exact h584

private theorem fact362 : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := by
  have h588 : (IndiscreteTopology (WithTopology Bool ⊤)) → (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-implies-partition-topology» (X := X) : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤))
  have h587 : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := propLogic3 (IndiscreteTopology (WithTopology Bool ⊤)) (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) fact321 h588
  exact h587

private theorem fact363 : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := by
  have h589 : (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) → (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.partition-topology-implies-pseudometrizable» (X := X) : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤))
  have h586 : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := propLogic3 (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) fact362 h589
  exact h586

private theorem fact364 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.DoubledDiscreteReals.Space := by
  have h590 : (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) → (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) → (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ) := h1
    let : TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.product-pseudometrizable.forward» (X := X) (Y := Y) : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.DoubledDiscreteReals.Space)
  have h583 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.DoubledDiscreteReals.Space := propLogic5 (TopologicalSpace.PseudoMetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologicalSpace.PseudoMetrizableSpace (WithDiscreteTopology ℝ)) (TopologicalSpace.PseudoMetrizableSpace (WithTopology Bool ⊤)) fact361 fact363 h590
  exact h583

private theorem fact365 : ¬(Countable (WithDiscreteTopology ℝ)) := by
  have h597 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h597
  have h596 : ¬(Countable (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h597
    exact (not_countable))
  exact h596

private theorem fact366 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  have h598 : (DiscreteTopology (WithDiscreteTopology ℝ)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (Countable (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1 h2
    let : DiscreteTopology (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.discrete-countable-extent-implies-countable» (X := X) (h2 := h2) : Countable (WithDiscreteTopology ℝ))
  have h595 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := propLogic8 (Countable (WithDiscreteTopology ℝ)) (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (DiscreteTopology (WithDiscreteTopology ℝ)) fact349 fact365 h598
  exact h595

private theorem fact367 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) := by
  have h599 : (LindelofSpace (WithDiscreteTopology ℝ)) → (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : LindelofSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.lindelof-implies-countable-extent» (X := X) : ∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
  have h594 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) := propLogic1 (∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (LindelofSpace (WithDiscreteTopology ℝ)) fact366 h599
  exact h594

private theorem fact368 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) := by
  have h600 : (SigmaCompactSpace (WithDiscreteTopology ℝ)) → (LindelofSpace (WithDiscreteTopology ℝ)) := by
    clear * -
    let X : Type _ := WithDiscreteTopology ℝ
    intro h1
    let : SigmaCompactSpace (WithDiscreteTopology ℝ) := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace (WithDiscreteTopology ℝ))
  have h593 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) := propLogic1 (LindelofSpace (WithDiscreteTopology ℝ)) (SigmaCompactSpace (WithDiscreteTopology ℝ)) fact367 h600
  exact h593

private theorem fact369 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h601 : Nonempty (WithDiscreteTopology ℝ) := condition347
  have h602 : Nonempty (WithTopology Bool ⊤) := condition312
  have h603 : ((SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (SigmaCompactSpace (WithDiscreteTopology ℝ)) ∧ (SigmaCompactSpace (WithTopology Bool ⊤))) := by
    clear * - h601 h602
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h601
    let : Nonempty (WithTopology Bool ⊤) := h602
    exact («conditional_rule.product-sigma-compact» (X := X) (Y := Y) : (SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (SigmaCompactSpace (WithDiscreteTopology ℝ)) ∧ (SigmaCompactSpace (WithTopology Bool ⊤)))
  have h592 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic54 (SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) (SigmaCompactSpace (WithDiscreteTopology ℝ)) (SigmaCompactSpace (WithTopology Bool ⊤)) fact368 h603
  exact h592

private theorem fact370 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.DoubledDiscreteReals.Space) := by
  have h604 : (TopologyByExample.CompactTests.Hemicompact TopologyByExample.DoubledDiscreteReals.Space) → (SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubledDiscreteReals.Space
    intro h1
    let : TopologyByExample.CompactTests.Hemicompact TopologyByExample.DoubledDiscreteReals.Space := h1
    exact («conditional_rule.hemicompact-implies-sigma-compact» (X := X) : SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space)
  have h591 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.DoubledDiscreteReals.Space) := propLogic14 (TopologyByExample.CompactTests.Hemicompact TopologyByExample.DoubledDiscreteReals.Space) (SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) fact369 h604
  exact h591

private theorem fact371 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := by
  have h607 : (TopologyByExample.TDSpace (WithTopology Bool ⊤)) → (T0Space (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.TDSpace (WithTopology Bool ⊤) := h1
    exact («conditional_rule.t-d-implies-t0» (X := X) : T0Space (WithTopology Bool ⊤))
  have h606 : ¬(TopologyByExample.TDSpace (WithTopology Bool ⊤)) := propLogic14 (TopologyByExample.TDSpace (WithTopology Bool ⊤)) (T0Space (WithTopology Bool ⊤)) fact345 h607
  exact h606

private theorem fact372 : ¬(TopologyByExample.TDSpace TopologyByExample.DoubledDiscreteReals.Space) := by
  have h608 : Nonempty (WithDiscreteTopology ℝ) := condition347
  have h609 : Nonempty (WithTopology Bool ⊤) := condition312
  have h610 : ((TopologyByExample.TDSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.TDSpace (WithTopology Bool ⊤))) := by
    clear * - h608 h609
    let X : Type _ := WithDiscreteTopology ℝ
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty (WithDiscreteTopology ℝ) := h608
    let : Nonempty (WithTopology Bool ⊤) := h609
    exact («conditional_rule.product-t-d» (X := X) (Y := Y) : (TopologyByExample.TDSpace TopologyByExample.DoubledDiscreteReals.Space) ↔ (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) ∧ (TopologyByExample.TDSpace (WithTopology Bool ⊤)))
  have h605 : ¬(TopologyByExample.TDSpace TopologyByExample.DoubledDiscreteReals.Space) := propLogic52 (TopologyByExample.TDSpace TopologyByExample.DoubledDiscreteReals.Space) (TopologyByExample.TDSpace (WithDiscreteTopology ℝ)) (TopologyByExample.TDSpace (WithTopology Bool ⊤)) fact371 h610
  exact h605

private theorem fact373 : Countable TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.countable

private theorem fact374 : T1Space TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.t1Space

private theorem fact375 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space := by
  have h613 : (Countable TopologyByExample.NoetherianMAD.Space) → (T1Space TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1 h2
    let : Countable TopologyByExample.NoetherianMAD.Space := h1
    let : T1Space TopologyByExample.NoetherianMAD.Space := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h612 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space := propLogic13 (Countable TopologyByExample.NoetherianMAD.Space) (T1Space TopologyByExample.NoetherianMAD.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) fact373 fact374 h613
  exact h612

private theorem fact376 : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.NoetherianMAD.not_sequentialSpace

private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) := by
  have h616 : (Countable TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) → (SequentialSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1 h2
    let : Countable TopologyByExample.NoetherianMAD.Space := h1
    let : TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space := h2
    exact («conditional_rule.countable-scott-implies-sequential» (X := X) : SequentialSpace TopologyByExample.NoetherianMAD.Space)
  have h615 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) := propLogic2 (Countable TopologyByExample.NoetherianMAD.Space) (TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) (SequentialSpace TopologyByExample.NoetherianMAD.Space) fact373 fact376 h616
  exact h615

private theorem fact378 : ¬(Finite TopologyByExample.NoetherianMAD.Space) := by
  have h617 : (Finite TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    let : Finite TopologyByExample.NoetherianMAD.Space := h1
    exact («conditional_rule.finite-implies-scott» (X := X) : TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space)
  have h614 : ¬(Finite TopologyByExample.NoetherianMAD.Space) := propLogic14 (Finite TopologyByExample.NoetherianMAD.Space) (TopologyByExample.ScottTopologySpace TopologyByExample.NoetherianMAD.Space) fact377 h617
  exact h614

private theorem fact379 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.NoetherianMAD.Space) := by
  have h618 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.NoetherianMAD.Space) → (Finite TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space := h1
    let : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.NoetherianMAD.Space := h2
    exact («conditional_rule.totally-path-disconnected-finitely-generated-homology-implies-finite» (X := X) : Finite TopologyByExample.NoetherianMAD.Space)
  have h611 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.NoetherianMAD.Space) := propLogic8 (Finite TopologyByExample.NoetherianMAD.Space) (TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.NoetherianMAD.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) fact375 fact378 h618
  exact h611

private theorem fact380 : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.NoetherianMAD.noetherianSpace

private theorem fact381 : PreirreducibleSpace TopologyByExample.NoetherianMAD.Space := TopologyByExample.MediumCluster10.noetherianMAD_preirreducibleSpace

private theorem fact382 : TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space := by
  have h624 : (PreirreducibleSpace TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    let : PreirreducibleSpace TopologyByExample.NoetherianMAD.Space := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h623 : TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space := propLogic3 (PreirreducibleSpace TopologyByExample.NoetherianMAD.Space) (TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space) fact381 h624
  exact h623

private theorem fact383 : PreconnectedSpace TopologyByExample.NoetherianMAD.Space := by
  have h625 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space) → (PreconnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h622 : PreconnectedSpace TopologyByExample.NoetherianMAD.Space := propLogic0 (PreconnectedSpace TopologyByExample.NoetherianMAD.Space) (TopologyByExample.StronglyConnectedSpace TopologyByExample.NoetherianMAD.Space) fact382 h625
  exact h622

private theorem fact384 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.NoetherianMAD.Space) := TopologyByExample.MediumCluster10.noetherianMAD_not_biconnectedSpace

private theorem fact385 : ¬(Subsingleton TopologyByExample.NoetherianMAD.Space) := by
  have h628 : (Subsingleton TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.BiconnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    let : Subsingleton TopologyByExample.NoetherianMAD.Space := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.biconnected.True» (X := X) : TopologyByExample.BiconnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h627 : ¬(Subsingleton TopologyByExample.NoetherianMAD.Space) := propLogic1 (TopologyByExample.BiconnectedSpace TopologyByExample.NoetherianMAD.Space) (Subsingleton TopologyByExample.NoetherianMAD.Space) fact384 h628
  exact h627

private theorem fact386 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) := by
  have h629 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) → (Subsingleton TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space := h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.NoetherianMAD.Space)
  have h626 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) := propLogic41 (TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) (Subsingleton TopologyByExample.NoetherianMAD.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NoetherianMAD.Space) fact375 fact385 h629
  exact h626

private theorem fact387 : ¬(LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) := by
  have h630 : (PreconnectedSpace TopologyByExample.NoetherianMAD.Space) → (LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.NoetherianMAD.Space := h1
    let : LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space := h2
    exact («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h621 : ¬(LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) := propLogic2 (PreconnectedSpace TopologyByExample.NoetherianMAD.Space) (LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.NoetherianMAD.Space) fact383 fact386 h630
  exact h621

private theorem fact388 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) := by
  have h631 : (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) → (LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    exact («conditional_rule.lc-one-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space)
  have h620 : ¬(TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) := propLogic14 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) (LocallyPathConnectedSpace TopologyByExample.NoetherianMAD.Space) fact387 h631
  exact h620

private theorem fact389 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.NoetherianMAD.Space)) := by
  have h632 : (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.NoetherianMAD.Space)) → (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) := by
    clear * -
    let X : Type _ := TopologyByExample.NoetherianMAD.Space
    intro h1
    exact («conditional_rule.locally-simply-connected-implies-lc-one» (X := X) (h1 := h1) : TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space))
  have h619 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.NoetherianMAD.Space)) := propLogic1 (TopologyByExample.LocalHomotopy.LCOne (TopologyByExample.NoetherianMAD.Space)) (TopologyByExample.LocalHomotopy.LocalSimple (TopologyByExample.NoetherianMAD.Space)) fact388 h632
  exact h619

private theorem fact390 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace

private theorem fact391 : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.cwComplexSpace

private theorem fact392 : CompactSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.compactSpace

private theorem fact393 : TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph := by
  have h636 : (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) → (CompactSpace TopologyByExample.ThetaGraph) → (TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := h1
    let : CompactSpace TopologyByExample.ThetaGraph := h2
    exact («conditional_rule.cw-complex-compact-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph)
  have h635 : TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph := propLogic44 (CompactSpace TopologyByExample.ThetaGraph) (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) (TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph) fact391 fact392 h636
  exact h635

private theorem fact394 : TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph := by
  have h638 : (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) → (CompactSpace TopologyByExample.ThetaGraph) → (TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := h1
    let : CompactSpace TopologyByExample.ThetaGraph := h2
    exact («conditional_rule.cw-complex-compact-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph)
  have h637 : TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph := propLogic44 (CompactSpace TopologyByExample.ThetaGraph) (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) (TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph) fact391 fact392 h638
  exact h637

private theorem fact395 : SecondCountableTopology TopologyByExample.ThetaGraph := by
  have h639 : (TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph) → (TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph) → (SecondCountableTopology TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology TopologyByExample.ThetaGraph)
  have h634 : SecondCountableTopology TopologyByExample.ThetaGraph := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.ThetaGraph) (SecondCountableTopology TopologyByExample.ThetaGraph) (TopologicalSpace.SeparableSpace TopologyByExample.ThetaGraph) fact393 fact394 h639
  exact h634

private theorem fact396 : T2Space TopologyByExample.ThetaGraph := by
  have h643 : (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) → (T2Space TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1
    let : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := h1
    exact («conditional_rule.cw-complex-implies-t2» (X := X) : T2Space TopologyByExample.ThetaGraph)
  have h642 : T2Space TopologyByExample.ThetaGraph := propLogic3 (TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph) (T2Space TopologyByExample.ThetaGraph) fact391 h643
  exact h642

private theorem fact397 : T1Space TopologyByExample.ThetaGraph := by
  have h644 : (T2Space TopologyByExample.ThetaGraph) → (T1Space TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1
    let : T2Space TopologyByExample.ThetaGraph := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.ThetaGraph)
  have h641 : T1Space TopologyByExample.ThetaGraph := propLogic0 (T1Space TopologyByExample.ThetaGraph) (T2Space TopologyByExample.ThetaGraph) fact396 h644
  exact h641

private theorem fact398 : T0Space TopologyByExample.ThetaGraph := by
  have h645 : (T1Space TopologyByExample.ThetaGraph) → (T0Space TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1
    let : T1Space TopologyByExample.ThetaGraph := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.ThetaGraph)
  have h640 : T0Space TopologyByExample.ThetaGraph := propLogic0 (T0Space TopologyByExample.ThetaGraph) (T1Space TopologyByExample.ThetaGraph) fact397 h645
  exact h640

private theorem fact399 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) := by
  have h648 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) → (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph := h1
    exact («conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» (X := X) : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph)
  have h647 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) := propLogic1 (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) fact390 h648
  exact h647

private theorem fact400 : ¬(Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum) := by
  have h649 : (T2Space TopologyByExample.ThetaGraph) → (Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1 h2
    let : T2Space TopologyByExample.ThetaGraph := h1
    exact («conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := X) (h2 := h2) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph)
  have h646 : ¬(Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum) := propLogic16 (Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum) (T2Space TopologyByExample.ThetaGraph) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThetaGraph) fact396 fact399 h649
  exact h646

private theorem fact401 : Cardinal.mk TopologyByExample.ThetaGraph = Cardinal.continuum := by
  have h650 : (SecondCountableTopology TopologyByExample.ThetaGraph) → (T0Space TopologyByExample.ThetaGraph) → (¬(Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.ThetaGraph = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.ThetaGraph
    intro h1 h2 h3
    let : SecondCountableTopology TopologyByExample.ThetaGraph := h1
    let : T0Space TopologyByExample.ThetaGraph := h2
    exact («conditional_rule.second-countable-t0-not-smaller-than-continuum-implies-cardinality-c» (X := X) (h3 := h3) : Cardinal.mk TopologyByExample.ThetaGraph = Cardinal.continuum)
  have h633 : Cardinal.mk TopologyByExample.ThetaGraph = Cardinal.continuum := propLogic46 (Cardinal.mk TopologyByExample.ThetaGraph = Cardinal.continuum) (Cardinal.mk TopologyByExample.ThetaGraph < Cardinal.continuum) (SecondCountableTopology TopologyByExample.ThetaGraph) (T0Space TopologyByExample.ThetaGraph) fact395 fact398 fact400 h650
  exact h633

private theorem fact402 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace

private theorem fact403 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHArcSpace) := by
  have h652 : (LocallyPathConnectedSpace TopologyByExample.BingHArcSpace) → (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHArcSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.BingHArcSpace
    intro h1
    let : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := h1
    exact («conditional_rule.locally-path-connected-implies-open-path-components» (X := X) : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHArcSpace))
  have h651 : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHArcSpace) := propLogic3 (LocallyPathConnectedSpace TopologyByExample.BingHArcSpace) (TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHArcSpace)) fact402 h652
  exact h651

private theorem fact404 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace

private theorem fact405 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space

private theorem fact406 : T1Space TopologyByExample.BingHArcSpace := by
  have h655 : (T2Space TopologyByExample.BingHArcSpace) → (T1Space TopologyByExample.BingHArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.BingHArcSpace
    intro h1
    let : T2Space TopologyByExample.BingHArcSpace := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.BingHArcSpace)
  have h654 : T1Space TopologyByExample.BingHArcSpace := propLogic0 (T1Space TopologyByExample.BingHArcSpace) (T2Space TopologyByExample.BingHArcSpace) fact405 h655
  exact h654

private theorem fact407 : ∀ x : TopologyByExample.BingHArcSpace, IsGδ ({x} : Set TopologyByExample.BingHArcSpace) := by
  have h656 : (PerfectlyNormalSpace TopologyByExample.BingHArcSpace) → (T1Space TopologyByExample.BingHArcSpace) → (∀ x : TopologyByExample.BingHArcSpace, IsGδ ({x} : Set TopologyByExample.BingHArcSpace)) := by
    clear * -
    let X : Type _ := TopologyByExample.BingHArcSpace
    intro h1 h2
    let : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := h1
    let : T1Space TopologyByExample.BingHArcSpace := h2
    exact («conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := X) : ∀ x : TopologyByExample.BingHArcSpace, IsGδ ({x} : Set TopologyByExample.BingHArcSpace))
  have h653 : ∀ x : TopologyByExample.BingHArcSpace, IsGδ ({x} : Set TopologyByExample.BingHArcSpace) := propLogic5 (∀ x : TopologyByExample.BingHArcSpace, IsGδ ({x} : Set TopologyByExample.BingHArcSpace)) (PerfectlyNormalSpace TopologyByExample.BingHArcSpace) (T1Space TopologyByExample.BingHArcSpace) fact404 fact406 h656
  exact h653

private theorem fact408 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingSupport.arc_not_tight

private theorem fact409 : ¬(SequentialSpace TopologyByExample.BingHArcSpace) := by
  have h658 : (SequentialSpace TopologyByExample.BingHArcSpace) → (TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.BingHArcSpace
    intro h1
    let : SequentialSpace TopologyByExample.BingHArcSpace := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace)
  have h657 : ¬(SequentialSpace TopologyByExample.BingHArcSpace) := propLogic1 (TopologyByExample.CountablyTightSpace TopologyByExample.BingHArcSpace) (SequentialSpace TopologyByExample.BingHArcSpace) fact408 h658
  exact h657

private theorem fact410 : TopologyByExample.CWComplexSpace TopologyByExample.CountableStar := TopologyByExample.CWStar.cwComplexSpace

private theorem fact411 : ¬(LocallyCompactSpace TopologyByExample.CountableStar) := TopologyByExample.CWStar.not_locallyCompactSpace

private theorem fact412 : ¬(FirstCountableTopology TopologyByExample.CountableStar) := by
  have h661 : (TopologyByExample.CWComplexSpace TopologyByExample.CountableStar) → (FirstCountableTopology TopologyByExample.CountableStar) → (LocallyCompactSpace TopologyByExample.CountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CountableStar
    intro h1 h2
    let : TopologyByExample.CWComplexSpace TopologyByExample.CountableStar := h1
    let : FirstCountableTopology TopologyByExample.CountableStar := h2
    exact («conditional_rule.cw-complex-first-countable-implies-locally-compact» (X := X) : LocallyCompactSpace TopologyByExample.CountableStar)
  have h660 : ¬(FirstCountableTopology TopologyByExample.CountableStar) := propLogic2 (TopologyByExample.CWComplexSpace TopologyByExample.CountableStar) (FirstCountableTopology TopologyByExample.CountableStar) (LocallyCompactSpace TopologyByExample.CountableStar) fact410 fact411 h661
  exact h660

private theorem fact413 : ¬(TopologyByExample.Develop.Developable TopologyByExample.CountableStar) := by
  have h662 : (TopologyByExample.Develop.Developable TopologyByExample.CountableStar) → (FirstCountableTopology TopologyByExample.CountableStar) := by
    clear * -
    let X : Type _ := TopologyByExample.CountableStar
    intro h1
    let : TopologyByExample.Develop.Developable TopologyByExample.CountableStar := h1
    exact («conditional_rule.developable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.CountableStar)
  have h659 : ¬(TopologyByExample.Develop.Developable TopologyByExample.CountableStar) := propLogic14 (TopologyByExample.Develop.Developable TopologyByExample.CountableStar) (FirstCountableTopology TopologyByExample.CountableStar) fact412 h662
  exact h659

private theorem fact414 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space

private theorem fact415 : ¬(TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine) := TopologyByExample.Develop.doubled

private theorem fact416 : ¬(TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) := by
  have h665 : (TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) → (TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine) := by
    clear * -
    let X : Type _ := TopologyByExample.EverywhereDoubledLine
    intro h1
    let : TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine := h1
    exact («conditional_rule.semimetrizable-implies-symmetrizable» (X := X) : TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine)
  have h664 : ¬(TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) := propLogic14 (TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) (TopologyByExample.Develop.Symmetrizable TopologyByExample.EverywhereDoubledLine) fact415 h665
  exact h664

private theorem fact417 : ¬(TopologyByExample.Develop.Developable TopologyByExample.EverywhereDoubledLine) := by
  have h666 : (TopologyByExample.Develop.Developable TopologyByExample.EverywhereDoubledLine) → (T1Space TopologyByExample.EverywhereDoubledLine) → (TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) := by
    clear * -
    let X : Type _ := TopologyByExample.EverywhereDoubledLine
    intro h1 h2
    let : TopologyByExample.Develop.Developable TopologyByExample.EverywhereDoubledLine := h1
    let : T1Space TopologyByExample.EverywhereDoubledLine := h2
    exact («conditional_rule.developable-t1-implies-semimetrizable» (X := X) : TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine)
  have h663 : ¬(TopologyByExample.Develop.Developable TopologyByExample.EverywhereDoubledLine) := propLogic17 (TopologyByExample.Develop.Developable TopologyByExample.EverywhereDoubledLine) (TopologyByExample.Develop.Semi TopologyByExample.EverywhereDoubledLine) (T1Space TopologyByExample.EverywhereDoubledLine) fact414 fact416 h666
  exact h663

private theorem fact418 : TopologyByExample.LocalModels.Charts TopologyByExample.EverywhereDoubledLine ℝ := TopologyByExample.LocalModels.everywhere

private theorem fact419 : TopologyByExample.LocalModels.Fixed false TopologyByExample.EverywhereDoubledLine := by
  have h668 : (TopologyByExample.LocalModels.Charts TopologyByExample.EverywhereDoubledLine ℝ) → (TopologyByExample.LocalModels.Fixed false TopologyByExample.EverywhereDoubledLine) := by
    clear * -
    let X : Type _ := TopologyByExample.EverywhereDoubledLine
    intro h1
    exact («conditional_rule.locally-one-euclidean-implies-locally-n-euclidean» (X := X) (h1 := h1) : TopologyByExample.LocalModels.Fixed false TopologyByExample.EverywhereDoubledLine)
  have h667 : TopologyByExample.LocalModels.Fixed false TopologyByExample.EverywhereDoubledLine := propLogic0 (TopologyByExample.LocalModels.Fixed false TopologyByExample.EverywhereDoubledLine) (TopologyByExample.LocalModels.Charts TopologyByExample.EverywhereDoubledLine ℝ) fact418 h668
  exact h667

private theorem fact420 : TopologyByExample.ContainsBetaNat TopologyByExample.ListWedge.Beta := inferInstance

private theorem fact421 : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Beta := inferInstance

private theorem fact422 : Subsingleton Unit := inferInstance

private theorem fact423 : TotallyDisconnectedSpace Unit := by
  have h672 : (Subsingleton Unit) → (TotallyDisconnectedSpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.totally-disconnected.True» (X := X) : TotallyDisconnectedSpace Unit)
  have h671 : TotallyDisconnectedSpace Unit := propLogic3 (Subsingleton Unit) (TotallyDisconnectedSpace Unit) fact422 h672
  exact h671

private theorem fact424 : PreconnectedSpace (WithTopology Bool ⊤) := by
  have h675 : (IndiscreteTopology (WithTopology Bool ⊤)) → (PreconnectedSpace (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h1
    exact («conditional_rule.indiscrete-connected» (X := X) : PreconnectedSpace (WithTopology Bool ⊤))
  have h674 : PreconnectedSpace (WithTopology Bool ⊤) := propLogic0 (PreconnectedSpace (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) fact321 h675
  exact h674

private theorem fact425 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := by
  have h677 : (DiscreteTopology (WithTopology Bool ⊤)) → (IndiscreteTopology (WithTopology Bool ⊤)) → (Subsingleton (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : DiscreteTopology (WithTopology Bool ⊤) := h1
    let : IndiscreteTopology (WithTopology Bool ⊤) := h2
    exact («conditional_rule.discrete-indiscrete-implies-subsingleton» (X := X) : Subsingleton (WithTopology Bool ⊤))
  have h676 : ¬(DiscreteTopology (WithTopology Bool ⊤)) := propLogic22 (DiscreteTopology (WithTopology Bool ⊤)) (IndiscreteTopology (WithTopology Bool ⊤)) (Subsingleton (WithTopology Bool ⊤)) fact321 fact344 h677
  exact h676

private theorem fact426 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := by
  have h678 : (PreconnectedSpace (WithTopology Bool ⊤)) → (TotallyDisconnectedSpace (WithTopology Bool ⊤)) → (DiscreteTopology (WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : PreconnectedSpace (WithTopology Bool ⊤) := h1
    let : TotallyDisconnectedSpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (WithTopology Bool ⊤))
  have h673 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) := propLogic10 (PreconnectedSpace (WithTopology Bool ⊤)) (DiscreteTopology (WithTopology Bool ⊤)) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) fact424 fact425 h678
  exact h673

private theorem condition427 : Nonempty Unit := by
  have h679 : Nonempty Unit := inferInstance
  exact h679

private theorem fact428 : ¬(TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) := by
  have h680 : Nonempty Unit := condition427
  have h681 : Nonempty (WithTopology Bool ⊤) := condition312
  have h682 : (((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (LocallyCompactSpace (WithTopology Bool ⊤))) ∧ ((LocallyCompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (TotallyDisconnectedSpace (WithTopology Bool ⊤))) ∧ ((TotallyDisconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (TotallyDisconnectedSpace Unit))) := by
    clear * - h680 h681
    let X : Type _ := Unit
    let Y : Type _ := WithTopology Bool ⊤
    let : Nonempty Unit := h680
    let : Nonempty (WithTopology Bool ⊤) := h681
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (LocallyCompactSpace (WithTopology Bool ⊤))) ∧ ((LocallyCompactSpace (WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (TotallyDisconnectedSpace (WithTopology Bool ⊤))) ∧ ((TotallyDisconnectedSpace (WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (TotallyDisconnectedSpace Unit)))
  have h670 : ¬(TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) := propLogic55 (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) (LocallyCompactSpace Unit) (LocallyCompactSpace (WithTopology Bool ⊤)) (TotallyDisconnectedSpace Unit) (TotallyDisconnectedSpace (WithTopology Bool ⊤)) fact423 fact426 h682
  exact h670

private theorem fact429 : ¬(TopologyByExample.BihomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) := by
  have h683 : (TopologyByExample.BihomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) → (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := Unit ⊕ WithTopology Bool ⊤
    intro h1
    let : TopologyByExample.BihomogeneousSpace (Unit ⊕ WithTopology Bool ⊤) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤))
  have h669 : ¬(TopologyByExample.BihomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) := propLogic14 (TopologyByExample.BihomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) (TopologyByExample.HomogeneousSpace (Unit ⊕ WithTopology Bool ⊤)) fact428 h683
  exact h669

private theorem fact430 : TopologyByExample.PartitionTopologySpace Unit := by
  have h686 : (Subsingleton Unit) → (TopologyByExample.PartitionTopologySpace Unit) := by
    clear * -
    let X : Type _ := Unit
    intro h1
    let : Subsingleton Unit := h1
    exact («conditional_rule.construction_induced.subsingleton-characterisation.partition-topology.True» (X := X) : TopologyByExample.PartitionTopologySpace Unit)
  have h685 : TopologyByExample.PartitionTopologySpace Unit := propLogic0 (TopologyByExample.PartitionTopologySpace Unit) (Subsingleton Unit) fact422 h686
  exact h685

private theorem fact431 : TopologyByExample.PartitionTopologySpace (Unit ⊕ WithTopology Bool ⊤) := by
  have h687 : (TopologyByExample.PartitionTopologySpace Unit) → (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) → (TopologyByExample.PartitionTopologySpace (Unit ⊕ WithTopology Bool ⊤)) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := WithTopology Bool ⊤
    intro h1 h2
    let : TopologyByExample.PartitionTopologySpace Unit := h1
    let : TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤) := h2
    exact («conditional_rule.sum-partition-topology» (X := X) (Y := Y) : TopologyByExample.PartitionTopologySpace (Unit ⊕ WithTopology Bool ⊤))
  have h684 : TopologyByExample.PartitionTopologySpace (Unit ⊕ WithTopology Bool ⊤) := propLogic4 (TopologyByExample.PartitionTopologySpace Unit) (TopologyByExample.PartitionTopologySpace (Unit ⊕ WithTopology Bool ⊤)) (TopologyByExample.PartitionTopologySpace (WithTopology Bool ⊤)) fact430 fact362 h687
  exact h684

private theorem fact432 : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum := TopologyByExample.RealDirectSum.cwComplexSpace

private theorem fact433 : ¬(FrechetUrysohnSpace TopologyByExample.RealDirectSum) := TopologyByExample.TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace

/-- `real-line` realizes `acyclic ~homeomorphism-fixed-point-property`. -/
theorem face0008 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AcyclicSpace X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty X)) := by
  exact ⟨(ℝ), inferInstance, fact1, fact5⟩
assert_standard_axioms face0008

/-- `real-line` realizes `aleph-space weakly-contractible`. -/
theorem face0023 : ∃ (X : Type) (_ : TopologicalSpace X), ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact15, fact16⟩
assert_standard_axioms face0023

/-- `real-line` realizes `completely-normal-hausdorff cut-point-space`. -/
theorem face0273 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X ∧ T2Space X) ∧ (TopologyByExample.CutPointSpace X) := by
  exact ⟨(ℝ), inferInstance, fact19, fact25⟩
assert_standard_axioms face0273

/-- `real-line` realizes `completely-normal-hausdorff weakly-contractible`. -/
theorem face0274 : ∃ (X : Type) (_ : TopologicalSpace X), (CompletelyNormalSpace X ∧ T2Space X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact19, fact16⟩
assert_standard_axioms face0274

/-- `real-line` realizes `connected ~pseudocompact`. -/
theorem face0284 : ∃ (X : Type) (_ : TopologicalSpace X), (PreconnectedSpace X) ∧ (¬(TopologyByExample.PseudocompactSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact23, fact27⟩
assert_standard_axioms face0284

/-- `real-line` realizes `contractible nondegenerate`. -/
theorem face0300 : ∃ (X : Type) (_ : TopologicalSpace X), (ContractibleSpace X) ∧ (Nontrivial X) := by
  exact ⟨(ℝ), inferInstance, fact0, fact28⟩
assert_standard_axioms face0300

/-- `real-line` realizes `contractible ~strongly-zero-dimensional`. -/
theorem face0301 : ∃ (X : Type) (_ : TopologicalSpace X), (ContractibleSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact0, fact31⟩
assert_standard_axioms face0301

/-- `real-line` realizes `cut-point-space fully-normal`. -/
theorem face0414 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CutPointSpace X) ∧ (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  exact ⟨(ℝ), inferInstance, fact25, fact36⟩
assert_standard_axioms face0414

/-- `real-line` realizes `cut-point-space perfectly-normal`. -/
theorem face0415 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CutPointSpace X) ∧ (PerfectlyNormalSpace X) := by
  exact ⟨(ℝ), inferInstance, fact25, fact37⟩
assert_standard_axioms face0415

/-- `real-line` realizes `cut-point-space semilocally-contractible`. -/
theorem face0416 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CutPointSpace X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact25, fact39⟩
assert_standard_axioms face0416

/-- `real-line` realizes `embeddable-in-euclidean-space locally-euclidean`. -/
theorem face0464 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(ℝ), inferInstance, fact40, fact43⟩
assert_standard_axioms face0464

/-- `real-line` realizes `embeddable-in-euclidean-space ~totally-separated`. -/
theorem face0469 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (¬(TotallySeparatedSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact40, fact46⟩
assert_standard_axioms face0469

/-- `real-line` realizes `embeddable-in-euclidean-space ~ultranormal`. -/
theorem face0470 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EuclideanEmbeddable X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact40, fact47⟩
assert_standard_axioms face0470

/-- `real-line` realizes `embeddable-in-real-line real-tvs-topology`. -/
theorem face0472 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbeddableInRealLine X) ∧ (TopologyByExample.RealVectorTopologySpace X) := by
  exact ⟨(ℝ), inferInstance, fact11, fact48⟩
assert_standard_axioms face0472

/-- `real-line` realizes `embeddable-in-real-line ~strongly-zero-dimensional`. -/
theorem face0475 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.EmbeddableInRealLine X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact11, fact31⟩
assert_standard_axioms face0475

/-- `real-line` realizes `go-space k-omega-1-space`. -/
theorem face0552 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.GeneralizedOrderedSpace X) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(ℝ), inferInstance, fact49, fact57⟩
assert_standard_axioms face0552

/-- `real-line` realizes `has-cut-point lc`. -/
theorem face0562 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCutPoint X) ∧ (LocallyContractibleSpace (X)) := by
  have d0 : LocallyContractibleSpace (ℝ) := (@imp0392 (ℝ) inferInstance real_local)
  exact ⟨(ℝ), inferInstance, fact24, d0⟩
assert_standard_axioms face0562

/-- `real-line` realizes `has-cut-point perfectly-normal-t1`. -/
theorem face0563 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCutPoint X) ∧ (PerfectlyNormalSpace X ∧ T1Space X) := by
  exact ⟨(ℝ), inferInstance, fact24, fact58⟩
assert_standard_axioms face0563

/-- `real-line` realizes `has-cut-point pseudometrizable`. -/
theorem face0564 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCutPoint X) ∧ (TopologicalSpace.PseudoMetrizableSpace X) := by
  exact ⟨(ℝ), inferInstance, fact24, fact61⟩
assert_standard_axioms face0564

/-- `real-line` realizes `has-cut-point weakly-contractible`. -/
theorem face0566 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasCutPoint X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact24, fact16⟩
assert_standard_axioms face0566

/-- `real-line` realizes `has-nontrivial-convergent-sequence semilocally-contractible`. -/
theorem face0589 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HasNontrivialConvergentSequence X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact63, fact39⟩
assert_standard_axioms face0589

/-- `real-line` realizes `hereditarily-realcompact weakly-contractible`. -/
theorem face0602 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.HereditarilyRealcompactSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact66, fact16⟩
assert_standard_axioms face0602

/-- `real-line` realizes `k-menger locally-n-euclidean-half-space`. -/
theorem face0618 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) ∧ (TopologyByExample.LocalModels.Fixed true X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current ℝ := Classical.byContradiction (fun hx ↦ (@k1_1 (ℝ) inferInstance fact56 hx))
  have d1 : TopologyByExample.CoverGames.Wins .compact .fin .current ℝ := (@imp0521 (ℝ) inferInstance d0)
  have d2 : TopologyByExample.CoverGames.Wins .compact .fin .history ℝ := (@imp0119 (ℝ) inferInstance d1)
  have d3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence ℝ := (@imp0120 (ℝ) inferInstance d2)
  have d4 : TopologyByExample.LocalModels.Fixed true ℝ := (@imp0008 (ℝ) inferInstance real_manifold)
  exact ⟨(ℝ), inferInstance, d3, d4⟩
assert_standard_axioms face0618

/-- `real-line` realizes `k-omega-3-space simply-connected`. -/
theorem face0664 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(ℝ), inferInstance, fact68, fact69⟩
assert_standard_axioms face0664

/-- `real-line` realizes `k-omega-3-space ~omega-bounded`. -/
theorem face0676 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(∀ s : Set X, s.Countable → IsCompact (closure s))) := by
  exact ⟨(ℝ), inferInstance, fact68, fact71⟩
assert_standard_axioms face0676

/-- `real-line` realizes `kc-space weakly-contractible`. -/
theorem face0707 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.KCSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact72, fact16⟩
assert_standard_axioms face0707

/-- `real-line` realizes `lc linearly-orderable`. -/
theorem face0715 : ∃ (X : Type) (_ : TopologicalSpace X), (LocallyContractibleSpace (X)) ∧ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := by
  have d0 : LocallyContractibleSpace (ℝ) := (@imp0392 (ℝ) inferInstance real_local)
  exact ⟨(ℝ), inferInstance, d0, fact17⟩
assert_standard_axioms face0715

/-- `real-line` realizes `locally-euclidean real-tvs-topology`. -/
theorem face0756 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable false X) ∧ (TopologyByExample.RealVectorTopologySpace X) := by
  exact ⟨(ℝ), inferInstance, fact43, fact48⟩
assert_standard_axioms face0756

/-- `real-line` realizes `locally-euclidean-half-space real-tvs-topology`. -/
theorem face0769 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Variable true X) ∧ (TopologyByExample.RealVectorTopologySpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true ℝ := (@imp0008 (ℝ) inferInstance real_manifold)
  have d1 : TopologyByExample.LocalModels.Variable true ℝ := (@imp0009 (ℝ) inferInstance d0)
  exact ⟨(ℝ), inferInstance, d1, fact48⟩
assert_standard_axioms face0769

/-- `real-line` realizes `locally-hausdorff weakly-contractible`. -/
theorem face0785 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyHausdorffSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact73, fact16⟩
assert_standard_axioms face0785

/-- `real-line` realizes `locally-n-euclidean real-tvs-topology`. -/
theorem face0791 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed false X) ∧ (TopologyByExample.RealVectorTopologySpace X) := by
  exact ⟨(ℝ), inferInstance, fact42, fact48⟩
assert_standard_axioms face0791

/-- `real-line` realizes `locally-n-euclidean-half-space strongly-2-homogeneous`. -/
theorem face0803 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalModels.Fixed true X) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace X) := by
  have d0 : TopologyByExample.LocalModels.Fixed true ℝ := (@imp0008 (ℝ) inferInstance real_manifold)
  exact ⟨(ℝ), inferInstance, d0, fact74⟩
assert_standard_axioms face0803

/-- `real-line` realizes `locally-orderable locally-path-connected`. -/
theorem face0817 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocallyOrderableSpace X) ∧ (LocallyPathConnectedSpace X) := by
  exact ⟨(ℝ), inferInstance, fact75, fact76⟩
assert_standard_axioms face0817

/-- `real-line` realizes `nondegenerate weakly-contractible`. -/
theorem face0858 : ∃ (X : Type) (_ : TopologicalSpace X), (Nontrivial X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact28, fact16⟩
assert_standard_axioms face0858

/-- `real-line` realizes `open-orbits weakly-contractible`. -/
theorem face0885 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.OpenOrbitsSpace X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact78, fact16⟩
assert_standard_axioms face0885

/-- `real-line` realizes `r0 semilocally-contractible`. -/
theorem face0933 : ∃ (X : Type) (_ : TopologicalSpace X), (R0Space X) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact79, fact39⟩
assert_standard_axioms face0933

/-- `real-line` realizes `rationally-acyclic ~strongly-connected`. -/
theorem face0938 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RationallyAcyclicSpace X) ∧ (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact80, fact81⟩
assert_standard_axioms face0938

/-- `real-line` realizes `semilocally-contractible sigma-connected`. -/
theorem face0957 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (TopologyByExample.RadialMore.SigmaConnected X) := by
  exact ⟨(ℝ), inferInstance, fact39, fact82⟩
assert_standard_axioms face0957

/-- `real-line` realizes `semilocally-contractible ~torsion-homeomorphism-group`. -/
theorem face0966 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup X)) := by
  exact ⟨(ℝ), inferInstance, fact39, fact83⟩
assert_standard_axioms face0966

/-- `real-line` realizes `separable-compression weakly-contractible`. -/
theorem face0972 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SeparableCompression X) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact86, fact16⟩
assert_standard_axioms face0972

/-- `real-line` realizes `simply-connected ~strongly-zero-dimensional`. -/
theorem face0992 : ∃ (X : Type) (_ : TopologicalSpace X), (SimplyConnectedSpace X) ∧ (¬(TopologyByExample.StronglyZeroDimensionalSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact69, fact31⟩
assert_standard_axioms face0992

/-- `real-line` realizes `weakly-contractible ~zero-set-f-space`. -/
theorem face1049 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (¬(TopologyByExample.ZeroSetFSpace X)) := by
  exact ⟨(ℝ), inferInstance, fact16, fact88⟩
assert_standard_axioms face1049

/-- `real-line` realizes `~abelian-homeomorphism-group contractible`. -/
theorem face1060 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (ContractibleSpace X) := by
  exact ⟨(ℝ), inferInstance, fact89, fact0⟩
assert_standard_axioms face1060

/-- `real-line` realizes `~abelian-homeomorphism-group weakly-contractible`. -/
theorem face1065 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianHomeomorphismGroup X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact89, fact16⟩
assert_standard_axioms face1065

/-- `real-line` realizes `~artinian semilocally-contractible`. -/
theorem face1103 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ArtinianSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact91, fact39⟩
assert_standard_axioms face1103

/-- `real-line` realizes `~compact k-omega-3-space`. -/
theorem face1192 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℝ), inferInstance, fact3, fact68⟩
assert_standard_axioms face1192

/-- `real-line` realizes `~compact locally-euclidean`. -/
theorem face1193 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.LocalModels.Variable false X) := by
  exact ⟨(ℝ), inferInstance, fact3, fact43⟩
assert_standard_axioms face1193

/-- `real-line` realizes `~compact locally-n-euclidean`. -/
theorem face1195 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(ℝ), inferInstance, fact3, fact42⟩
assert_standard_axioms face1195

/-- `real-line` realizes `~compact topological-manifold`. -/
theorem face1198 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X)) ∧ (TopologyByExample.LocalModels.Manifold false X) := by
  exact ⟨(ℝ), inferInstance, fact3, fact92⟩
assert_standard_axioms face1198

/-- `real-line` realizes `~continuum-space weakly-contractible`. -/
theorem face1226 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact93, fact16⟩
assert_standard_axioms face1226

/-- `real-line` realizes `~countable-homeomorphism-group weakly-contractible`. -/
theorem face1264 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableHomeomorphismGroup X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact95, fact16⟩
assert_standard_axioms face1264

/-- `real-line` realizes `~countably-compact k-omega-3-space`. -/
theorem face1281 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CountablyCompactSpace X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(ℝ), inferInstance, fact70, fact68⟩
assert_standard_axioms face1281

/-- `real-line` realizes `~door rationally-acyclic`. -/
theorem face1323 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DoorSpace X)) ∧ (TopologyByExample.RationallyAcyclicSpace X) := by
  exact ⟨(ℝ), inferInstance, fact98, fact80⟩
assert_standard_axioms face1323

/-- `real-line` realizes `~door weakly-contractible`. -/
theorem face1325 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DoorSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact98, fact16⟩
assert_standard_axioms face1325

/-- `real-line` realizes `~f-space weakly-contractible`. -/
theorem face1340 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact87, fact16⟩
assert_standard_axioms face1340

/-- `real-line` realizes `~finite weakly-locally-simply-connected`. -/
theorem face1344 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(ℝ), inferInstance, fact90, fact99⟩
assert_standard_axioms face1344

/-- `real-line` realizes `~finite-homeomorphism-group weakly-contractible`. -/
theorem face1356 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FiniteHomeomorphismGroup X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact100, fact16⟩
assert_standard_axioms face1356

/-- `real-line` realizes `~finitely-many-open-sets weakly-contractible`. -/
theorem face1364 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(Finite (TopologicalSpace.Opens X))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact102, fact16⟩
assert_standard_axioms face1364

/-- `real-line` realizes `~homeomorphism-fixed-point-property simply-connected`. -/
theorem face1429 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HomeomorphismFixedPointProperty X)) ∧ (SimplyConnectedSpace X) := by
  exact ⟨(ℝ), inferInstance, fact5, fact69⟩
assert_standard_axioms face1429

/-- `real-line` realizes `~limit-point-compact weakly-contractible`. -/
theorem face1484 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact103, fact16⟩
assert_standard_axioms face1484

/-- `real-line` realizes `~omega-rothberger topological-manifold-with-boundary`. -/
theorem face1551 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) ∧ (TopologyByExample.LocalModels.Manifold true X) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence ℝ) := (fun hx ↦ (@k13_4 (ℝ) inferInstance hx fact104))
  exact ⟨(ℝ), inferInstance, d0, real_manifold⟩
assert_standard_axioms face1551

/-- `real-line` realizes `~p-space weakly-contractible`. -/
theorem face1557 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact106, fact16⟩
assert_standard_axioms face1557

/-- `real-line` realizes `~pseudocompact weakly-contractible`. -/
theorem face1572 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.PseudocompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact27, fact16⟩
assert_standard_axioms face1572

/-- `real-line` realizes `~rigid weakly-contractible`. -/
theorem face1598 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.RigidSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact107, fact16⟩
assert_standard_axioms face1598

/-- `real-line` realizes `~scott semilocally-contractible`. -/
theorem face1599 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.ScottTopologySpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact110, fact39⟩
assert_standard_axioms face1599

/-- `real-line` realizes `~strongly-connected weakly-contractible`. -/
theorem face1637 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.StronglyConnectedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(ℝ), inferInstance, fact81, fact16⟩
assert_standard_axioms face1637

/-- `club-fan` realizes `anticompact ~countable-tightness`. -/
theorem face0075 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.AnticompactSpace X) ∧ (¬(TopologyByExample.CountablyTightSpace X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact113, fact115⟩
assert_standard_axioms face0075

/-- `club-fan` realizes `countable-sets-closed ~countable-tightness`. -/
theorem face0373 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.CountablyTightSpace X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact115⟩
assert_standard_axioms face0373

/-- `club-fan` realizes `countable-sets-closed ~discrete`. -/
theorem face0374 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(DiscreteTopology X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact114⟩
assert_standard_axioms face0374

/-- `club-fan` realizes `countable-sets-closed ~lc-one`. -/
theorem face0384 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.LocalHomotopy.LCOne (X))) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact119⟩
assert_standard_axioms face0384

/-- `club-fan` realizes `countable-sets-closed ~locally-contractible`. -/
theorem face0387 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.LocalHomotopy.LocalContractible (X))) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact121⟩
assert_standard_axioms face0387

/-- `club-fan` realizes `countable-sets-closed ~locally-embedded-arc-connected`. -/
theorem face0388 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.LocallyArcConnectedSpace X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact123⟩
assert_standard_axioms face0388

/-- `club-fan` realizes `countable-sets-closed ~w-space`. -/
theorem face0397 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.WSpace X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact126⟩
assert_standard_axioms face0397

/-- `club-fan` realizes `countable-sets-closed ~well-based`. -/
theorem face0398 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableSetsClosed X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact116, fact127⟩
assert_standard_axioms face0398

/-- `club-fan` realizes `sequentially-discrete ~weakly-locally-compact`. -/
theorem face0984 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (¬(WeaklyLocallyCompactSpace X)) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact128, fact129⟩
assert_standard_axioms face0984

/-- `club-fan` realizes `~cgwh kc-square`. -/
theorem face1161 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X)) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact132, fact133⟩
assert_standard_axioms face1161

/-- `club-fan` realizes `~compact-open-basis countable-sets-closed`. -/
theorem face1202 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(PrespectralSpace X)) ∧ (TopologyByExample.CountableSetsClosed X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact135, fact116⟩
assert_standard_axioms face1202

/-- `club-fan` realizes `~core-compact sequentially-discrete`. -/
theorem face1231 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoreCompactSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact136, fact128⟩
assert_standard_axioms face1231

/-- `club-fan` realizes `~countably-metacompact sequentially-discrete`. -/
theorem face1283 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyMetacompactSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact137, fact128⟩
assert_standard_axioms face1283

/-- `club-fan` realizes `~countably-paracompact totally-path-disconnected`. -/
theorem face1289 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyParacompactSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact138, fact139⟩
assert_standard_axioms face1289

/-- `club-fan` realizes `~developable sequentially-discrete`. -/
theorem face1305 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact141, fact128⟩
assert_standard_axioms face1305

/-- `club-fan` realizes `~fully-t4 sequentially-discrete`. -/
theorem face1379 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact142, fact128⟩
assert_standard_axioms face1379

/-- `club-fan` realizes `~k2-space sequentially-discrete`. -/
theorem face1466 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact131, fact128⟩
assert_standard_axioms face1466

/-- `club-fan` realizes `~k3-space kc-square`. -/
theorem face1469 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KThree X)) ∧ (TopologyByExample.KCSquare X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact143, fact133⟩
assert_standard_axioms face1469

/-- `club-fan` realizes `~k3-space weak-hausdorff`. -/
theorem face1470 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KThree X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact143, fact145⟩
assert_standard_axioms face1470

/-- `club-fan` realizes `~locally-connected sequentially-discrete`. -/
theorem face1499 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(LocallyConnectedSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact117, fact128⟩
assert_standard_axioms face1499

/-- `club-fan` realizes `~locally-metrizable totally-path-disconnected`. -/
theorem face1509 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyMetrizableSpace X)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact146, fact139⟩
assert_standard_axioms face1509

/-- `club-fan` realizes `~locally-relatively-compact sequentially-discrete`. -/
theorem face1515 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact147, fact128⟩
assert_standard_axioms face1515

/-- `club-fan` realizes `~paracompact sequentially-discrete`. -/
theorem face1563 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(ParacompactSpace X)) ∧ (TopologyByExample.SequentiallyDiscreteSpace X) := by
  exact ⟨(TopologyByExample.ClubFan ℕ), inferInstance, fact148, fact128⟩
assert_standard_axioms face1563

/-- `long-circle` realizes `cech-complete ~embeds-in-w-group`. -/
theorem face0222 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(TopologyByExample.EmbedsInWGroup X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact155, fact159⟩
assert_standard_axioms face0222

/-- `long-circle` realizes `cech-complete ~gdelta-diagonal`. -/
theorem face0224 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(IsGδ (Set.diagonal X))) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact155, fact166⟩
assert_standard_axioms face0224

/-- `long-circle` realizes `cech-complete ~semimetrizable`. -/
theorem face0226 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(TopologyByExample.Develop.Semi X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact155, fact167⟩
assert_standard_axioms face0226

/-- `long-circle` realizes `cech-complete ~symmetrizable`. -/
theorem face0227 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CechCompleteSpace X) ∧ (¬(TopologyByExample.Develop.Symmetrizable X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact155, fact169⟩
assert_standard_axioms face0227

/-- `long-circle` realizes `k-omega-3-space ~sequential`. -/
theorem face0679 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact172, fact156⟩
assert_standard_axioms face0679

/-- `long-circle` realizes `k-omega-3-space ~strongly-kc`. -/
theorem face0681 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega true X) ∧ (¬(TopologyByExample.StronglyKCSpace X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact172, fact173⟩
assert_standard_axioms face0681

/-- `long-circle` realizes `k3-space ~sequential`. -/
theorem face0706 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KThree X) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact174, fact156⟩
assert_standard_axioms face0706

/-- `long-circle` realizes `pseudoradial ~sequential`. -/
theorem face0927 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.RadialMore.Pseudo X) ∧ (¬(SequentialSpace X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact176, fact156⟩
assert_standard_axioms face0927

/-- `long-circle` realizes `~countable-chain-condition k-omega-3-space`. -/
theorem face1244 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact178, fact172⟩
assert_standard_axioms face1244

/-- `long-circle` realizes `~countable-spread k-omega-3-space`. -/
theorem face1273 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountableSpread X)) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact179, fact172⟩
assert_standard_axioms face1273

/-- `long-circle` realizes `~countable-tightness k-omega-1-space`. -/
theorem face1276 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyTightSpace X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact180, fact170⟩
assert_standard_axioms face1276

/-- `long-circle` realizes `~cozero-complemented embedded-arc-connected`. -/
theorem face1292 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TopologyByExample.ArcConnectedSpace X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact181, fact183⟩
assert_standard_axioms face1292

/-- `long-circle` realizes `~cozero-complemented open-components`. -/
theorem face1293 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenComponents (X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact181, fact185⟩
assert_standard_axioms face1293

/-- `long-circle` realizes `~cozero-complemented open-path-components`. -/
theorem face1294 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CozeroComplementedSpace X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact181, fact187⟩
assert_standard_axioms face1294

/-- `long-circle` realizes `~gdelta-diagonal k-omega-3-space`. -/
theorem face1385 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(IsGδ (Set.diagonal X))) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact166, fact172⟩
assert_standard_axioms face1385

/-- `long-circle` realizes `~gdelta-points k-omega-3-space`. -/
theorem face1387 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ x : X, IsGδ ({x} : Set X))) ∧ (TopologyByExample.CompactTests.KOmega true X) := by
  exact ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact165, fact172⟩
assert_standard_axioms face1387

/-- `gap-grid` realizes `at-least-three-points uniquely-homogeneous`. -/
theorem face0098 : ∃ (X : Type) (_ : TopologicalSpace X), (3 ≤ Cardinal.mk X) ∧ (TopologyByExample.UniquelyHomogeneousSpace X) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact191, fact192⟩
assert_standard_axioms face0098

/-- `gap-grid` realizes `countable-k-network ~hereditarily-collectionwise-normal`. -/
theorem face0345 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CountableKNetwork X) ∧ (¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact197, fact199⟩
assert_standard_axioms face0345

/-- `gap-grid` realizes `k-omega-1-space ~metacompact`. -/
theorem face0636 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.MetacompactSpace X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact208, fact215⟩
assert_standard_axioms face0636

/-- `gap-grid` realizes `k-omega-1-space ~paracompact`. -/
theorem face0637 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(ParacompactSpace X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact208, fact217⟩
assert_standard_axioms face0637

/-- `gap-grid` realizes `k-omega-1-space ~quasi-sober`. -/
theorem face0639 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(QuasiSober X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact208, fact221⟩
assert_standard_axioms face0639

/-- `gap-grid` realizes `k-omega-1-space ~strongly-paracompact`. -/
theorem face0646 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.StronglyParacompactSpace X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact208, fact222⟩
assert_standard_axioms face0646

/-- `gap-grid` realizes `open-path-components ~strongly-choquet`. -/
theorem face0897 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.StronglyChoquetSpace X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact224, fact225⟩
assert_standard_axioms face0897

/-- `gap-grid` realizes `~compact-open-homeo-group open-path-components`. -/
theorem face1206 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactOpenHomeoGroup X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact227, fact224⟩
assert_standard_axioms face1206

/-- `gap-grid` realizes `~countably-metacompact k-omega-1-space`. -/
theorem face1282 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyMetacompactSpace X)) ∧ (TopologyByExample.CompactTests.KOmega false X) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact229, fact208⟩
assert_standard_axioms face1282

/-- `gap-grid` realizes `~fully-t4 omega-rothberger`. -/
theorem face1376 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FullyT4Space X)) ∧ (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := by
  have d0 : TopologyByExample.CoverGames.Wins .omega .one .sequence TopologyByExample.Spaces.GapGrid.X := Classical.byContradiction (fun hx ↦ (@k3_1 (TopologyByExample.Spaces.GapGrid.X) inferInstance fact193 hx))
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact230, d0⟩
assert_standard_axioms face1376

/-- `gap-grid` realizes `~hereditarily-paracompact markov-rothberger`. -/
theorem face1420 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.HereditarilyParacompactSpace X)) ∧ (TopologyByExample.CoverGames.Wins .point .one .current X) := by
  exact ⟨(TopologyByExample.Spaces.GapGrid.X), inferInstance, fact231, fact232⟩
assert_standard_axioms face1420

/-- `fork-power` realizes `weakly-contractible ~weakly-first-countable`. -/
theorem face1045 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.WeakContractible (X)) ∧ (¬(TopologyByExample.RadialMore.Weak X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact234, fact244⟩
assert_standard_axioms face1045

/-- `fork-power` realizes `~core-compact weakly-contractible`. -/
theorem face1232 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoreCompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact245, fact234⟩
assert_standard_axioms face1232

/-- `fork-power` realizes `~core-compact weakly-locally-simply-connected`. -/
theorem face1233 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoreCompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact245, fact247⟩
assert_standard_axioms face1233

/-- `fork-power` realizes `~countable-chain-condition weakly-contractible`. -/
theorem face1246 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact248, fact234⟩
assert_standard_axioms face1246

/-- `fork-power` realizes `~developable weakly-locally-contractible`. -/
theorem face1308 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact251, fact252⟩
assert_standard_axioms face1308

/-- `fork-power` realizes `~locally-relatively-compact semilocally-contractible`. -/
theorem face1514 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact254, fact255⟩
assert_standard_axioms face1514

/-- `fork-power` realizes `~sigma-locally-finite-base weakly-contractible`. -/
theorem face1621 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.SigmaLocallyFiniteBase X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact256, fact234⟩
assert_standard_axioms face1621

/-- `fork-power` realizes `~w-space weakly-contractible`. -/
theorem face1669 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.WSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.ForkPower), inferInstance, fact258, fact234⟩
assert_standard_axioms face1669

/-- `cross-fan` realizes `cgwh ~functionally-hausdorff`. -/
theorem face0233 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.FunctionallyHausdorffSpace X)) := by
  exact ⟨(TopologyByExample.CrossFan), inferInstance, fact265, fact268⟩
assert_standard_axioms face0233

/-- `cross-fan` realizes `cgwh ~well-based`. -/
theorem face0238 : ∃ (X : Type) (_ : TopologicalSpace X), (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) ∧ (¬(TopologyByExample.RadialMore.WellBased X)) := by
  exact ⟨(TopologyByExample.CrossFan), inferInstance, fact265, fact272⟩
assert_standard_axioms face0238

/-- `cross-fan` realizes `finite-cantor-bendixson-rank ~ultranormal`. -/
theorem face0513 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (¬(TopologyByExample.UltranormalSpace X)) := by
  exact ⟨(TopologyByExample.CrossFan), inferInstance, fact273, fact280⟩
assert_standard_axioms face0513

/-- `cross-fan` realizes `~go-space totally-disconnected`. -/
theorem face1392 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.GeneralizedOrderedSpace X)) ∧ (TotallyDisconnectedSpace X) := by
  exact ⟨(TopologyByExample.CrossFan), inferInstance, fact281, fact282⟩
assert_standard_axioms face1392

/-- `cross-fan` realizes `~r1 weak-hausdorff`. -/
theorem face1585 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(R1Space X)) ∧ (TopologyByExample.WeakHausdorffSpace X) := by
  exact ⟨(TopologyByExample.CrossFan), inferInstance, fact283, fact264⟩
assert_standard_axioms face1585

/-- `compact-complement` realizes `first-countable ~k3-space`. -/
theorem face0522 : ∃ (X : Type) (_ : TopologicalSpace X), (FirstCountableTopology X) ∧ (¬(TopologyByExample.CompactTests.KThree X)) := by
  exact ⟨(TopologyByExample.CompactComplement), inferInstance, fact285, fact286⟩
assert_standard_axioms face0522

/-- `compact-complement` realizes `frechet-urysohn ~k3-space`. -/
theorem face0533 : ∃ (X : Type) (_ : TopologicalSpace X), (FrechetUrysohnSpace X) ∧ (¬(TopologyByExample.CompactTests.KThree X)) := by
  exact ⟨(TopologyByExample.CompactComplement), inferInstance, fact287, fact286⟩
assert_standard_axioms face0533

/-- `compact-complement` realizes `k-omega-1-space ~k3-space`. -/
theorem face0634 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CompactTests.KOmega false X) ∧ (¬(TopologyByExample.CompactTests.KThree X)) := by
  exact ⟨(TopologyByExample.CompactComplement), inferInstance, fact289, fact286⟩
assert_standard_axioms face0634

/-- `compact-complement` realizes `~k3-space weakly-first-countable`. -/
theorem face1471 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KThree X)) ∧ (TopologyByExample.RadialMore.Weak X) := by
  exact ⟨(TopologyByExample.CompactComplement), inferInstance, fact286, fact290⟩
assert_standard_axioms face1471

/-- `rp3-stick@ch` realizes `cardinality-aleph-one ~torsion-free-fundamental-group`. -/
theorem face0207 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, (aleph_one_of_ch (TopologyByExample.RP3Stick) hch fact303), fact308⟩
assert_standard_axioms face0207

/-- `rp3-stick@ch` realizes `cardinality-aleph-one ~torsion-free-homology`. -/
theorem face0208 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, (aleph_one_of_ch (TopologyByExample.RP3Stick) hch fact303), fact310⟩
assert_standard_axioms face0208

/-- `rp3-stick@ch` realizes `cardinality-aleph-one t2 ~torsion-free-fundamental-group`. -/
theorem T009_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, (aleph_one_of_ch (TopologyByExample.RP3Stick) hch fact303), fact296, fact308⟩
assert_standard_axioms T009_example

/-- `rp3-stick@ch` realizes `cardinality-aleph-one t2 ~torsion-free-homology`. -/
theorem T010_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace X)) := by
  exact ⟨(TopologyByExample.RP3Stick), inferInstance, (aleph_one_of_ch (TopologyByExample.RP3Stick) hch fact303), fact296, fact310⟩
assert_standard_axioms T010_example

/-- `nested-interval` realizes `~countably-metacompact weakly-contractible`. -/
theorem face1285 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyMetacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤), inferInstance, fact313, fact325⟩
assert_standard_axioms face1285

/-- `nested-interval` realizes `~countably-paracompact semilocally-contractible`. -/
theorem face1288 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyParacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.SemiContractible (X)) := by
  exact ⟨(Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤), inferInstance, fact327, fact329⟩
assert_standard_axioms face1288

/-- `nested-interval` realizes `~countably-paracompact weakly-locally-contractible`. -/
theorem face1290 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CountablyParacompactSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := by
  exact ⟨(Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤), inferInstance, fact327, fact328⟩
assert_standard_axioms face1290

/-- `weak-hilbert-space` realizes `embedded-arc-connected ~k1-space`. -/
theorem face0481 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ArcConnectedSpace X) ∧ (¬(CompactlyCoherentSpace X)) := by
  exact ⟨(TopologyByExample.WeakHilbert.Space), inferInstance, fact335, fact337⟩
assert_standard_axioms face0481

/-- `weak-hilbert-space` realizes `~k-omega-1-space markov-k-rothberger`. -/
theorem face1451 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CompactTests.KOmega false X)) ∧ (TopologyByExample.CoverGames.Wins .compact .one .current X) := by
  have d0 : TopologyByExample.CoverGames.Wins .compact .one .current TopologyByExample.WeakHilbert.Space := Classical.byContradiction (fun hx ↦ (@k1_1 (TopologyByExample.WeakHilbert.Space) inferInstance fact339 hx))
  exact ⟨(TopologyByExample.WeakHilbert.Space), inferInstance, fact338, d0⟩
assert_standard_axioms face1451

/-- `weak-hilbert-space` realizes `~k2-space weakly-contractible`. -/
theorem face1468 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(CompactlyGeneratedSpace X)) ∧ (TopologyByExample.LocalHomotopy.WeakContractible (X)) := by
  exact ⟨(TopologyByExample.WeakHilbert.Space), inferInstance, fact340, fact343⟩
assert_standard_axioms face1468

/-- `doubled-discrete-reals` realizes `~d-space ~omega-menger`. -/
theorem face1301 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.DSpace X)) ∧ (¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.DoubledDiscreteReals.Space) := (fun hx ↦ (@k11_1 (TopologyByExample.DoubledDiscreteReals.Space) inferInstance fact364 hx fact370))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.DoubledDiscreteReals.Space) := (fun hx ↦ (@k13_1 (TopologyByExample.DoubledDiscreteReals.Space) inferInstance fact360 hx d0))
  exact ⟨(TopologyByExample.DoubledDiscreteReals.Space), inferInstance, fact348, d1⟩
assert_standard_axioms face1301

/-- `doubled-discrete-reals` realizes `~markov-k-menger ~t-d`. -/
theorem face1523 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)) ∧ (¬(TopologyByExample.TDSpace X)) := by
  have d0 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.DoubledDiscreteReals.Space) := (fun hx ↦ (@k11_1 (TopologyByExample.DoubledDiscreteReals.Space) inferInstance fact364 hx fact370))
  have d1 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .history TopologyByExample.DoubledDiscreteReals.Space) := (fun hx ↦ d0 (@imp0120 (TopologyByExample.DoubledDiscreteReals.Space) inferInstance hx))
  have d2 : ¬(TopologyByExample.CoverGames.Wins .compact .fin .current TopologyByExample.DoubledDiscreteReals.Space) := (fun hx ↦ d1 (@imp0119 (TopologyByExample.DoubledDiscreteReals.Space) inferInstance hx))
  exact ⟨(TopologyByExample.DoubledDiscreteReals.Space), inferInstance, d2, fact372⟩
assert_standard_axioms face1523

/-- `noetherian-mad` realizes `~finitely-generated-homology noetherian`. -/
theorem face1358 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(TopologyByExample.NoetherianMAD.Space), inferInstance, fact379, fact380⟩
assert_standard_axioms face1358

/-- `noetherian-mad` realizes `~locally-simply-connected noetherian`. -/
theorem face1518 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.LocalHomotopy.LocalSimple (X))) ∧ (TopologicalSpace.NoetherianSpace X) := by
  exact ⟨(TopologyByExample.NoetherianMAD.Space), inferInstance, fact389, fact380⟩
assert_standard_axioms face1518

/-- `theta-graph@ch` realizes `~abelian-fundamental-group cardinality-aleph-one`. -/
theorem face1056 (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ (Cardinal.mk X = Cardinal.aleph 1) := by
  exact ⟨(TopologyByExample.ThetaGraph), inferInstance, fact390, (aleph_one_of_ch (TopologyByExample.ThetaGraph) hch fact401)⟩
assert_standard_axioms face1056

/-- `theta-graph@ch` realizes `~abelian-fundamental-group cardinality-aleph-one t2`. -/
theorem T005_example (hch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ (Cardinal.mk X = Cardinal.aleph 1) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.ThetaGraph), inferInstance, fact390, (aleph_one_of_ch (TopologyByExample.ThetaGraph) hch fact401), fact396⟩
assert_standard_axioms T005_example

/-- `bing-h-arc-space` realizes `open-path-components ~pseudoradial`. -/
theorem face0894 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (¬(TopologyByExample.RadialMore.Pseudo X)) := by
  have d0 : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.BingHArcSpace) := (fun hx ↦ (@r5_1 (TopologyByExample.BingHArcSpace) inferInstance hx fact407 fact409))
  exact ⟨(TopologyByExample.BingHArcSpace), inferInstance, fact403, d0⟩
assert_standard_axioms face0894

/-- `countable-star` realizes `cw-complex ~developable`. -/
theorem face0422 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (¬(TopologyByExample.Develop.Developable X)) := by
  exact ⟨(TopologyByExample.CountableStar), inferInstance, fact410, fact413⟩
assert_standard_axioms face0422

/-- `everywhere-doubled-line` realizes `~developable locally-n-euclidean`. -/
theorem face1303 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.Develop.Developable X)) ∧ (TopologyByExample.LocalModels.Fixed false X) := by
  exact ⟨(TopologyByExample.EverywhereDoubledLine), inferInstance, fact417, fact419⟩
assert_standard_axioms face1303

/-- `list-wedge-stone-cech-bouquet` realizes `contains-beta-nat has-dispersion-point`. -/
theorem face0285 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.ContainsBetaNat X) ∧ (TopologyByExample.HasDispersionPoint X) := by
  exact ⟨(TopologyByExample.ListWedge.Beta), inferInstance, fact420, fact421⟩
assert_standard_axioms face0285

/-- `point-plus-indiscrete-pair` realizes `~bihomogeneous partition-topology`. -/
theorem face1125 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.BihomogeneousSpace X)) ∧ (TopologyByExample.PartitionTopologySpace X) := by
  exact ⟨(Unit ⊕ WithTopology Bool ⊤), inferInstance, fact429, fact431⟩
assert_standard_axioms face1125

/-- `real-direct-sum` realizes `cw-complex ~frechet-urysohn`. -/
theorem face0423 : ∃ (X : Type) (_ : TopologicalSpace X), (TopologyByExample.CWComplexSpace X) ∧ (¬(FrechetUrysohnSpace X)) := by
  exact ⟨(TopologyByExample.RealDirectSum), inferInstance, fact432, fact433⟩
assert_standard_axioms face0423

/-- `theta-graph` realizes `~abelian-fundamental-group t2`. -/
theorem face1057 : ∃ (X : Type) (_ : TopologicalSpace X), (¬(TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ (T2Space X) := by
  exact ⟨(TopologyByExample.ThetaGraph), inferInstance, fact390, fact396⟩
assert_standard_axioms face1057

end TopologyByExample.ForbiddenTriples
